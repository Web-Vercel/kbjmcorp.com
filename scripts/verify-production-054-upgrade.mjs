import {fixturePrelude} from './prepare-production-upgrade.mjs';
// Native PostgreSQL, simultaneous connections; fictional local fixtures only.
import {spawn} from 'node:child_process';
import {randomUUID} from 'node:crypto';
import {readFile,readdir,writeFile} from 'node:fs/promises';
import assert from 'node:assert/strict';
const target=process.env.PRODUCTION_UPGRADE_TARGET==='70'?'070':'069';
const container='kbjm-upgrade-054-'+randomUUID().slice(0,8),actor=randomUUID();let started=false;
const env={...process.env};for(const k of ['DOCKER_HOST','DOCKER_CONTEXT','DOCKER_TLS_VERIFY','DOCKER_CERT_PATH'])delete env[k];
function docker(args,input=''){return new Promise((resolve,reject)=>{const p=spawn('docker',['--host=unix:///var/run/docker.sock',...args],{env,stdio:['pipe','pipe','pipe']});let out='',err='';p.stdout.on('data',b=>out+=b);p.stderr.on('data',b=>err+=b);p.on('error',reject);p.on('close',code=>code===0?resolve(out):reject(Error(err.slice(-2500))));p.stdin.end(input);});}
const quote=s=>"'"+String(s).replaceAll("'","''")+"'";
const sql=s=>docker(['exec','-i',container,'psql','-X','-v','ON_ERROR_STOP=1','-qAt','-U','postgres'],s);
const as=(role,s)=>sql(`begin;set local statement_timeout='15s';set local role ${role};select set_config('request.jwt.claim.sub','${actor}',true);select set_config('request.jwt.claims','{"aal":"aal2"}',true);${s};commit;`);
const json=async p=>JSON.parse((await p).trim().split('\n').at(-1));
try{
 await docker(['run','-d','--name',container,'--network','none','-e','POSTGRES_HOST_AUTH_METHOD=trust','postgres:17']);started=true;
 for(let i=0;i<120;i++){try{const logs=await docker(['logs',container]);if(!logs.includes('PostgreSQL init process complete'))throw Error('initializing');await sql('select 1');break;}catch{if(i===119)throw Error('Local PostgreSQL unavailable');await new Promise(r=>setTimeout(r,250));}}
 await sql(fixturePrelude);
 const dir=new URL('../supabase/migrations/',import.meta.url);
 for(const file of (await readdir(dir)).filter(f=>/^\d{3}_.*\.sql$/.test(f)&&Number(f.slice(0,3))<=54).sort())await sql(await readFile(new URL(file,dir),'utf8'));
 await sql(`alter default privileges for role postgres in schema public grant execute on functions to anon,authenticated,service_role;alter default privileges for role postgres in schema public grant all on tables to anon,authenticated,service_role;
 insert into auth.users(id,email) values('${actor}','native-fixture@example.invalid');
 insert into public.organizations(id,name) values('${actor}','NATIVE PRESERVATION FIXTURE');
 insert into public.client_wallets(id,organization_id,currency) values('${actor}','${actor}','CNY');
 insert into public.wallet_entries(wallet_id,organization_id,currency,kind,amount_minor,description,source_reference) values('${actor}','${actor}','CNY','topup',12345,'native preservation','NATIVE-UPGRADE-054');`);
 const state=()=>sql("select jsonb_build_object('users',(select jsonb_agg(to_jsonb(t)) from auth.users t),'wallets',(select jsonb_agg(to_jsonb(t)) from public.client_wallets t),'entries',(select jsonb_agg(to_jsonb(t)) from public.wallet_entries t))");
 await writeFile('/tmp/native-054-extended.json',await sql(await readFile(new URL('../supabase/upgrades/production_extended_inventory.sql',import.meta.url),'utf8')));
 const before=await state();const candidate=await readFile(new URL(`../supabase/upgrades/production_054_to_${target}_candidate.sql`,import.meta.url),'utf8');
 await assert.rejects(sql(candidate.replace(`select '054_to_${target}_isolated_candidate_complete'`,`select 1/0;select '054_to_${target}_isolated_candidate_complete'`)));
 assert.equal(await state(),before);assert.equal((await sql("select to_regclass('public.monthly_pricing_rates') is null")).trim(),'t');
 await sql(candidate);assert.equal(await state(),before);
 assert.equal((await sql("select has_function_privilege('service_role','public.run_partner_automation(uuid)','EXECUTE')")).trim(),'f');
 await assert.rejects(sql(candidate),/054 structure differs/);
 assert.equal(await state(),before);
 const dump=await docker(['exec',container,'pg_dump','-U','postgres','--dbname=postgres','--no-owner']);
 await docker(['exec',container,'createdb','-U','postgres','recovery_fixture']);
 const restored=q=>docker(['exec','-i',container,'psql','-X','-v','ON_ERROR_STOP=1','-qAt','-U','postgres','-d','recovery_fixture'],q);
 await restored(dump);
 const recovered=await restored("select jsonb_build_object('users',(select jsonb_agg(to_jsonb(t)) from auth.users t),'wallets',(select jsonb_agg(to_jsonb(t)) from public.client_wallets t),'entries',(select jsonb_agg(to_jsonb(t)) from public.wallet_entries t))");
 assert.equal(recovered,before);
 assert.equal((await restored("select has_function_privilege('service_role','public.run_partner_automation(uuid)','EXECUTE')")).trim(),'f');
 assert.equal((await restored("select count(*) from pg_class where relnamespace='public'::regnamespace and relkind='r' and not relrowsecurity")).trim(),'0');
 assert.equal(await state(),before);
 console.log(JSON.stringify({target,dumpRestore:true,recoveredRecordsPreserved:true,recoveredRls:true,recoveredWorkerIsolation:true,engine:'PostgreSQL17',upgrade:true,lateFailureRollback:true,recordsPreserved:true,replayRejected:true,workerIsolated:true,network:'none',hostedWrites:0}));
}finally{if(started)await docker(['rm','-f',container]);}
