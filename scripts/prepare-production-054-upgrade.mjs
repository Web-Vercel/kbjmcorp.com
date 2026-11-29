// Local candidate generator only. No hosted connection.
import {PGlite} from '@electric-sql/pglite';
import {readFile,readdir,writeFile} from 'node:fs/promises';
import {createHash} from 'node:crypto';
import {fileURLToPath} from 'node:url';
import {fixturePrelude} from './prepare-production-upgrade.mjs';
import {productionIsolationCandidate} from './prepare-production-isolation.mjs';
const quote=s=>"'"+s.replaceAll("'","''")+"'";
export async function prepare054Upgrade({through=69}={}){
 if(![69,70].includes(through))throw Error('Unreviewed upgrade target');
 const dir=new URL('../supabase/migrations/',import.meta.url);
 // Preserve the reviewed 069 package; explicitly opt in to the reviewed 070 supplement.
 const names=(await readdir(dir)).filter(n=>/^\d{3}_[a-z0-9_]+\.sql$/.test(n)&&Number(n.slice(0,3))<=through).sort();
 if(names.length!==through||names.some((n,i)=>Number(n.slice(0,3))!==i+1))throw Error('Review migration range');
 const sources=await Promise.all(names.map(async name=>({name,sql:await readFile(new URL(name,dir),'utf8')})));
 const inventory=await readFile(new URL('../supabase/upgrades/production_schema_inventory.sql',import.meta.url),'utf8');
 const query=inventory.slice(inventory.indexOf('select jsonb_build_object('),inventory.lastIndexOf('rollback;')).trim();
 const extended=await readFile(new URL('../supabase/upgrades/production_extended_inventory.sql',import.meta.url),'utf8');
 const extendedQuery=extended.slice(extended.indexOf('select jsonb_build_object('),extended.lastIndexOf('rollback;')).trim();
 const db=new PGlite();let baseline,functions,extendedBaseline;
 try{
  await db.exec(fixturePrelude);for(const f of sources.slice(0,54))await db.exec(f.sql);
  baseline=(await db.query(query)).rows[0].production_schema_inventory;
  extendedBaseline=(await db.query(extendedQuery)).rows[0].production_extended_inventory;
  functions=(await db.query("select oid::regprocedure::text signature,pg_get_functiondef(oid) definition,has_function_privilege('anon',oid,'EXECUTE') anon,has_function_privilege('authenticated',oid,'EXECUTE') authenticated from pg_proc where pronamespace='public'::regnamespace and prokind in ('f','p') order by 1")).rows;
 }finally{await db.close();}
 const expected=JSON.stringify(Object.fromEntries(['tables','columns','policies'].map(k=>[k,baseline[k]])));
 const functionRows=functions.map(f=>`(${quote(f.signature)},${quote(createHash('md5').update(f.definition).digest('hex'))},${quote(createHash('md5').update(f.definition.replace(/[ \t]+$/gm,'')).digest('hex'))},${f.anon},${f.authenticated})`).join(',\n');
 const expectedExtended=JSON.stringify(Object.fromEntries(['constraints','triggers','indexes','buckets','storage_policies'].map(k=>[k,extendedBaseline[k]])));
 const guard=`do $baseline$ declare actual jsonb; extra jsonb; item record; h text; begin
 ${query.replace(/as production_schema_inventory;$/, 'into actual;')}
 if jsonb_build_object('tables',actual->'tables','columns',actual->'columns','policies',actual->'policies') <> ${quote(expected)}::jsonb then raise exception '054 structure differs; stop and review';end if;
 if jsonb_array_length(actual->'functions')<>${functions.length} then raise exception '054 function count differs';end if;
 ${extendedQuery.replace(/as production_extended_inventory;$/, 'into extra;')}
 if jsonb_build_object('constraints',extra->'constraints','triggers',extra->'triggers','indexes',extra->'indexes','buckets',extra->'buckets','storage_policies',extra->'storage_policies') <> ${quote(expectedExtended)}::jsonb then raise exception '054 constraints triggers indexes or storage differ; stop and review';end if;
 for item in select * from (values ${functionRows}) f(signature,raw_hash,bootstrap_hash,anon_execute,authenticated_execute) loop
 if to_regprocedure('public.'||item.signature) is null then raise exception '054 function missing: %',item.signature;end if;
 select md5(pg_get_functiondef(to_regprocedure('public.'||item.signature))) into h;
 if h not in (item.raw_hash,item.bootstrap_hash) then raise exception '054 function differs: %',item.signature;end if;
 if has_function_privilege('anon',to_regprocedure('public.'||item.signature),'EXECUTE') is distinct from item.anon_execute
 or has_function_privilege('authenticated',to_regprocedure('public.'||item.signature),'EXECUTE') is distinct from item.authenticated_execute then raise exception '054 API permissions differ: %',item.signature;end if;
 end loop;
 end $baseline$;`;
 const chunks=sources.slice(54).map(f=>{
  if([...f.sql.matchAll(/^begin;\s*$/gmi)].length!==1||[...f.sql.matchAll(/^commit;\s*$/gmi)].length!==1)throw Error('Review transactions '+f.name);
  return `-- SOURCE ${f.name} SHA256 ${createHash('sha256').update(f.sql).digest('hex')}\n${f.sql.replace(/^begin;\s*$/gmi,'').replace(/^commit;\s*$/gmi,'')}`;
 });
 const isolation=(await productionIsolationCandidate()).replace(/^begin;\s*$/gmi,'').replace(/^commit;\s*$/gmi,'');
 const permissionRows=JSON.parse(await readFile(new URL('../tests/fixtures/production-new-function-permissions.json',import.meta.url),'utf8'));
 if(through===70)permissionRows.push({signature:'get_bank_receipt_operator_trace(uuid[])',anon:false,authenticated:true,service:false});
 const permissions=JSON.stringify(permissionRows);
 const postflight=`-- POSTFLIGHT_PERMISSION_GUARD
 do $permissions$ declare item record; fn regprocedure; begin
 for item in select * from jsonb_to_recordset(${quote(permissions)}::jsonb) as p(signature text,anon boolean,authenticated boolean,service boolean) loop
 fn:=to_regprocedure('public.'||item.signature);
 if fn is null or has_function_privilege('anon',fn,'EXECUTE') is distinct from item.anon or has_function_privilege('authenticated',fn,'EXECUTE') is distinct from item.authenticated or has_function_privilege('service_role',fn,'EXECUTE') is distinct from item.service then raise exception 'New function permissions differ: %',item.signature;end if;
 end loop;
 if exists(select 1 from pg_class where relnamespace='public'::regnamespace and relkind='r' and not relrowsecurity) then raise exception 'Business RLS disabled';end if;
 if exists(select 1 from pg_policies where schemaname='public' and ('anon'=any(roles) or 'public'=any(roles))) then raise exception 'Unexpected anonymous business policy';end if;
 end $permissions$;`;
 const candidate=`-- LOCAL REHEARSAL CANDIDATE ONLY. Not approved for hosted execution.
-- Baseline structure/functions checked; ACLs, triggers, constraints, storage and backup require separate review.
begin;
set local lock_timeout='5s';set local statement_timeout='120s';
select pg_advisory_xact_lock(187654321,540069);
${guard}\n${chunks.join('\n')}\n${isolation}
${postflight}
select '054_to_${String(through).padStart(3,'0')}_isolated_candidate_complete' as candidate_status;
commit;\n`;
 const readiness=`-- READ ONLY: final reviewed 054 baseline gate. Does not apply migrations.
begin read only;
set local statement_timeout='30s';
${guard}
select '054_candidate_baseline_matches' as baseline_status;
rollback;\n`;
 return {candidate,readiness};
}
if(process.argv[1]===fileURLToPath(import.meta.url)){
 const through=process.argv.includes('--include-receipt-trace')?70:69;
 const {candidate,readiness}=await prepare054Upgrade({through});
 await writeFile(new URL(`../supabase/upgrades/production_054_to_${String(through).padStart(3,'0')}_candidate.sql`,import.meta.url),candidate);
 await writeFile(new URL('../supabase/upgrades/production_054_readiness.sql',import.meta.url),readiness);
 console.log(`Generated 054→${through} local candidate; hosted writes: 0`);
}
