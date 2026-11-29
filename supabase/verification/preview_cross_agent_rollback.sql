-- PREVIEW TEST PROJECT ONLY (ziijwwbcpuynkaxsbdvg). Run the ENTIRE file.
-- Temporary fictional identities/metadata and ledger rows, rolled back at the end.
-- Database claims are simulated; this does not test browser sign-in or real file bytes.
-- No external API, bank transfer, existing user or existing business record is modified.
begin;
set local lock_timeout='5s';set local statement_timeout='60s';
select pg_advisory_xact_lock(187654321,740001);
do $$begin
 if exists(select 1 from auth.users where id::text like 'e7400000-%') or exists(select 1 from public.organizations where id::text like 'e7400000-%') then raise exception 'Reserved fixture IDs already exist; stop';end if;
end $$;
insert into auth.users(id,email,email_confirmed_at) values('e7400000-0000-4000-8000-000000000001','rollback-admin-e740@example.invalid',now());
insert into public.staff_members(user_id,role) values('e7400000-0000-4000-8000-000000000001','admin');

insert into auth.users(id,email,email_confirmed_at) values('e7400000-0000-4000-8000-000000000011','rollback-agent-e740-1@example.invalid',now());
insert into auth.sessions(id,user_id,created_at) values('e7400000-0000-4000-8000-000000000021','e7400000-0000-4000-8000-000000000011',now());
insert into public.organizations(id,name) values('e7400000-0000-4000-8000-000000000101','ROLLBACK ONLY Agent Scope 1');
insert into public.client_wallets(id,organization_id,currency) values('e7400000-0000-4000-8000-000000000201','e7400000-0000-4000-8000-000000000101','CNY');
insert into public.partner_agents(id,user_id,label,expected_email,active,session_after,agreement,created_by) values('e7400000-0000-4000-8000-000000000301','e7400000-0000-4000-8000-000000000011','ROLLBACK Agent 1','rollback-agent-e740-1@example.invalid',true,now()-interval '1 hour','FICTIONAL AGREEMENT','e7400000-0000-4000-8000-000000000001');
insert into public.partner_assignments(id,agent_id,organization_id,valid_from,rate_bps,basis,wait_days,evidence,created_by) values('e7400000-0000-4000-8000-000000000401','e7400000-0000-4000-8000-000000000301','e7400000-0000-4000-8000-000000000101','2026-01-01',500,'service',15,'FICTIONAL SCOPE','e7400000-0000-4000-8000-000000000001');
insert into public.ad_accounts(id,organization_id,platform,external_id,label) values('e7400000-0000-4000-8000-000000000501','e7400000-0000-4000-8000-000000000101','openai','ROLLBACK-E740-1','FICTIONAL AD');
insert into public.ads_reporting_bindings(id,account_id,ad_account_id,organization_id,ownership_reference,created_by,updated_by) values('e7400000-0000-4000-8000-000000000701','adacct_ROLLBACK_E740_1','e7400000-0000-4000-8000-000000000501','e7400000-0000-4000-8000-000000000101','FICTIONAL OWNERSHIP','e7400000-0000-4000-8000-000000000001','e7400000-0000-4000-8000-000000000001');
insert into public.ads_reporting_snapshots(id,request_id,account_id,account_name,currency,timezone,since,until,check_status,daily_spend_micros,period_spend_micros,report,created_by) values('e7400000-0000-4000-8000-000000000601','e7400000-0000-4000-8000-000000000601','adacct_ROLLBACK_E740_1','FICTIONAL','CAD','America/Vancouver','2026-01-01','2026-01-31','matched',10000000,10000000,'{}','e7400000-0000-4000-8000-000000000001');
insert into public.agency_quote_snapshots(id,organization_id,period,revision,request_id,request_fingerprint,private_snapshot,created_by) values('e7400000-0000-4000-8000-000000000801','e7400000-0000-4000-8000-000000000101','2026-01-01',1,'e7400000-0000-4000-8000-000000000801',repeat('a',64),'{}','e7400000-0000-4000-8000-000000000001');
insert into public.monthly_settlement_drafts(id,organization_id,binding_id,snapshot_id,quote_id,month,source_cad_minor,total_cny_minor,agreement_reference,note,prepared_by) values('e7400000-0000-4000-8000-000000000901','e7400000-0000-4000-8000-000000000101','e7400000-0000-4000-8000-000000000701','e7400000-0000-4000-8000-000000000601','e7400000-0000-4000-8000-000000000801','2026-01-01',1000,10000,'FICTIONAL','ROLLBACK ONLY','e7400000-0000-4000-8000-000000000001');
insert into public.monthly_client_statements(id,draft_id,organization_id,binding_id,wallet_id,month,upstream_cny_minor,service_cny_minor,total_cny_minor,summary_zh,usage,published_by) values('e7400000-0000-4000-8000-000000001001','e7400000-0000-4000-8000-000000000901','e7400000-0000-4000-8000-000000000101','e7400000-0000-4000-8000-000000000701','e7400000-0000-4000-8000-000000000201','2026-01-01',6000,4000,10000,'[ACCEPTANCE-TEST-NOT-PAYABLE] ROLLBACK ONLY','{}','e7400000-0000-4000-8000-000000000001');
insert into public.wallet_entries(wallet_id,organization_id,currency,kind,amount_minor,description,source_reference) values('e7400000-0000-4000-8000-000000000201','e7400000-0000-4000-8000-000000000101','CNY','ad_spend',-6000,'ROLLBACK ONLY','monthly-statement:e7400000-0000-4000-8000-000000001001'),('e7400000-0000-4000-8000-000000000201','e7400000-0000-4000-8000-000000000101','CNY','service_fee',-4000,'ROLLBACK ONLY','monthly-statement:e7400000-0000-4000-8000-000000001001');
insert into public.partner_settlements(id,agent_id,period,total_minor,prepared_by) values('e7400000-0000-4000-8000-000000001201','e7400000-0000-4000-8000-000000000301','2026-01-01',200,'e7400000-0000-4000-8000-000000000001');
insert into public.partner_commissions(id,agent_id,assignment_id,organization_id,statement_id,period,kind,base_minor,rate_bps,amount_minor,basis,available_on,evidence,prepared_by,settlement_id) values('e7400000-0000-4000-8000-000000001101','e7400000-0000-4000-8000-000000000301','e7400000-0000-4000-8000-000000000401','e7400000-0000-4000-8000-000000000101','e7400000-0000-4000-8000-000000001001','2026-01-01','earned',4000,500,200,'service','2026-02-15','FICTIONAL SCOPE','e7400000-0000-4000-8000-000000000001','e7400000-0000-4000-8000-000000001201');
insert into public.partner_settlement_items(settlement_id,commission_id,amount_minor) values('e7400000-0000-4000-8000-000000001201','e7400000-0000-4000-8000-000000001101',200);
insert into public.partner_files(id,agent_id,kind,name,object_path,mime,size_bytes,sha256,uploaded_by) values('e7400000-0000-4000-8000-000000001301','e7400000-0000-4000-8000-000000000301','agreement','ROLLBACK ONLY.pdf','e7400000-0000-4000-8000-000000000301/e7400000-0000-4000-8000-000000001301/document.pdf','application/pdf',1,repeat('a',64),'e7400000-0000-4000-8000-000000000001');
insert into storage.objects(id,bucket_id,name) values('e7400000-0000-4000-8000-000000001301','partner-documents','e7400000-0000-4000-8000-000000000301/e7400000-0000-4000-8000-000000001301/document.pdf');

insert into auth.users(id,email,email_confirmed_at) values('e7400000-0000-4000-8000-000000000012','rollback-agent-e740-2@example.invalid',now());
insert into auth.sessions(id,user_id,created_at) values('e7400000-0000-4000-8000-000000000022','e7400000-0000-4000-8000-000000000012',now());
insert into public.organizations(id,name) values('e7400000-0000-4000-8000-000000000102','ROLLBACK ONLY Agent Scope 2');
insert into public.client_wallets(id,organization_id,currency) values('e7400000-0000-4000-8000-000000000202','e7400000-0000-4000-8000-000000000102','CNY');
insert into public.partner_agents(id,user_id,label,expected_email,active,session_after,agreement,created_by) values('e7400000-0000-4000-8000-000000000302','e7400000-0000-4000-8000-000000000012','ROLLBACK Agent 2','rollback-agent-e740-2@example.invalid',true,now()-interval '1 hour','FICTIONAL AGREEMENT','e7400000-0000-4000-8000-000000000001');
insert into public.partner_assignments(id,agent_id,organization_id,valid_from,rate_bps,basis,wait_days,evidence,created_by) values('e7400000-0000-4000-8000-000000000402','e7400000-0000-4000-8000-000000000302','e7400000-0000-4000-8000-000000000102','2026-01-01',500,'service',15,'FICTIONAL SCOPE','e7400000-0000-4000-8000-000000000001');
insert into public.ad_accounts(id,organization_id,platform,external_id,label) values('e7400000-0000-4000-8000-000000000502','e7400000-0000-4000-8000-000000000102','openai','ROLLBACK-E740-2','FICTIONAL AD');
insert into public.ads_reporting_bindings(id,account_id,ad_account_id,organization_id,ownership_reference,created_by,updated_by) values('e7400000-0000-4000-8000-000000000702','adacct_ROLLBACK_E740_2','e7400000-0000-4000-8000-000000000502','e7400000-0000-4000-8000-000000000102','FICTIONAL OWNERSHIP','e7400000-0000-4000-8000-000000000001','e7400000-0000-4000-8000-000000000001');
insert into public.ads_reporting_snapshots(id,request_id,account_id,account_name,currency,timezone,since,until,check_status,daily_spend_micros,period_spend_micros,report,created_by) values('e7400000-0000-4000-8000-000000000602','e7400000-0000-4000-8000-000000000602','adacct_ROLLBACK_E740_2','FICTIONAL','CAD','America/Vancouver','2026-01-01','2026-01-31','matched',10000000,10000000,'{}','e7400000-0000-4000-8000-000000000001');
insert into public.agency_quote_snapshots(id,organization_id,period,revision,request_id,request_fingerprint,private_snapshot,created_by) values('e7400000-0000-4000-8000-000000000802','e7400000-0000-4000-8000-000000000102','2026-01-01',1,'e7400000-0000-4000-8000-000000000802',repeat('a',64),'{}','e7400000-0000-4000-8000-000000000001');
insert into public.monthly_settlement_drafts(id,organization_id,binding_id,snapshot_id,quote_id,month,source_cad_minor,total_cny_minor,agreement_reference,note,prepared_by) values('e7400000-0000-4000-8000-000000000902','e7400000-0000-4000-8000-000000000102','e7400000-0000-4000-8000-000000000702','e7400000-0000-4000-8000-000000000602','e7400000-0000-4000-8000-000000000802','2026-01-01',1000,10000,'FICTIONAL','ROLLBACK ONLY','e7400000-0000-4000-8000-000000000001');
insert into public.monthly_client_statements(id,draft_id,organization_id,binding_id,wallet_id,month,upstream_cny_minor,service_cny_minor,total_cny_minor,summary_zh,usage,published_by) values('e7400000-0000-4000-8000-000000001002','e7400000-0000-4000-8000-000000000902','e7400000-0000-4000-8000-000000000102','e7400000-0000-4000-8000-000000000702','e7400000-0000-4000-8000-000000000202','2026-01-01',6000,4000,10000,'[ACCEPTANCE-TEST-NOT-PAYABLE] ROLLBACK ONLY','{}','e7400000-0000-4000-8000-000000000001');
insert into public.wallet_entries(wallet_id,organization_id,currency,kind,amount_minor,description,source_reference) values('e7400000-0000-4000-8000-000000000202','e7400000-0000-4000-8000-000000000102','CNY','ad_spend',-6000,'ROLLBACK ONLY','monthly-statement:e7400000-0000-4000-8000-000000001002'),('e7400000-0000-4000-8000-000000000202','e7400000-0000-4000-8000-000000000102','CNY','service_fee',-4000,'ROLLBACK ONLY','monthly-statement:e7400000-0000-4000-8000-000000001002');
insert into public.partner_settlements(id,agent_id,period,total_minor,prepared_by) values('e7400000-0000-4000-8000-000000001202','e7400000-0000-4000-8000-000000000302','2026-01-01',200,'e7400000-0000-4000-8000-000000000001');
insert into public.partner_commissions(id,agent_id,assignment_id,organization_id,statement_id,period,kind,base_minor,rate_bps,amount_minor,basis,available_on,evidence,prepared_by,settlement_id) values('e7400000-0000-4000-8000-000000001102','e7400000-0000-4000-8000-000000000302','e7400000-0000-4000-8000-000000000402','e7400000-0000-4000-8000-000000000102','e7400000-0000-4000-8000-000000001002','2026-01-01','earned',4000,500,200,'service','2026-02-15','FICTIONAL SCOPE','e7400000-0000-4000-8000-000000000001','e7400000-0000-4000-8000-000000001202');
insert into public.partner_settlement_items(settlement_id,commission_id,amount_minor) values('e7400000-0000-4000-8000-000000001202','e7400000-0000-4000-8000-000000001102',200);
insert into public.partner_files(id,agent_id,kind,name,object_path,mime,size_bytes,sha256,uploaded_by) values('e7400000-0000-4000-8000-000000001302','e7400000-0000-4000-8000-000000000302','agreement','ROLLBACK ONLY.pdf','e7400000-0000-4000-8000-000000000302/e7400000-0000-4000-8000-000000001302/document.pdf','application/pdf',1,repeat('a',64),'e7400000-0000-4000-8000-000000000001');
insert into storage.objects(id,bucket_id,name) values('e7400000-0000-4000-8000-000000001302','partner-documents','e7400000-0000-4000-8000-000000000302/e7400000-0000-4000-8000-000000001302/document.pdf');
set local role authenticated;

do $scope$
declare v jsonb; k text;
begin
 perform set_config('request.jwt.claim.sub','e7400000-0000-4000-8000-000000000011',true);
 perform set_config('request.jwt.claims',jsonb_build_object('sub','e7400000-0000-4000-8000-000000000011','aal','aal2','session_id','e7400000-0000-4000-8000-000000000021')::text,true);
 foreach k in array array['clients','commissions','settlements','files'] loop
 v:=public.read_partner_workspace(k);
 if v->>'agentId'<>'e7400000-0000-4000-8000-000000000301' then raise exception 'FAIL wrong agent identity';end if;
 if jsonb_array_length(v->k)<>1 then raise exception 'FAIL wrong own record count: %',k;end if;
 if exists(select 1 from jsonb_array_elements(v->k) x where x->>'agent_id' is distinct from 'e7400000-0000-4000-8000-000000000301') then raise exception 'FAIL cross-agent record exposed: %',k;end if;
 end loop;
 if public.can_partner_file_path('e7400000-0000-4000-8000-000000000302/e7400000-0000-4000-8000-000000001302/document.pdf',false) then raise exception 'FAIL other file path allowed';end if;
 if not public.can_partner_file_path('e7400000-0000-4000-8000-000000000301/e7400000-0000-4000-8000-000000001301/document.pdf',false) then raise exception 'FAIL own file inaccessible';end if;
 perform public.read_partner_file('e7400000-0000-4000-8000-000000001301');
 begin perform public.read_partner_file('e7400000-0000-4000-8000-000000001302');raise exception 'FAIL other file metadata allowed';exception when insufficient_privilege then null;end;
 if (select count(*) from storage.objects where bucket_id='partner-documents')<>1 then raise exception 'FAIL storage metadata scope';end if;
 if exists(select 1 from storage.objects where id='e7400000-0000-4000-8000-000000001302') then raise exception 'FAIL other storage object exposed';end if;
end $scope$;

do $scope$
declare v jsonb; k text;
begin
 perform set_config('request.jwt.claim.sub','e7400000-0000-4000-8000-000000000012',true);
 perform set_config('request.jwt.claims',jsonb_build_object('sub','e7400000-0000-4000-8000-000000000012','aal','aal2','session_id','e7400000-0000-4000-8000-000000000022')::text,true);
 foreach k in array array['clients','commissions','settlements','files'] loop
 v:=public.read_partner_workspace(k);
 if v->>'agentId'<>'e7400000-0000-4000-8000-000000000302' then raise exception 'FAIL wrong agent identity';end if;
 if jsonb_array_length(v->k)<>1 then raise exception 'FAIL wrong own record count: %',k;end if;
 if exists(select 1 from jsonb_array_elements(v->k) x where x->>'agent_id' is distinct from 'e7400000-0000-4000-8000-000000000302') then raise exception 'FAIL cross-agent record exposed: %',k;end if;
 end loop;
 if public.can_partner_file_path('e7400000-0000-4000-8000-000000000301/e7400000-0000-4000-8000-000000001301/document.pdf',false) then raise exception 'FAIL other file path allowed';end if;
 if not public.can_partner_file_path('e7400000-0000-4000-8000-000000000302/e7400000-0000-4000-8000-000000001302/document.pdf',false) then raise exception 'FAIL own file inaccessible';end if;
 perform public.read_partner_file('e7400000-0000-4000-8000-000000001302');
 begin perform public.read_partner_file('e7400000-0000-4000-8000-000000001301');raise exception 'FAIL other file metadata allowed';exception when insufficient_privilege then null;end;
 if (select count(*) from storage.objects where bucket_id='partner-documents')<>1 then raise exception 'FAIL storage metadata scope';end if;
 if exists(select 1 from storage.objects where id='e7400000-0000-4000-8000-000000001301') then raise exception 'FAIL other storage object exposed';end if;
end $scope$;
reset role;
select 'PASS' as cross_agent_database_acceptance;
rollback;
select (select count(*) from auth.users where id::text like 'e7400000-%') as fixture_users,
 (select count(*) from public.organizations where id::text like 'e7400000-%') as fixture_companies,
 (select count(*) from public.partner_agents where id::text like 'e7400000-%') as fixture_agents,
 (select count(*) from storage.objects where id::text like 'e7400000-%') as fixture_storage_objects;
