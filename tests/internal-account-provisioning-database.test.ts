import {PGlite} from '@electric-sql/pglite';
import {beforeAll,afterAll,it,expect} from 'vitest';
import {applyMigrationsThrough} from './fixtures/migrations';
let db:PGlite;const uid=(n:number)=>`d0000000-0000-4000-8000-${String(n).padStart(12,'0')}`;const org=uid(100),other=uid(101);let wallet:string,otherWallet:string,agent:string,policy:string;let seq=500;const sessions=new Map<number,string>();
async function as(n:number,sql:string,args:unknown[]=[],aal='aal2'){await db.exec(`begin;set local role authenticated;select set_config('request.jwt.claim.sub','${uid(n)}',true);select set_config('request.jwt.claims','${JSON.stringify({aal,session_id:sessions.get(n)})}',true);`);try{const r=await db.query<any>(sql,args);await db.exec('commit');return r.rows;}catch(e){await db.exec('rollback');throw e;}}
async function command(n:number,action:string,data:Record<string,unknown>,request=uid(seq++)){try{return (await as(n,'select public.partner_finance_action($1,$2,$3) data',[action,request,{note:'FICTIONAL TEST EVIDENCE',...data}]))[0].data;}catch(e){throw Error(`${n} ${action}: ${(e as Error).message}`)}}
beforeAll(async()=>{db=new PGlite();await db.exec(`create role anon;create role authenticated;create role service_role bypassrls;create schema auth;create table auth.users(id uuid primary key,email text,email_confirmed_at timestamptz,phone text,phone_confirmed_at timestamptz,deleted_at timestamptz,banned_until timestamptz);create table auth.sessions(id uuid primary key default gen_random_uuid(),user_id uuid,created_at timestamptz default clock_timestamp());create function auth.uid() returns uuid language sql stable as $$select nullif(current_setting('request.jwt.claim.sub',true),'')::uuid$$;create function auth.jwt() returns jsonb language sql stable as $$select coalesce(nullif(current_setting('request.jwt.claims',true),'')::jsonb,'{}'::jsonb)$$;grant usage on schema public,auth to anon,authenticated,service_role;create schema storage;grant usage on schema storage to authenticated;create table storage.buckets(id text primary key,name text,public boolean,file_size_limit bigint,allowed_mime_types text[]);create table storage.objects(id uuid primary key default gen_random_uuid(),bucket_id text references storage.buckets(id),name text not null,unique(bucket_id,name));alter table storage.objects enable row level security;grant select,insert,update,delete on storage.objects to authenticated;`);await applyMigrationsThrough(db,66);
 for(let n=1;n<=8;n++){await db.query('insert into auth.users(id,email,email_confirmed_at) values($1,$2,now())',[uid(n),`partner${n}@example.test`]);}
 await db.query("insert into public.staff_members(user_id,role) values($1,'admin'),($2,'operator'),($3,'operator')",[uid(1),uid(2),uid(3)]);
 await db.query("insert into public.organizations(id,name) values($1,'FICTIONAL ASSIGNED COMPANY'),($2,'PRIVATE OTHER COMPANY')",[org,other]);
 await as(1,"select public.assign_operating_role($1,'zhidian_cn','finance_preparer',true)",[uid(2)]);await as(1,"select public.assign_operating_role($1,'zhidian_cn','finance_reviewer',true)",[uid(3)]);
 wallet=(await as(1,'select public.open_crm_wallet($1) id',[org]))[0].id;otherWallet=(await as(1,'select public.open_crm_wallet($1) id',[other]))[0].id;
 for(const [n,role,target] of [[4,'client',org],[6,'client',other],[7,'investor',org],[8,'sales',org]] as const)await as(1,'select public.set_live_account_access($1,$2,$3,$4,$5,true,0,$6)',[uid(n),target,role,'FIXTURE '+role,`partner${n}@example.test`,'FICTIONAL GRANT']);
 agent=(await command(1,'agent_save',{userId:uid(5),email:'partner5@example.test',label:'FICTIONAL AGENT',revision:0,active:false})).id;
 await command(1,'agent_save',{userId:uid(5),email:'partner5@example.test',label:'FICTIONAL AGENT',revision:1,active:true});
 for(let n=1;n<=8;n++)sessions.set(n,(await db.query<any>('insert into auth.sessions(user_id) values($1) returning id',[uid(n)])).rows[0].id);
 await db.query("insert into public.wallet_entries(wallet_id,organization_id,currency,kind,amount_minor,description,source_reference) values($1,$2,'CNY','topup',100000,'FICTIONAL CREDIT','FIXTURE-CREDIT')",[wallet,org]);
 policy=(await command(1,'refund_policy',{walletId:wallet,mode:'percent',value:250})).id;
},30000);
afterAll(async()=>{await db?.close()});

it('provisions verified staff paused with just the selected duty and a saved display name',async()=>{
 await db.query("insert into auth.users(id,email,email_confirmed_at) values($1,'newstaff@example.test',now())",[uid(9)]);
 await as(1,"select public.provision_internal_account($1,'newstaff@example.test','内部员工制单','finance_preparer','FICTIONAL STAFF AUTHORIZATION',false)",[uid(9)]);
 expect((await db.query<any>('select role,active from public.staff_members where user_id=$1',[uid(9)])).rows[0]).toEqual({role:'operator',active:false});
 expect((await db.query<any>('select unit_code,role,active from public.staff_unit_roles where user_id=$1',[uid(9)])).rows).toEqual([{unit_code:'zhidian_cn',role:'finance_preparer',active:true}]);
 const list=(await as(1,'select public.list_managed_accounts() data'))[0].data;expect(list.find((a:any)=>a.userId===uid(9))).toMatchObject({label:'内部员工制单',active:false,role:'operator'});
 expect((await as(9,"select public.has_ops_capability('finance.prepare') allowed"))[0].allowed).toBe(false);
});
it('enables and pauses staff without changing roles, blocks stale versions and invalidates old sessions',async()=>{
 await as(1,"select public.set_internal_account_state($1,true,1,'FICTIONAL VERIFIED ENABLE')",[uid(9)]);
 sessions.set(9,(await db.query<any>('insert into auth.sessions(user_id) values($1) returning id',[uid(9)])).rows[0].id);
 expect((await as(9,"select public.has_ops_capability('finance.prepare') allowed"))[0].allowed).toBe(true);
 expect((await as(9,"select public.has_ops_capability('finance.review') allowed"))[0].allowed).toBe(false);
 await expect(as(1,"select public.set_internal_account_state($1,false,1,'STALE REQUEST')",[uid(9)])).rejects.toThrow(/changed/);
 await as(1,"select public.set_internal_account_state($1,false,2,'FICTIONAL PAUSE')",[uid(9)]);
 await as(1,"select public.set_internal_account_state($1,true,3,'FICTIONAL RESUME')",[uid(9)]);
 expect((await as(9,"select public.has_ops_capability('finance.prepare') allowed"))[0].allowed).toBe(false);
 sessions.set(9,(await db.query<any>('insert into auth.sessions(user_id) values($1) returning id',[uid(9)])).rows[0].id);
 expect((await as(9,"select public.has_ops_capability('finance.prepare') allowed"))[0].allowed).toBe(true);
});
it('rejects customer/agent conversion, unverified identities, non-admin grants and self suspension',async()=>{
 for(const n of [4,5])await expect(as(1,'select public.provision_internal_account($1,$2,$3,$4,$5,false)',[uid(n),`partner${n}@example.test`,'DO NOT CONVERT','finance_reviewer','FICTIONAL'])).rejects.toThrow(/already configured/);
 await expect(as(2,"select public.provision_internal_account($1,'newstaff@example.test','FORGED','admin','FICTIONAL',true)",[uid(9)])).rejects.toThrow();
 await expect(as(1,"select public.set_internal_account_state($1,false,0,'DO NOT SELF LOCK')",[uid(1)])).rejects.toThrow(/self change/);
 await db.query("insert into auth.users(id,email) values($1,'unverified@example.test')",[uid(10)]);
 await expect(as(1,"select public.provision_internal_account($1,'unverified@example.test','UNVERIFIED','finance_reviewer','FICTIONAL',false)",[uid(10)])).rejects.toThrow(/Verified/);
 expect((await db.query('select * from public.staff_members where user_id=$1',[uid(10)])).rows).toHaveLength(0);
});
it('requires explicit confirmation for administrator provisioning and leaves financial history untouched',async()=>{
 await db.query("insert into auth.users(id,email,email_confirmed_at) values($1,'newadmin@example.test',now())",[uid(11)]);
 await expect(as(1,"select public.provision_internal_account($1,'newadmin@example.test','NEW ADMIN','admin','FICTIONAL',false)",[uid(11)])).rejects.toThrow(/Explicit/);
 await as(1,"select public.provision_internal_account($1,'newadmin@example.test','NEW ADMIN','admin','FICTIONAL',true)",[uid(11)]);
 expect((await db.query<any>('select role,active from public.staff_members where user_id=$1',[uid(11)])).rows[0]).toEqual({role:'admin',active:false});
 expect((await db.query('select * from public.staff_unit_roles where user_id=$1',[uid(11)])).rows).toHaveLength(0);
 expect((await db.query<any>('select sum(amount_minor)::text amount from public.wallet_entries where wallet_id=$1',[wallet])).rows[0].amount).toBe('100000');
});
