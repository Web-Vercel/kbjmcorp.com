import {readFile} from 'node:fs/promises';
import {PGlite} from '@electric-sql/pglite';
import {expect,it} from 'vitest';
import {fixturePrelude} from '../scripts/prepare-production-upgrade.mjs';
import {prepare054Upgrade} from '../scripts/prepare-production-054-upgrade.mjs';
import {applyMigrationsThrough} from './fixtures/migrations';
it('rehearses 054 upgrade rollback, data preservation, test isolation and replay rejection',async()=>{
 const through=process.env.TEST_PRODUCTION_TARGET==='70'?70:69;
 const {candidate,readiness}=await prepare054Upgrade({through});const db=new PGlite();
 try{
  await db.exec(fixturePrelude);await applyMigrationsThrough(db,54);
  await db.exec('alter default privileges for role postgres in schema public grant execute on functions to anon,authenticated,service_role;alter default privileges for role postgres in schema public grant all on tables to anon,authenticated,service_role');
  await db.exec(`insert into auth.users(id,email) values('c1000000-0000-4000-8000-000000000001','preserve@example.invalid');
   insert into public.organizations(id,name) values('c1000000-0000-4000-8000-000000000002','PRESERVE TEST');
   insert into public.client_wallets(id,organization_id,currency) values('c1000000-0000-4000-8000-000000000003','c1000000-0000-4000-8000-000000000002','CNY');
   insert into public.wallet_entries(wallet_id,organization_id,currency,kind,amount_minor,description,source_reference)
   values('c1000000-0000-4000-8000-000000000003','c1000000-0000-4000-8000-000000000002','CNY','topup',12345,'preserve credit','PRESERVE-054');`);
  const snapshot=async()=>({users:(await db.query('select * from auth.users order by id')).rows,wallets:(await db.query('select * from public.client_wallets order by id')).rows,entries:(await db.query('select * from public.wallet_entries order by id')).rows});
  const original=await snapshot();
  await db.exec(readiness);expect(await snapshot()).toEqual(original);
  const oldFunctions=(await db.query<{signature:string}>("select oid::regprocedure::text signature from pg_proc where pronamespace='public'::regnamespace")).rows.map(r=>r.signature);
  await db.exec('create index unexpected_production_drift on public.organizations(name)');
  await expect(db.exec(candidate)).rejects.toThrow(/constraints triggers indexes or storage differ/);
  await db.exec('rollback;drop index public.unexpected_production_drift');
  await db.exec("update storage.buckets set public=true where id='partner-documents'");
  await expect(db.exec(candidate)).rejects.toThrow(/storage differ/);
  await db.exec("rollback;update storage.buckets set public=false where id='partner-documents'");
  await db.exec('grant execute on function public.require_live_account(boolean) to anon');
  await expect(db.exec(candidate)).rejects.toThrow(/054 API permissions differ/);
  await db.exec('rollback;revoke execute on function public.require_live_account(boolean) from anon');
  await expect(db.exec(candidate.replace('-- POSTFLIGHT_PERMISSION_GUARD',
   'grant execute on function public.run_partner_automation(uuid) to authenticated;\n-- POSTFLIGHT_PERMISSION_GUARD'))).rejects.toThrow(/New function permissions differ/);
  await db.exec('rollback');expect(await snapshot()).toEqual(original);
  await expect(db.exec(candidate.replace(`select '054_to_${String(through).padStart(3,'0')}_isolated_candidate_complete'`, `select 1/0;select '054_to_${String(through).padStart(3,'0')}_isolated_candidate_complete'`))).rejects.toThrow();
  await db.exec('rollback');expect(await snapshot()).toEqual(original);
  expect((await db.query("select to_regclass('public.monthly_pricing_rates') obj")).rows).toEqual([{obj:null}]);
  await db.exec(candidate);expect(await snapshot()).toEqual(original);
  const postflight=await readFile(new URL(`../supabase/verification/production_${String(through).padStart(3,'0')}_isolated_postflight.sql`,import.meta.url),'utf8');
  const checks=(await db.exec(postflight)).flatMap(r=>r.rows) as {passed:boolean}[];
  expect(checks).toHaveLength(3);expect(checks.every(c=>c.passed)).toBe(true);
  const actual=(await db.query<{signature:string}>("select oid::regprocedure::text signature,has_function_privilege('anon',oid,'EXECUTE') anon,has_function_privilege('authenticated',oid,'EXECUTE') authenticated,has_function_privilege('service_role',oid,'EXECUTE') service from pg_proc where pronamespace='public'::regnamespace order by 1")).rows.filter(r=>!oldFunctions.includes(r.signature));
  const expected=JSON.parse(await readFile(new URL('./fixtures/production-new-function-permissions.json',import.meta.url),'utf8'));
  if(through===70)expected.push({signature:'get_bank_receipt_operator_trace(uuid[])',anon:false,authenticated:true,service:false});
  expect(actual).toEqual(expected.sort((a:{signature:string},b:{signature:string})=>a.signature<b.signature?-1:a.signature>b.signature?1:0));
  expect((await db.query("select relname from pg_class where relnamespace='public'::regnamespace and relkind='r' and not relrowsecurity")).rows).toEqual([]);
  expect((await db.query("select tablename,policyname from pg_policies where schemaname='public' and ('anon'=any(roles) or 'public'=any(roles))")).rows).toEqual([]);
  expect((await db.query("select has_function_privilege('service_role','public.run_partner_automation(uuid)','EXECUTE') allowed")).rows).toEqual([{allowed:false}]);
  await expect(db.query('select public.publish_monthly_adjustment(null::uuid,gen_random_uuid())')).rejects.toThrow(/Test scope disabled/);
  await expect(db.exec(candidate)).rejects.toThrow(/054 structure differs/);await db.exec('rollback');
  expect(await snapshot()).toEqual(original);
 }finally{await db.close();}
},60000);
