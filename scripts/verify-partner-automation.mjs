// Native PostgreSQL, simultaneous connections; fictional local fixtures only.
import {spawn} from 'node:child_process';
import {randomUUID} from 'node:crypto';
import {readFile,readdir} from 'node:fs/promises';
import assert from 'node:assert/strict';
const container='kbjm-auto-release-'+randomUUID().slice(0,8),actor=randomUUID();let started=false;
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
 const dates=await json(sql(`select json_build_object('month',(date_trunc('month',now() at time zone 'UTC')-interval '1 month')::date,'until',(date_trunc('month',now() at time zone 'UTC')-interval '1 day')::date)`));
 async function fixture(verified=true,accountOverride){const org=randomUUID(),account=accountOverride||'adacct_'+randomUUID();await sql(`insert into public.organizations(id,name) values('${org}','FICTIONAL NATIVE RELEASE');`);
 const report={version:'ads-readonly-v1',account:{id:account,name:'FICTIONAL',currency_code:'CAD',timezone:'UTC'},since:dates.month,until:dates.until,check:'matched',startBoundary:'requested',endBoundary:'exclusive',dailySpendMicros:'100000000',periodSpendMicros:'100000000',missingDates:[],rawSha256:'a'.repeat(64),rawResponses:[{path:'/ad_account',body:'FICTIONAL'}],daily:Array.from({length:Number(dates.until.slice(-2))},(_,i)=>({date:dates.month.slice(0,8)+String(i+1).padStart(2,'0'),spendMicros:i?'0':'100000000',impressions:'1',clicks:'0'}))};
 const sid=await json(as('authenticated',`select to_jsonb(public.save_ads_reporting_snapshot('${randomUUID()}',${quote(JSON.stringify(report))}::jsonb))`));
 const binding=await json(as('authenticated',`select to_jsonb(public.bind_ads_reporting_account('${sid}','${org}','FICTIONAL OWNERSHIP'))`));
 await as('authenticated',`select public.configure_monthly_automation('${binding}',true,'FICTIONAL FEES','${dates.month}')`);
 const rates=await json(as('authenticated',`select public.get_monthly_auto_release_rates('${binding}')`));
 await as('authenticated',`select public.configure_monthly_auto_release('${binding}',true,null::bigint,null::integer,'FICTIONAL RELEASE AUTHORIZATION','${rates.token}'::text)`);
 const job=await json(as('service_role',`select public.claim_monthly_automation('${account}')`));
 const rule=(basis,bps)=>({mode:'percentage',basis,basisPoints:bps,fixedMinor:'0',minimumMinor:'0',waiveWhenZero:true});
 const snapshot={calculationVersion:'two-agency-v1',status:'draft',rateMode:'automatic',rate:'1.00000000',referenceDate:dates.until,source:'Bank of Canada',canadaRule:rule('platform_ad_spend',1500),chinaRule:rule('upstream_total',2000),transferRule:{mode:'markup',basisPoints:500,fixedMinor:'0',bearer:'customer',includedInRate:false},sourceCadMinor:'10000',canadaFeeCadMinor:'1500',upstreamCadMinor:'11500',adCnyMinor:'10000',canadaFeeCnyMinor:'1500',upstreamCnyMinor:'11500',chinaFeeCnyMinor:'2300',totalCnyMinor:'13800',costMinor:'575',customerCostMinor:'575',agencyCostMinor:'0',finalMinor:'14375',costUnit:'zhidian_cn',note:'FICTIONAL',referenceProof:{rate:'1.00000000',date:dates.until,source:'Bank of Canada',series:'FXCNYCAD',originalCnyCad:'1',fetchedAt:new Date().toISOString(),billingMonth:job.month,policy:'month_end_last_published',sourceUrl:`https://www.bankofcanada.ca/valet/observations/FXCNYCAD/json?start_date=${dates.month}&end_date=${dates.until}`},automation:{version:'monthly-draft-v1',sourceId:job.id,bindingId:binding,agreement:job.agreement,systemRevision:null,customerRevision:null}};
 // Seed an elapsed first observation only inside this disposable local historical fixture.
 if(!verified)return {account,binding,org,job,report,snapshot};
 await sql(`insert into public.monthly_source_observations(job_id,fingerprint,raw_sha256,report,observed_at) values('${job.id}',public.monthly_source_fingerprint(${quote(JSON.stringify(report))}::jsonb),'${'a'.repeat(64)}',${quote(JSON.stringify(report))}::jsonb,clock_timestamp()-interval '13 hours')`);
 const observed=await json(as('service_role',`select public.observe_monthly_source('${job.id}','${job.leaseToken}',${quote(JSON.stringify(report))}::jsonb)`));assert.equal(observed.state,'stable');
 const saved=await json(as('service_role',`select public.complete_monthly_automation('${job.id}','${job.leaseToken}',${quote(JSON.stringify(report))}::jsonb,${quote(JSON.stringify(snapshot))}::jsonb)`));
 const wallet=await json(sql(`insert into public.client_wallets(organization_id,currency) values('${org}','CNY') on conflict(organization_id,currency) do update set currency=excluded.currency returning to_jsonb(id)`));await sql(`insert into public.wallet_entries(wallet_id,organization_id,currency,kind,amount_minor,description,source_reference) values('${wallet}','${org}','CNY','topup',100000,'FICTIONAL LOCAL CREDIT','${randomUUID()}')`);
 return {account,binding,org,wallet,report,...saved};}
 const release=f=>json(as('service_role',`select public.release_automatic_month('${f.account}',null)`));

 const f=await fixture();const agentUser=randomUUID(),agentId=randomUUID(),assignment=randomUUID(),collection=randomUUID(),receiptReviewer=randomUUID();
 await sql(`alter table auth.users add column email text,add column email_confirmed_at timestamptz;
 update public.organizations set name='财务流程验收企业（虚构）' where id='${f.org}';
 insert into auth.users(id,email,email_confirmed_at) values('${agentUser}','agent-native@example.test',now()),('${receiptReviewer}','reviewer-native@example.test',now());
 insert into public.staff_members(user_id,role) values('${receiptReviewer}','admin');
 insert into public.partner_agents(id,user_id,label,expected_email,active,agreement,created_by) values('${agentId}','${agentUser}','FICTIONAL NATIVE AGENT','agent-native@example.test',true,'FICTIONAL LOCAL AGREEMENT','${actor}');
 insert into public.partner_assignments(id,agent_id,organization_id,valid_from,rate_bps,basis,wait_days,evidence,created_by) values('${assignment}','${agentId}','${f.org}','${dates.month}',500,'china_service',0,'FICTIONAL LOCAL ASSIGNMENT','${actor}');
 insert into public.collection_accounts(id,legal_name,bank_name,account_number,verification_reference,created_by) values('${collection}','FICTIONAL NONPAYABLE','FICTIONAL BANK','TEST-NOT-PAYABLE-001','FICTIONAL-TEST-ONLY-001','${actor}');
 insert into public.bank_receipts(wallet_id,organization_id,collection_account_id,amount_minor,payer_name,bank_reference,booked_date,evidence_reference,status,prepared_by,reviewed_by,reviewed_at,review_note) values('${f.wallet}','${f.org}','${collection}',100000,'FICTIONAL PAYER','FICTIONAL-NATIVE','${dates.month}','FICTIONAL EVIDENCE','credited','${actor}','${receiptReviewer}',now(),'FICTIONAL LOCAL FIXTURE');`);
 const legacy=await fixture(true,'adacct_6b07cca2f6988197b787d60f3cd6b35e'),legacyAssignment=randomUUID();
 const legacyBill=await json(as('service_role',`select public.release_automatic_month('${legacy.account}',null)`));assert.equal(legacyBill.state,'published');
 await sql(`insert into public.partner_assignments(id,agent_id,organization_id,valid_from,rate_bps,basis,wait_days,evidence,created_by) values('${legacyAssignment}','${agentId}','${legacy.org}','${dates.month}',500,'service',30,'FICTIONAL LEGACY THIRTY DAY TERMS','${actor}');
 insert into public.bank_receipts(wallet_id,organization_id,collection_account_id,amount_minor,payer_name,bank_reference,booked_date,evidence_reference,status,prepared_by,reviewed_by,reviewed_at,review_note) values('${legacy.wallet}','${legacy.org}','${collection}',100000,'FICTIONAL PAYER','FICTIONAL-LEGACY-NATIVE','${dates.month}','FICTIONAL EVIDENCE','credited','${actor}','${receiptReviewer}',now(),'FICTIONAL LOCAL VERIFIED');
 insert into public.partner_commissions(agent_id,assignment_id,organization_id,statement_id,period,kind,base_minor,rate_bps,amount_minor,basis,available_on,evidence,status,prepared_by,reviewed_by,review_note) select '${agentId}','${legacyAssignment}',organization_id,id,month,'earned',service_cny_minor,500,floor((service_cny_minor::numeric*500+5000)/10000),'service',(now() at time zone 'Asia/Shanghai')::date+30,'FICTIONAL HUMAN APPROVED LEGACY','approved','${actor}','${receiptReviewer}','FICTIONAL INDEPENDENT REVIEW' from public.monthly_client_statements where id='${legacyBill.statementId}';`);
 await as('authenticated',`select public.configure_partner_automation('${agentId}',true,'${dates.month}',null,null,0,'FICTIONAL AUTO APPROVAL AUTHORIZATION')`);
 const statement=await json(as('service_role',`select public.release_automatic_month('${f.account}','${f.org}')`));assert.equal(statement.state,'published');
 const before=(await sql(`select sum(amount_minor) from public.wallet_entries where wallet_id='${f.wallet}'`)).trim();
 const results=await Promise.all(Array.from({length:5},()=>json(as('service_role',`select public.run_partner_automation('${f.org}')`))));
 assert.equal(results.filter(r=>r.state==='approved').length,1);
 assert.equal(results.filter(r=>r.state==='idle').length,4);
 assert.equal((await sql(`select count(*) from public.partner_commissions where agent_id='${agentId}' and status='approved' and prepared_by is null and reviewed_by is null and approval_mode='automatic_rules'`)).trim(),'1');
 assert.equal((await sql(`select count(*) from public.partner_settlements where agent_id='${agentId}' and status='approved' and prepared_by is null and reviewed_by is null and approved_by is null and paid_at is null`)).trim(),'1');
 assert.equal((await sql(`select base_minor::text||':'||amount_minor::text from public.partner_commissions where agent_id='${agentId}' and basis='china_service'`)).trim(),'2300:115');
 assert.equal((await sql(`select count(*) from public.partner_settlement_items`)).trim(),'1');
 assert.equal((await sql(`select count(*) from public.partner_payments`)).trim(),'0');
 assert.equal((await sql(`select count(*) from public.partner_commissions where agent_id='${agentId}' and approval_mode='manual' and status='approved' and settlement_id is null and available_on>(now() at time zone 'Asia/Shanghai')::date`)).trim(),'1');
 assert.equal((await sql(`select sum(amount_minor) from public.wallet_entries where wallet_id='${f.wallet}'`)).trim(),before);
 console.log('PASS: PostgreSQL 17, five simultaneous partner workers create exactly one approved commission and settlement, one membership item, no fabricated human actors, no payment or wallet changes; approved legacy manual commission retains its thirty-day wait without blocking automated items.');
}finally{if(started)await docker(['rm','-f',container]);}
