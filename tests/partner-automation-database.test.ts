import {PGlite} from '@electric-sql/pglite';
import {beforeAll,afterAll,it,expect} from 'vitest';
import {applyMigrationsThrough} from './fixtures/migrations';
let db:PGlite;const uid=(n:number)=>`d0000000-0000-4000-8000-${String(n).padStart(12,'0')}`;const org=uid(100),other=uid(101);let wallet:string,otherWallet:string,agent:string,policy:string;let seq=500;const sessions=new Map<number,string>();
async function as(n:number,sql:string,args:unknown[]=[],aal='aal2'){await db.exec(`begin;set local role authenticated;select set_config('request.jwt.claim.sub','${uid(n)}',true);select set_config('request.jwt.claims','${JSON.stringify({aal,session_id:sessions.get(n)})}',true);`);try{const r=await db.query<any>(sql,args);await db.exec('commit');return r.rows;}catch(e){await db.exec('rollback');throw e;}}
async function command(n:number,action:string,data:Record<string,unknown>,request=uid(seq++)){try{return (await as(n,'select public.partner_finance_action($1,$2,$3) data',[action,request,{note:'FICTIONAL TEST EVIDENCE',...data}]))[0].data;}catch(e){throw Error(`${n} ${action}: ${(e as Error).message}`)}}
beforeAll(async()=>{db=new PGlite();await db.exec(`create role anon;create role authenticated;create role service_role bypassrls;create schema auth;create table auth.users(id uuid primary key,email text,email_confirmed_at timestamptz,phone text,phone_confirmed_at timestamptz,deleted_at timestamptz,banned_until timestamptz);create table auth.sessions(id uuid primary key default gen_random_uuid(),user_id uuid,created_at timestamptz default clock_timestamp());create function auth.uid() returns uuid language sql stable as $$select nullif(current_setting('request.jwt.claim.sub',true),'')::uuid$$;create function auth.jwt() returns jsonb language sql stable as $$select coalesce(nullif(current_setting('request.jwt.claims',true),'')::jsonb,'{}'::jsonb)$$;grant usage on schema public,auth to anon,authenticated,service_role;create schema storage;grant usage on schema storage to authenticated;create table storage.buckets(id text primary key,name text,public boolean,file_size_limit bigint,allowed_mime_types text[]);create table storage.objects(id uuid primary key default gen_random_uuid(),bucket_id text references storage.buckets(id),name text not null,unique(bucket_id,name));alter table storage.objects enable row level security;grant select,insert,update,delete on storage.objects to authenticated;`);await applyMigrationsThrough(db,65);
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

async function run(){return (await db.transaction(async tx=>{await tx.exec('set local role service_role');return tx.query<any>('select public.run_partner_automation($1) result',[org]);})).rows[0].result;}
let statement:string;
async function authorize(commissionLimit:number|null=null,settlementLimit:number|null=null){const r=(await db.query<any>('select revision from public.partner_automation_policies where agent_id=$1',[agent])).rows[0]?.revision||0;return as(1,"select public.configure_partner_automation($1,true,'2026-01-01',$2,$3,$4,'FICTIONAL AUTOMATION AUTHORIZATION')",[agent,commissionLimit,settlementLimit,r]);}
it('requires owner authorization and a service worker; has no default enablement',async()=>{
 expect(await run()).toEqual({state:'disabled'});
 await command(1,'assignment_save',{agentId:agent,organizationId:org,from:'2026-01-01',until:'',rateBps:1000,basis:'service',waitDays:0});
 await expect(as(2,"select public.configure_partner_automation($1,true,'2026-01-01',null,null,0,'FICTIONAL')",[agent])).rejects.toThrow();
 await expect(as(5,'select public.run_partner_automation($1)',[org])).rejects.toThrow();
 await authorize();
});
it('automatically approves exact commissions and a settlement once without a human actor, payment or wallet change',async()=>{
 const ad=uid(700),binding=uid(701),snapshot=uid(702),quote=uid(703),draft=uid(704);statement=uid(705);
 await db.query("insert into public.ad_accounts(id,organization_id,platform,external_id,label) values($1,$2,'openai','PARTNER-FIXTURE','FICTIONAL AD ACCOUNT')",[ad,org]);
 await db.query("insert into public.ads_reporting_bindings(id,account_id,ad_account_id,organization_id,ownership_reference,created_by,updated_by) values($1,'adacct_PARTNER_FIXTURE',$2,$3,'FICTIONAL OWNERSHIP',$4,$4)",[binding,ad,org,uid(1)]);
 await db.query("insert into public.ads_reporting_snapshots(id,request_id,account_id,account_name,currency,timezone,since,until,check_status,daily_spend_micros,period_spend_micros,report,created_by) values($1,$1,'adacct_PARTNER_FIXTURE','FIXTURE','CAD','America/Vancouver','2026-01-01','2026-01-31','matched',10000000,10000000,'{}',$2)",[snapshot,uid(1)]);
 await db.query("insert into public.agency_quote_snapshots(id,organization_id,period,revision,request_id,request_fingerprint,private_snapshot,created_by) values($1,$2,'2026-01-01',1,$1,$3,'{}',$4)",[quote,org,'a'.repeat(64),uid(1)]);
 await db.query("insert into public.monthly_settlement_drafts(id,organization_id,binding_id,snapshot_id,quote_id,month,source_cad_minor,total_cny_minor,agreement_reference,note,prepared_by) values($1,$2,$3,$4,$5,'2026-01-01',1000,10000,'FICTIONAL AGREEMENT','FICTIONAL NOTE',$6)",[draft,org,binding,snapshot,quote,uid(2)]);
 await db.exec('begin');try{await db.query("insert into public.monthly_client_statements(id,draft_id,organization_id,binding_id,wallet_id,month,upstream_cny_minor,service_cny_minor,total_cny_minor,summary_zh,usage,published_by,published_at) values($1,$2,$3,$4,$5,'2026-01-01',6000,4000,10000,'[ACCEPTANCE-TEST-NOT-PAYABLE] FICTIONAL POSTED BILL','{}',$6,clock_timestamp())",[statement,draft,org,binding,wallet,uid(1)]);for(const [kind,amount] of [['ad_spend',-6000],['service_fee',-4000]])await db.query('insert into public.wallet_entries(wallet_id,organization_id,currency,kind,amount_minor,description,source_reference) values($1,$2,\'CNY\',$3,$4,\'FICTIONAL BILL\',$5)',[wallet,org,kind,amount,'monthly-statement:'+statement]);await db.exec('commit');}catch(e){await db.exec('rollback');throw e;}
 expect((await run()).reason).toBe('receipt_support');
 const account=uid(706);await db.query("insert into public.collection_accounts(id,legal_name,bank_name,account_number,verification_reference,created_by) values($1,'FICTIONAL LEGAL','FICTIONAL BANK','TESTONLY123','FICTIONAL ORIGINAL',$2)",[account,uid(1)]);
 await db.query("insert into public.bank_receipts(wallet_id,organization_id,collection_account_id,amount_minor,payer_name,bank_reference,booked_date,evidence_reference,status,prepared_by,reviewed_by,reviewed_at,review_note) values($1,$2,$3,100000,'FICTIONAL PAYER','TESTBANKSOURCE','2026-01-01','FICTIONAL ORIGINAL','credited',$4,$5,now(),'FICTIONAL VERIFIED')",[wallet,org,account,uid(2),uid(3)]);

 const before=(await db.query<any>('select sum(amount_minor)::text balance from public.wallet_entries where wallet_id=$1',[wallet])).rows[0].balance;
 // Disposable savepoints probe rules without changing authorization history or the baseline fixture.
 async function blocked(sql:string,args:unknown[],reason:string){const rollback=Symbol('rollback');try{await db.transaction(async tx=>{await tx.query(sql,args);await tx.exec('set local role service_role');const result=(await tx.query<any>('select public.run_partner_automation($1) result',[org])).rows[0].result;expect(result.state).toBe('manual_required');expect(result.reason).toBe(reason);await tx.exec('reset role');expect((await tx.query('select * from public.partner_commissions')).rows).toHaveLength(0);throw rollback;});}catch(e){if(e!==rollback)throw e;}}
 await blocked("insert into public.monthly_statement_differences(statement_id,fingerprint,original_micros,observed_micros,report) values($1,'FICTIONAL-DIFFERENCE',100,200,'{}')",[statement],'source_difference_or_adjustment');
 await blocked('update public.partner_automation_policies set commission_limit=399 where agent_id=$1',[agent],'commission_limit');
 await blocked('update public.partner_automation_policies set settlement_limit=399 where agent_id=$1',[agent],'settlement_limit');
 await blocked("insert into public.balance_refunds(wallet_id,organization_id,policy_id,gross_minor,fee_minor,net_minor,policy_snapshot,reason,requested_by) values($1,$2,$3,100,2,98,'{}','FICTIONAL REFUND',$4)",[wallet,org,policy,uid(4)],'refund_or_billing_dispute');
 await blocked("insert into public.service_requests(organization_id,category,subject,created_by) values($1,'billing','FICTIONAL DISPUTE',$2)",[org,uid(1)],'refund_or_billing_dispute');
 const first=await run();expect(first.state).toBe('approved');expect(first.commissionCount).toBe(1);expect(first.settlementId).toBeTruthy();
 expect((await db.query<any>('select amount_minor::text,status,prepared_by,reviewed_by,approval_mode from public.partner_commissions')).rows).toEqual([{amount_minor:'400',status:'approved',prepared_by:null,reviewed_by:null,approval_mode:'automatic_rules'}]);
 expect((await db.query<any>('select total_minor::text,status,prepared_by,reviewed_by,approved_by,paid_at from public.partner_settlements')).rows).toEqual([{total_minor:'400',status:'approved',prepared_by:null,reviewed_by:null,approved_by:null,paid_at:null}]);
 expect((await run()).state).toBe('idle');
 expect((await db.query('select * from public.partner_payments')).rows).toHaveLength(0);
 expect((await db.query<any>('select sum(amount_minor)::text balance from public.wallet_entries where wallet_id=$1',[wallet])).rows[0].balance).toBe(before);
 const view=(await as(5,"select public.read_partner_workspace('settlements') data"))[0].data;
 expect(view.settlements[0].prepared_by_me).toBe(false);
 expect((await as(5,'select public.read_partner_automation() data'))[0].data).toHaveLength(1);
 await expect(as(4,'select public.read_partner_automation()')).rejects.toThrow();
});
it('keeps offline payment preparation and independent bank verification after automatic approval',async()=>{
 const settlement=(await db.query<any>('select id from public.partner_settlements')).rows[0].id;
 const payment=await command(2,'payment_record',{id:settlement,kind:'commission',amountMinor:'400',bankReference:'FICTIONAL-NO-REAL-TRANSFER',payeeReference:'FICTIONAL NONPAYABLE AGENT',paidOn:'2026-11-01'});
 expect((await db.query<any>('select status from public.partner_settlements where id=$1',[settlement])).rows[0].status).toBe('payment_pending');
 await expect(command(2,'payment_verify',{id:payment.id,decision:'approve'})).rejects.toThrow(/Independent/);
 await command(3,'payment_verify',{id:payment.id,decision:'approve'});
 expect((await db.query<any>('select status from public.partner_settlements where id=$1',[settlement])).rows[0].status).toBe('paid');
});
it('freezes changed assignment authorizations and keeps all prior approvals immutable',async()=>{
 await command(1,'assignment_save',{agentId:agent,organizationId:other,from:'2026-01-01',until:'',rateBps:1000,basis:'service',waitDays:0});
 expect((await run()).reason).toBe('authorization_changed');
 const attention=(await as(1,'select public.get_home_attention() data'))[0].data;expect(attention.items.some((i:any)=>i.key==='partner_auto_exception'&&i.bucket==='attention')).toBe(true);
 expect((await db.query('select * from public.partner_commissions')).rows).toHaveLength(1);
 await authorize();expect((await run()).reason).toBe('test_scope');
 await expect(db.query("update public.partner_commissions set amount_minor=1")).rejects.toThrow(/immutable/);
 await expect(db.query("update public.partner_automation_authorizations set snapshot='{}'")).rejects.toThrow(/immutable/);
});
