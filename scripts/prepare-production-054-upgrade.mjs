// Local candidate generator only. No hosted connection.
import {PGlite} from '@electric-sql/pglite';
import {readFile,readdir,writeFile} from 'node:fs/promises';
import {createHash} from 'node:crypto';
import {fileURLToPath} from 'node:url';
import {fixturePrelude} from './prepare-production-upgrade.mjs';
import {productionIsolationCandidate} from './prepare-production-isolation.mjs';
const quote=s=>"'"+s.replaceAll("'","''")+"'";
export async function prepare054Upgrade(){
 const dir=new URL('../supabase/migrations/',import.meta.url);
 const names=(await readdir(dir)).filter(n=>/^\d{3}_[a-z0-9_]+\.sql$/.test(n)).sort();
 if(names.length!==69||names.some((n,i)=>Number(n.slice(0,3))!==i+1))throw Error('Review migration range');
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
  functions=(await db.query("select oid::regprocedure::text signature,pg_get_functiondef(oid) definition from pg_proc where pronamespace='public'::regnamespace and prokind in ('f','p') order by 1")).rows;
 }finally{await db.close();}
 const expected=JSON.stringify(Object.fromEntries(['tables','columns','policies'].map(k=>[k,baseline[k]])));
 const functionRows=functions.map(f=>`(${quote(f.signature)},${quote(createHash('md5').update(f.definition).digest('hex'))},${quote(createHash('md5').update(f.definition.replace(/[ \t]+$/gm,'')).digest('hex'))})`).join(',\n');
 const expectedExtended=JSON.stringify(Object.fromEntries(['constraints','triggers','indexes','buckets','storage_policies'].map(k=>[k,extendedBaseline[k]])));
 const guard=`do $baseline$ declare actual jsonb; extra jsonb; item record; h text; begin
 ${query.replace(/as production_schema_inventory;$/, 'into actual;')}
 if jsonb_build_object('tables',actual->'tables','columns',actual->'columns','policies',actual->'policies') <> ${quote(expected)}::jsonb then raise exception '054 structure differs; stop and review';end if;
 if jsonb_array_length(actual->'functions')<>${functions.length} then raise exception '054 function count differs';end if;
 ${extendedQuery.replace(/as production_extended_inventory;$/, 'into extra;')}
 if jsonb_build_object('constraints',extra->'constraints','triggers',extra->'triggers','indexes',extra->'indexes','buckets',extra->'buckets','storage_policies',extra->'storage_policies') <> ${quote(expectedExtended)}::jsonb then raise exception '054 constraints triggers indexes or storage differ; stop and review';end if;
 for item in select * from (values ${functionRows}) f(signature,raw_hash,bootstrap_hash) loop
 if to_regprocedure('public.'||item.signature) is null then raise exception '054 function missing: %',item.signature;end if;
 select md5(pg_get_functiondef(to_regprocedure('public.'||item.signature))) into h;
 if h not in (item.raw_hash,item.bootstrap_hash) then raise exception '054 function differs: %',item.signature;end if;
 end loop;
 end $baseline$;`;
 const chunks=sources.slice(54).map(f=>{
  if([...f.sql.matchAll(/^begin;\s*$/gmi)].length!==1||[...f.sql.matchAll(/^commit;\s*$/gmi)].length!==1)throw Error('Review transactions '+f.name);
  return `-- SOURCE ${f.name} SHA256 ${createHash('sha256').update(f.sql).digest('hex')}\n${f.sql.replace(/^begin;\s*$/gmi,'').replace(/^commit;\s*$/gmi,'')}`;
 });
 const isolation=(await productionIsolationCandidate()).replace(/^begin;\s*$/gmi,'').replace(/^commit;\s*$/gmi,'');
 const candidate=`-- LOCAL REHEARSAL CANDIDATE ONLY. Not approved for hosted execution.
-- Baseline structure/functions checked; ACLs, triggers, constraints, storage and backup require separate review.
begin;
set local lock_timeout='5s';set local statement_timeout='120s';
select pg_advisory_xact_lock(187654321,540069);
${guard}\n${chunks.join('\n')}\n${isolation}
select '054_to_069_isolated_candidate_complete' as candidate_status;
commit;\n`;
 return {candidate};
}
if(process.argv[1]===fileURLToPath(import.meta.url)){
 const {candidate}=await prepare054Upgrade();
 await writeFile(new URL('../supabase/upgrades/production_054_to_069_candidate.sql',import.meta.url),candidate);
 console.log('Generated 054→069 local candidate; hosted writes: 0');
}
