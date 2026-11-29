import {PGlite} from '@electric-sql/pglite';
import {beforeAll,afterAll,it,expect} from 'vitest';
import {applyMigrationsThrough} from './fixtures/migrations';
let db:PGlite;const uid=(n:number)=>`d0000000-0000-4000-8000-${String(n).padStart(12,'0')}`;const org=uid(100),other=uid(101);let wallet:string,otherWallet:string,agent:string,policy:string;let seq=500;const sessions=new Map<number,string>();
async function as(n:number,sql:string,args:unknown[]=[],aal='aal2'){await db.exec(`begin;set local role authenticated;select set_config('request.jwt.claim.sub','${uid(n)}',true);select set_config('request.jwt.claims','${JSON.stringify({aal,session_id:sessions.get(n)})}',true);`);try{const r=await db.query<any>(sql,args);await db.exec('commit');return r.rows;}catch(e){await db.exec('rollback');throw e;}}
async function command(n:number,action:string,data:Record<string,unknown>,request=uid(seq++)){try{return (await as(n,'select public.partner_finance_action($1,$2,$3) data',[action,request,{note:'FICTIONAL TEST EVIDENCE',...data}]))[0].data;}catch(e){throw Error(`${n} ${action}: ${(e as Error).message}`)}}
beforeAll(async()=>{db=new PGlite();await db.exec(`create role anon;create role authenticated;create role service_role bypassrls;create schema auth;create table auth.users(id uuid primary key,email text,email_confirmed_at timestamptz,phone text,phone_confirmed_at timestamptz,deleted_at timestamptz,banned_until timestamptz);create table auth.sessions(id uuid primary key default gen_random_uuid(),user_id uuid,created_at timestamptz default clock_timestamp());create function auth.uid() returns uuid language sql stable as $$select nullif(current_setting('request.jwt.claim.sub',true),'')::uuid$$;create function auth.jwt() returns jsonb language sql stable as $$select coalesce(nullif(current_setting('request.jwt.claims',true),'')::jsonb,'{}'::jsonb)$$;grant usage on schema public,auth to anon,authenticated,service_role;create schema storage;grant usage on schema storage to authenticated;create table storage.buckets(id text primary key,name text,public boolean,file_size_limit bigint,allowed_mime_types text[]);create table storage.objects(id uuid primary key default gen_random_uuid(),bucket_id text references storage.buckets(id),name text not null,unique(bucket_id,name));alter table storage.objects enable row level security;grant select,insert,update,delete on storage.objects to authenticated;`);await applyMigrationsThrough(db,69);
 for(let n=1;n<=8;n++){await db.query('insert into auth.users(id,email,email_confirmed_at) values($1,$2,now())',[uid(n),`partner${n}@example.test`]);}
 await db.query("insert into public.staff_members(user_id,role) values($1,'admin'),($2,'operator'),($3,'operator')",[uid(1),uid(2),uid(3)]);
 await db.query("insert into public.organizations(id,name) values($1,'财务流程验收企业（虚构）'),($2,'PRIVATE OTHER COMPANY')",[org,other]);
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

async function bill(target:string,targetWallet:string,accountId:string,breakdown:Record<string,string|undefined>={chinaFeeCnyMinor:'20000',customerCostMinor:'5000',upstreamCnyMinor:'50000',finalMinor:'75000'}){
 const ad=uid(seq++),binding=uid(seq++),snapshot=uid(seq++),quote=uid(seq++),draft=uid(seq++),statement=uid(seq++);
 await db.query("insert into public.ad_accounts(id,organization_id,platform,external_id,label) values($1,$2,'openai',$3,'FICTIONAL BASIS AD')",[ad,target,ad]);
 await db.query("insert into public.ads_reporting_bindings(id,account_id,ad_account_id,organization_id,ownership_reference,created_by,updated_by) values($1,$2,$3,$4,'FICTIONAL OWNERSHIP',$5,$5)",[binding,accountId,ad,target,uid(1)]);
 await db.query("insert into public.ads_reporting_snapshots(id,request_id,account_id,account_name,currency,timezone,since,until,check_status,daily_spend_micros,period_spend_micros,report,created_by) values($1,$1,$2,'FIXTURE','CAD','UTC','2026-01-01','2026-01-31','matched',10000000,10000000,'{}',$3)",[snapshot,accountId,uid(1)]);
 await db.query("insert into public.agency_quote_snapshots(id,organization_id,period,revision,request_id,request_fingerprint,private_snapshot,created_by) values($1,$2,'2026-01-01',$6,$1,$3,$4,$5)",[quote,target,'a'.repeat(64),JSON.stringify(breakdown),uid(1),seq++]);
 await db.query("insert into public.monthly_settlement_drafts(id,organization_id,binding_id,snapshot_id,quote_id,month,source_cad_minor,total_cny_minor,agreement_reference,note,prepared_by) values($1,$2,$3,$4,$5,'2026-01-01',1000,75000,'FICTIONAL AGREEMENT','FICTIONAL NOTE',$6)",[draft,target,binding,snapshot,quote,uid(2)]);
 await db.transaction(async tx=>{await tx.query("insert into public.monthly_client_statements(id,draft_id,organization_id,binding_id,wallet_id,month,upstream_cny_minor,service_cny_minor,total_cny_minor,summary_zh,usage,published_by,published_at) values($1,$2,$3,$4,$5,'2026-01-01',50000,25000,75000,'[ACCEPTANCE-TEST-NOT-PAYABLE] FICTIONAL BILL','{}',$6,clock_timestamp())",[statement,draft,target,binding,targetWallet,uid(1)]);for(const [kind,amount] of [['ad_spend',-50000],['service_fee',-25000]])await tx.query("insert into public.wallet_entries(wallet_id,organization_id,currency,kind,amount_minor,description,source_reference) values($1,$2,'CNY',$3,$4,'FICTIONAL BILL',$5)",[targetWallet,target,kind,amount,'monthly-statement:'+statement]);});
 return statement;
}
let oldBill:string,newBill:string;
it('keeps two independent company bases for the same agent with explicit new consent',async()=>{
 await command(1,'assignment_save',{agentId:agent,organizationId:org,from:'2026-01-01',until:'',rateBps:500,basis:'service',waitDays:30});
 await command(1,'assignment_save',{agentId:agent,organizationId:other,from:'2026-01-01',until:'',rateBps:500,basis:'china_service',waitDays:0});
 await as(1,"select public.configure_partner_automation($1,true,'2026-01-01',null,null,0,'FICTIONAL TWO COMPANY AUTHORIZATION')",[agent]);
 const collection=uid(seq++);await db.query("insert into public.collection_accounts(id,legal_name,bank_name,account_number,verification_reference,created_by) values($1,'FICTIONAL NONPAYABLE','FICTIONAL BANK','TEST-NOT-PAYABLE-001','FICTIONAL-TEST-ONLY-001',$2)",[collection,uid(1)]);
 for(const [target,w,credit] of [[org,wallet,900000],[other,otherWallet,1000000]] as const){await db.query("insert into public.wallet_entries(wallet_id,organization_id,currency,kind,amount_minor,description,source_reference) values($1,$2,'CNY','topup',$3,'FICTIONAL CREDIT',$4)",[w,target,credit,uid(seq++)]);await db.query("insert into public.bank_receipts(wallet_id,organization_id,collection_account_id,amount_minor,payer_name,bank_reference,booked_date,evidence_reference,status,prepared_by,reviewed_by,reviewed_at,review_note) values($1,$2,$3,1000000,'FICTIONAL PAYER',$4,'2026-01-01','FICTIONAL EVIDENCE','credited',$5,$6,now(),'FICTIONAL VERIFIED')",[w,target,collection,'FICTIONAL-'+seq++,uid(2),uid(3)]);}
 oldBill=await bill(org,wallet,'adacct_legacy_basis_fixture');newBill=await bill(other,otherWallet,'adacct_6b07cca2f6988197b787d60f3cd6b35e');
 // Current customer rates must not rewrite the pinned published fee base.
 await db.query("insert into public.monthly_pricing_rates(organization_id,effective_month,china_bps,created_by) values($1,'2026-01-01',9999,$2)",[other,uid(1)]);
});
it('manually calculates CNY200 x 5%=10 for China-only, keeping the old CNY250 x 5%=12.50 basis',async()=>{
 const rollback=Symbol('rollback');try{await db.transaction(async tx=>{await tx.exec('set local role authenticated');await tx.query("select set_config('request.jwt.claim.sub',$1,true),set_config('request.jwt.claims',$2,true)",[uid(2),JSON.stringify({aal:'aal2',session_id:sessions.get(2)})]);
 for(const statement of [oldBill,newBill])await tx.query('select public.partner_finance_action($1,$2,$3)',['commission_prepare',uid(seq++),{statementId:statement,note:'FICTIONAL MANUAL BASIS CHECK'}]);
 await tx.exec('reset role');const rows=(await tx.query<any>('select basis,base_minor::text,amount_minor::text from public.partner_commissions order by basis')).rows;expect(rows).toEqual([{basis:'china_service',base_minor:'20000',amount_minor:'1000'},{basis:'service',base_minor:'25000',amount_minor:'1250'}]);throw rollback;});}catch(e){if(e!==rollback)throw e;}
});
it('retains an approved historical manual commission on its own thirty-day waiting period',async()=>{
 const legacy=await command(2,'commission_prepare',{statementId:oldBill});await command(3,'commission_review',{id:legacy.id,decision:'approve'});
 expect((await db.query<any>("select amount_minor::text,approval_mode,status,settlement_id,available_on>(now() at time zone 'Asia/Shanghai')::date waiting from public.partner_commissions where id=$1",[legacy.id])).rows[0]).toEqual({amount_minor:'1250',approval_mode:'manual',status:'approved',settlement_id:null,waiting:true});
});
it('continues to block pending reviews and approved or pending deductions before paying automated items',async()=>{
 for(const status of ['pending','approved']){const rollback=Symbol('rollback');try{await db.transaction(async tx=>{
 await tx.query("insert into public.partner_commissions(agent_id,assignment_id,organization_id,statement_id,parent_id,period,kind,base_minor,rate_bps,amount_minor,basis,available_on,evidence,status,prepared_by,reviewed_by) select agent_id,assignment_id,organization_id,statement_id,id,period,'adjustment',0,rate_bps,-100,basis,current_date,'FICTIONAL DEDUCTION',$1,$2,case when $1='approved' then $3::uuid end from public.partner_commissions where statement_id=$4 and kind='earned'",[status,uid(2),uid(3),oldBill]);
 await tx.exec('set local role service_role');const r=(await tx.query<any>('select public.run_partner_automation($1) result',[org])).rows[0].result;expect(r).toMatchObject({state:'manual_required',reason:'manual_commission_or_adjustment'});await tx.exec('reset role');expect((await tx.query('select * from public.partner_commissions where statement_id=$1',[newBill])).rows).toHaveLength(0);throw rollback;
 });}catch(e){if(e!==rollback)throw e;}}
});
it('automatically uses the exact same independent bases and aggregates once without a payment',async()=>{
 const run=async()=>db.transaction(async tx=>{await tx.exec('set local role service_role');return (await tx.query<any>('select public.run_partner_automation($1) result',[org])).rows[0].result;});
 const result=await run();expect(result).toMatchObject({state:'approved',commissionCount:1});
 expect((await db.query<any>('select basis,base_minor::text,amount_minor::text,status from public.partner_commissions order by basis')).rows).toEqual([{basis:'china_service',base_minor:'20000',amount_minor:'1000',status:'approved'},{basis:'service',base_minor:'25000',amount_minor:'1250',status:'approved'}]);
 expect((await db.query<any>('select total_minor::text,status,paid_at from public.partner_settlements')).rows).toEqual([{total_minor:'1000',status:'approved',paid_at:null}]);
 expect((await run()).state).toBe('idle');expect((await db.query('select * from public.partner_payments')).rows).toHaveLength(0);expect((await db.query<any>("select approval_mode,settlement_id,available_on>(now() at time zone 'Asia/Shanghai')::date waiting from public.partner_commissions where statement_id=$1",[oldBill])).rows[0]).toEqual({approval_mode:'manual',settlement_id:null,waiting:true});
});
it('fails closed for missing or inconsistent pinned breakdowns and rejects direct unprivileged helper access',async()=>{
 await expect(as(2,'select public.partner_commission_base($1,$2)',[newBill,'china_service'])).rejects.toThrow(/permission denied/);
 for(const data of [{customerCostMinor:'5000',upstreamCnyMinor:'50000',finalMinor:'75000'},{chinaFeeCnyMinor:'21000',customerCostMinor:'5000',upstreamCnyMinor:'50000',finalMinor:'75000'}]){
 const malformed=await bill(other,otherWallet,'adacct_malformed_basis_'+seq++,data);
 await expect(command(2,'commission_prepare',{statementId:malformed})).rejects.toThrow(/breakdown|differs/);
 const result=await db.transaction(async tx=>{await tx.exec('set local role service_role');return (await tx.query<any>('select public.run_partner_automation($1) result',[org])).rows[0].result;});expect(result).toMatchObject({state:'manual_required',reason:'commission_basis_unavailable'});
 }
 expect((await db.query('select * from public.partner_commissions')).rows).toHaveLength(2);
});
