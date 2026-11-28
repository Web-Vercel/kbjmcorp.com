// Native PostgreSQL, simultaneous connections; fictional local fixtures only.
import {spawn} from 'node:child_process';
import {randomUUID} from 'node:crypto';
import {readFile,readdir} from 'node:fs/promises';
import assert from 'node:assert/strict';
const container='kbjm-staff-provision-'+randomUUID().slice(0,8),actor=randomUUID();let started=false;
const env={...process.env};for(const k of ['DOCKER_HOST','DOCKER_CONTEXT','DOCKER_TLS_VERIFY','DOCKER_CERT_PATH'])delete env[k];
function docker(args,input=''){return new Promise((resolve,reject)=>{const p=spawn('docker',['--host=unix:///var/run/docker.sock',...args],{env,stdio:['pipe','pipe','pipe']});let out='',err='';p.stdout.on('data',b=>out+=b);p.stderr.on('data',b=>err+=b);p.on('error',reject);p.on('close',code=>code===0?resolve(out):reject(Error(err.slice(-2500))));p.stdin.end(input);});}
const quote=s=>"'"+String(s).replaceAll("'","''")+"'";
const sql=s=>docker(['exec','-i',container,'psql','-X','-v','ON_ERROR_STOP=1','-qAt','-U','postgres'],s);
const as=(role,s)=>sql(`begin;set local statement_timeout='15s';set local role ${role};select set_config('request.jwt.claim.sub','${actor}',true);select set_config('request.jwt.claims','{"aal":"aal2"}',true);${s};commit;`);
const json=async p=>JSON.parse((await p).trim().split('\n').at(-1));
try{
 await docker(['run','-d','--name',container,'--network','none','-e','POSTGRES_HOST_AUTH_METHOD=trust','postgres:17']);started=true;
 for(let i=0;i<120;i++){try{const logs=await docker(['logs',container]);if(!logs.includes('PostgreSQL init process complete'))throw Error('initializing');await sql('select 1');break;}catch{if(i===119)throw Error('Local PostgreSQL unavailable');await new Promise(r=>setTimeout(r,250));}}
 await sql(`create role anon;create role authenticated;create role service_role bypassrls;create schema auth;create table auth.users(id uuid primary key,phone text,phone_confirmed_at timestamptz,deleted_at timestamptz,banned_until timestamptz);create function auth.uid() returns uuid language sql stable as $$select nullif(current_setting('request.jwt.claim.sub',true),'')::uuid$$;create function auth.jwt() returns jsonb language sql stable as $$select coalesce(nullif(current_setting('request.jwt.claims',true),'')::jsonb,'{}'::jsonb)$$;grant usage on schema public,auth to anon,authenticated,service_role;`);
 const dir=new URL('../supabase/migrations/',import.meta.url);for(const file of (await readdir(dir)).filter(f=>/^\d{3}_.*\.sql$/.test(f)).sort())await sql(await readFile(new URL(file,dir),'utf8'));
 await sql(`insert into auth.users(id) values('${actor}');insert into public.staff_members(user_id,role) values('${actor}','admin');`);

 const second=randomUUID();await sql(`insert into auth.users(id) values('${second}');insert into public.staff_members(user_id,role) values('${second}','admin');`);
 const asUser=(who,target)=>sql(`begin;set local statement_timeout='15s';set local role authenticated;select set_config('request.jwt.claim.sub','${who}',true);select set_config('request.jwt.claims','{"aal":"aal2"}',true);select public.set_internal_account_state('${target}',false,0,'FICTIONAL CONCURRENT ADMIN STATE TEST');commit;`);
 const results=await Promise.allSettled([asUser(actor,second),asUser(second,actor)]);
 assert.equal(results.filter(r=>r.status==='fulfilled').length,1);
 assert.equal(results.filter(r=>r.status==='rejected').length,1);
 assert.equal((await sql("select count(*) from public.staff_members where active and role='admin'")).trim(),'1');
 assert.equal((await sql('select count(*) from public.wallet_entries')).trim(),'0');
 console.log('PASS: PostgreSQL 17 simultaneous administrator suspension requests preserve one active administrator; no financial records created.');
}finally{if(started)await docker(['rm','-f',container]);}
