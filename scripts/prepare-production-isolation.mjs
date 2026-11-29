// Candidate only. Not a deploy command; no hosted connection or writes.
import {readFile,writeFile} from 'node:fs/promises';
import {createHash} from 'node:crypto';
import {fileURLToPath} from 'node:url';
export async function productionAdjustmentIsolation(){
 const source=await readFile(new URL('../supabase/migrations/064_authorized_preview_billing_accounts.sql',import.meta.url),'utf8');
 const definition=source.match(/create or replace function public\.publish_monthly_adjustment\(p_draft uuid,p_test_org uuid\)[\s\S]*?end \$\$;/)?.[0];
 if(!definition)throw Error('Review adjustment definition before generating isolation');
 const body=definition.split('$$')[1];
 const hash=createHash('md5').update(body).digest('hex');
 const patched=definition.replace('\nbegin\n',"\nbegin\n if p_test_org is not null then raise exception 'Test scope disabled in production' using errcode='42501';end if;\n");
 if(patched===definition)throw Error('Missing reviewed function boundary');
 return `do $guard$ begin
 if not exists(select 1 from pg_proc where oid=to_regprocedure('public.publish_monthly_adjustment(uuid,uuid)') and md5(prosrc)='${hash}') then
 raise exception 'Adjustment baseline differs; stop and review';end if;
 end $guard$;\n${patched}\n`;
}
export async function productionIsolationCandidate(){
 return `-- CANDIDATE FOR LOCAL REHEARSAL ONLY. Not an approved Production upgrade.
-- Requires reviewed complete schema and separate real baseline/backup verification.
begin;
set local lock_timeout='5s';
set local statement_timeout='30s';
${await productionAdjustmentIsolation()}
revoke execute on function public.preview_billing_test_org(uuid),
 public.list_preview_billing_test_companies(uuid),public.open_preview_test_wallet(uuid),
 public.release_automatic_month(text,uuid),public.run_partner_automation(uuid),
 public.claim_monthly_automation(text),public.claim_statement_recheck(text),
 public.complete_monthly_automation(uuid,uuid,jsonb,jsonb),public.fail_monthly_automation(uuid,uuid,text),
 public.observe_monthly_source(uuid,uuid,jsonb),public.record_statement_recheck(uuid,uuid,jsonb)
 from public,anon,authenticated,service_role;
commit;\n`;
}
if(process.argv[1]===fileURLToPath(import.meta.url)){
 const result=await productionIsolationCandidate();
 await writeFile(new URL('../supabase/upgrades/production_isolation_candidate.sql',import.meta.url),result);
 console.log('Generated local rehearsal candidate; hosted writes: 0');
}
