-- Preview only after 063. Explicit owner-authorized real-source/test-ledger accounts.
-- No balances, receipts, authorization flags or account bindings are modified on apply.
begin;
create function public.preview_billing_test_org(p_org uuid) returns boolean
language sql stable security definer set search_path='' as $$
 select exists(select 1 from public.ads_reporting_bindings b where b.organization_id=p_org and b.active and b.account_id in
 ('adacct_6ae4e89a73fc819f9ea4f671c68c849a','adacct_6b07cca2f6988197b787d60f3cd6b35e'))
$$;
revoke all on function public.preview_billing_test_org(uuid) from public,anon;
grant execute on function public.preview_billing_test_org(uuid) to authenticated,service_role;
create function public.list_preview_billing_test_companies(p_legacy uuid) returns jsonb
language sql stable security definer set search_path='' as $$
 select coalesce(jsonb_agg(jsonb_build_object('id',id,'name',name) order by name),'[]'::jsonb)
 from public.organizations where (public.preview_billing_test_org(id) or (id=p_legacy and name='财务流程验收企业（虚构）')) and public.has_ops_capability('finance.read',id)
$$;
revoke all on function public.list_preview_billing_test_companies(uuid) from public,anon,service_role;
grant execute on function public.list_preview_billing_test_companies(uuid) to authenticated;
create function public.open_preview_test_wallet(p_org uuid) returns uuid
language plpgsql security definer set search_path='' as $$
declare wallet uuid;receiver uuid;actor uuid:=auth.uid();
begin
 if not public.has_ops_capability('finance.prepare',p_org) or not exists(select 1 from public.staff_members where user_id=actor and active and role='admin')
 or not public.preview_billing_test_org(p_org) then raise exception 'Authorized test organization required' using errcode='42501';end if;
 select id into receiver from public.collection_accounts where active and account_number='TEST-NOT-PAYABLE-001' and verification_reference='FICTIONAL-TEST-ONLY-001' order by created_at,id limit 1 for share;
 if receiver is null then raise exception 'Configure a nonpayable test receiver first' using errcode='23514';end if;
 insert into public.client_wallets(organization_id,currency) values(p_org,'CNY') on conflict(organization_id,currency) do nothing;
 select id into wallet from public.client_wallets where organization_id=p_org and currency='CNY' for update;
 if exists(select 1 from public.wallet_collection_accounts where wallet_id=wallet and collection_account_id<>receiver) then raise exception 'Existing receiving assignment requires manual investigation' using errcode='40001';end if;
 insert into public.wallet_collection_accounts(wallet_id,collection_account_id,agreement_reference,assigned_by)
 values(wallet,receiver,'FICTIONAL-TEST-AGREEMENT',actor) on conflict(wallet_id) do nothing;
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes)
 values(actor,'preview_test_wallet',wallet,'INSERT',jsonb_build_object('organization_id',p_org,'test_only',true,'no_credit',true));
 return wallet;
end $$;
revoke all on function public.open_preview_test_wallet(uuid) from public,anon,service_role;
grant execute on function public.open_preview_test_wallet(uuid) to authenticated;

create or replace function public.publish_monthly_adjustment(p_draft uuid,p_test_org uuid) returns uuid language plpgsql security definer set search_path='' as $$
declare a public.monthly_adjustment_drafts%rowtype;s public.monthly_client_statements%rowtype;x public.monthly_statement_differences%rowtype;prior bigint;
begin
 if not public.has_staff_access(array['admin']::text[]) then raise exception 'Forbidden' using errcode='42501';end if;
 select * into a from public.monthly_adjustment_drafts where id=p_draft;
 select * into s from public.monthly_client_statements where id=a.statement_id;
 perform 1 from public.client_wallets where id=s.wallet_id for update;
 select * into s from public.monthly_client_statements where id=a.statement_id for update;
 select * into a from public.monthly_adjustment_drafts where id=p_draft for update;
 if a.id is null then raise exception 'Adjustment unavailable' using errcode='22023';end if;
 if exists(select 1 from public.monthly_adjustment_publications where draft_id=a.id) then return a.id;end if;
 if p_test_org is not null and (not exists(select 1 from public.organizations where id=p_test_org and name='财务流程验收企业（虚构）') or (s.organization_id<>p_test_org and not public.preview_billing_test_org(s.organization_id))) then raise exception 'Test scope required' using errcode='42501';end if;
 if not exists(select 1 from public.monthly_adjustment_reviews where draft_id=a.id and decision='approved' and reviewed_by<>a.prepared_by) then raise exception 'Independent approval required' using errcode='23514';end if;
 select * into x from public.monthly_statement_differences where id=a.difference_id;
 if not public.monthly_difference_unresolved(x.id) or exists(select 1 from public.monthly_statement_differences where statement_id=s.id and created_at>x.created_at) then raise exception 'Difference resolved or superseded' using errcode='40001';end if;
 select coalesce(sum(z.amount_minor),0)::bigint into prior from public.monthly_adjustment_drafts z join public.monthly_adjustment_publications p on p.draft_id=z.id where z.statement_id=s.id;
 if prior<>a.prior_adjustment_minor or a.target_minor<>s.total_cny_minor+prior+a.amount_minor then raise exception 'Prior adjustments changed; prepare again' using errcode='40001';end if;
 if a.amount_minor>0 and public.refund_available(s.wallet_id)<a.amount_minor then raise exception 'Insufficient available balance' using errcode='22023';end if;
 insert into public.monthly_adjustment_publications(draft_id,published_by) values(a.id,auth.uid());
 if a.amount_minor<>0 then insert into public.wallet_entries(wallet_id,organization_id,currency,kind,amount_minor,description,source_reference) values(s.wallet_id,s.organization_id,'CNY','adjustment',-a.amount_minor,to_char(s.month,'YYYY-MM')||' 月度账单调整 / Statement adjustment','monthly-adjustment:'||a.id::text);end if;
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'monthly_adjustment_publication',a.id,'INSERT',jsonb_build_object('statement_id',s.id,'amount_minor',a.amount_minor::text,'original_unchanged',true));return a.id;
end $$;

create or replace function public.release_automatic_month(p_account text,p_test_org uuid) returns jsonb
language plpgsql security definer set search_path='' as $$
declare b public.ads_reporting_bindings%rowtype;p public.monthly_auto_release_policies%rowtype;c public.monthly_automation_settings%rowtype;
 j public.monthly_automation_jobs%rowtype;d public.monthly_settlement_drafts%rowtype;q public.agency_quote_snapshots%rowtype;s public.ads_reporting_snapshots%rowtype;
 w public.client_wallets%rowtype;r uuid;statement uuid;reason text:='storage_error';proof jsonb:='[]'::jsonb;expected jsonb;ref jsonb;effective jsonb;
 cad bigint;ca bigint;upcad bigint;adcny bigint;upcny bigint;cn bigint;cost bigint;total bigint;previous bigint;available numeric;rate numeric;end_date date;key text;
begin
 select * into b from public.ads_reporting_bindings where account_id=p_account;
 if b.id is null then return jsonb_build_object('state','idle');end if;
 select * into p from public.monthly_auto_release_policies where binding_id=b.id;
 if p.binding_id is null or not p.enabled then return jsonb_build_object('state','disabled');end if;
 select * into j from public.monthly_automation_jobs x where x.binding_id=b.id and x.state='prepared' and not exists(select 1 from public.monthly_auto_release_runs v where v.job_id=x.id) order by x.month,x.created_at limit 1;
 if j.id is null then return jsonb_build_object('state','idle');end if;
 -- Wallet first, then binding/settings/policy: manual publication and refunds use the same money lock.
 select * into w from public.client_wallets where organization_id=b.organization_id and currency='CNY' for update;
 perform 1 from public.ads_reporting_bindings where id=b.id for share;
 select * into b from public.ads_reporting_bindings where id=b.id;
 select * into c from public.monthly_automation_settings where binding_id=b.id for share;
 select * into p from public.monthly_auto_release_policies where binding_id=b.id for share;
 select * into j from public.monthly_automation_jobs where id=j.id for update;
 if exists(select 1 from public.monthly_auto_release_runs where job_id=j.id) then return jsonb_build_object('state','idle');end if;
 begin
  reason:='authorization_changed';
  if b.id is null or c.binding_id is null or p.binding_id is null or not b.active or not c.enabled or not p.enabled or c.first_month is distinct from p.first_month or c.revision<>p.settings_revision or j.settings_revision<>c.revision or j.state<>'prepared'
   or j.created_at<p.authorized_at or j.month<p.first_month
   or not exists(select 1 from public.staff_members where user_id=p.authorized_by and active and role='admin')
   or not exists(select 1 from public.staff_members where user_id=j.authorized_by and active and role='admin') then raise exception 'Release blocked';end if;
  reason:='test_scope';
  if p_test_org is not null and (not exists(select 1 from public.organizations where id=p_test_org and name='财务流程验收企业（虚构）') or (b.organization_id<>p_test_org and not public.preview_billing_test_org(b.organization_id))) then raise exception 'Release blocked';end if;
  proof:=proof||jsonb_build_array('authorization');
  select * into d from public.monthly_settlement_drafts where id=j.draft_id for update;
  select * into q from public.agency_quote_snapshots where id=d.quote_id for update;
  select * into s from public.ads_reporting_snapshots where id=d.snapshot_id;
  reason:='scope_or_source';end_date:=(j.month+interval '1 month'-interval '1 day')::date;
  if d.id is null or d.binding_id<>b.id or d.organization_id<>b.organization_id or d.month<>j.month or d.quote_id<>j.quote_id or d.snapshot_id<>j.source_id
   or q.organization_id<>b.organization_id or q.period<>j.month or q.id is null or s.id is null or s.timezone is null or s.account_id<>p_account or s.currency<>'CAD' or s.since<>j.month or s.until<>end_date
   or end_date>=(now() at time zone s.timezone)::date
   or q.private_snapshot#>>'{automation,sourceId}' is distinct from s.id::text or q.private_snapshot#>>'{automation,bindingId}' is distinct from b.id::text
   or q.private_snapshot#>>'{automation,agreement}' is distinct from j.agreement then raise exception 'Release blocked';end if;
  effective:=public.resolve_ads_month(s.id);
  if effective->>'ready' is distinct from 'true' or coalesce(effective->>'coverage_kind','') not in ('complete_rows','aggregate_verified')
   or s.check_status<>'matched' or s.period_spend_micros is null or s.period_spend_micros<>s.daily_spend_micros
   or exists(select 1 from public.ads_reporting_snapshots newer where newer.account_id=p_account and newer.since=j.month and newer.until=end_date and newer.id<>s.id and newer.created_at>=s.created_at) then raise exception 'Release blocked';end if;
  reason:='source_verification_required';
  if j.verified_fingerprint is null or j.verified_fingerprint is distinct from public.monthly_source_fingerprint(s.report) then raise exception 'Release blocked';end if;
  reason:='posted_source_changed';
  if exists(select 1 from public.monthly_statement_differences x join public.monthly_client_statements y on y.id=x.statement_id where y.binding_id=b.id and public.monthly_difference_unresolved(x.id)) then raise exception 'Release blocked';end if;
  reason:='reference_invalid';ref:=q.private_snapshot->'referenceProof';
  if coalesce(ref->>'date','') !~ '^\d{4}-\d{2}-\d{2}$' or nullif(ref->>'fetchedAt','') is null or ref->>'source' is distinct from 'Bank of Canada' or ref->>'series' is distinct from 'FXCNYCAD' or ref->>'policy' is distinct from 'month_end_last_published'
   or ref->>'billingMonth' is distinct from to_char(j.month,'YYYY-MM') or ref->>'rate' is distinct from q.private_snapshot->>'rate'
   or ref->>'date' is distinct from q.private_snapshot->>'referenceDate' or ref->>'sourceUrl' is distinct from ('https://www.bankofcanada.ca/valet/observations/FXCNYCAD/json?start_date='||j.month::text||'&end_date='||end_date::text)
   or ((ref->>'fetchedAt')::timestamptz at time zone 'America/Toronto')::date<=end_date or (ref->>'date')::date<j.month or (ref->>'date')::date>end_date or end_date-(ref->>'date')::date>7
   or coalesce(ref->>'rate','') !~ '^[0-9]{1,4}\.[0-9]{8}$' or (ref->>'rate')::numeric<=0
   or coalesce(ref->>'originalCnyCad','') !~ '^[0-9]{1,4}(\.[0-9]{1,12})?$' or (ref->>'originalCnyCad')::numeric<=0
   or round(1/(ref->>'originalCnyCad')::numeric,8)<>(ref->>'rate')::numeric or (ref->>'fetchedAt')::timestamptz>now()+interval '5 minutes' then raise exception 'Release blocked';end if;
  proof:=proof||jsonb_build_array('source_and_reference');
  reason:='rates_changed';
  lock table public.monthly_pricing_rates in share mode;
  expected:=public.auto_release_effective_rates(b.organization_id,j.month);
  if (expected->>'canada_bps')::integer is distinct from p.canada_bps or (expected->>'china_bps')::integer is distinct from p.china_bps or (expected->>'transfer_bps')::integer is distinct from p.transfer_bps then raise exception 'Release blocked';end if;
  reason:='rules_or_calculation';rate:=(ref->>'rate')::numeric;cad:=round(s.period_spend_micros/10000,0)::bigint;
  if q.private_snapshot->>'calculationVersion' is distinct from 'two-agency-v1' or q.private_snapshot->>'rateMode' is distinct from 'automatic'
   or q.private_snapshot->'canadaRule' is distinct from jsonb_build_object('mode','percentage','basis','platform_ad_spend','basisPoints',p.canada_bps,'fixedMinor','0','minimumMinor','0','waiveWhenZero',true)
   or q.private_snapshot->'chinaRule' is distinct from jsonb_build_object('mode','percentage','basis','upstream_total','basisPoints',p.china_bps,'fixedMinor','0','minimumMinor','0','waiveWhenZero',true)
   or q.private_snapshot->'transferRule' is distinct from jsonb_build_object('mode','markup','basisPoints',p.transfer_bps,'fixedMinor','0','bearer','customer','includedInRate',false) then raise exception 'Release blocked';end if;
  ca:=round(cad::numeric*p.canada_bps/10000,0)::bigint;upcad:=cad+ca;adcny:=round(cad*rate,0)::bigint;upcny:=round(upcad*rate,0)::bigint;
  cn:=round(upcny::numeric*p.china_bps/10000,0)::bigint;cost:=round(upcny::numeric*p.transfer_bps/10000,0)::bigint;total:=upcny+cn+cost;
  expected:=jsonb_build_object('sourceCadMinor',cad::text,'canadaFeeCadMinor',ca::text,'upstreamCadMinor',upcad::text,'adCnyMinor',adcny::text,'canadaFeeCnyMinor',(upcny-adcny)::text,'upstreamCnyMinor',upcny::text,'chinaFeeCnyMinor',cn::text,'totalCnyMinor',(upcny+cn)::text,'costMinor',cost::text,'customerCostMinor',cost::text,'agencyCostMinor','0','finalMinor',total::text);
  for key in select jsonb_object_keys(expected) loop if q.private_snapshot->key is distinct from expected->key then raise exception 'Release blocked';end if;end loop;
  if d.source_cad_minor<>cad or d.total_cny_minor<>total then raise exception 'Release blocked';end if;
  proof:=proof||jsonb_build_array('approved_rules_and_recalculation');
  reason:='conflict_or_dispute';
  if exists(select 1 from public.monthly_settlement_reviews where draft_id=d.id)
   or exists(select 1 from public.agency_quote_lifecycle where quote_id=q.id and archived)
   or exists(select 1 from public.monthly_settlement_drafts where binding_id=b.id and month=d.month and id<>d.id)
   or exists(select 1 from public.service_requests where organization_id=b.organization_id and (category='billing' or statement_id is not null) and status<>'resolved')
   or exists(select 1 from public.monthly_client_statements where binding_id=b.id and month=d.month)
   or exists(select 1 from public.monthly_ad_reports where ad_account_id=b.ad_account_id and month=d.month and published_at is not null) then raise exception 'Release blocked';end if;
  reason:='earlier_month_unsettled';
  if exists(select 1 from (select p.first_month as period union select (x.month+interval '1 month')::date from public.monthly_client_statements x where x.binding_id=b.id and x.month>=p.first_month) candidate where candidate.period<j.month and not exists(select 1 from public.monthly_client_statements x where x.binding_id=b.id and x.month=candidate.period)) then raise exception 'Release blocked';end if;
  proof:=proof||jsonb_build_array('no_conflict_dispute_or_gap');
  reason:='amount_limit';
  if p.max_minor is not null and total>p.max_minor then raise exception 'Release blocked';end if;
  select total_cny_minor into previous from public.monthly_client_statements where binding_id=b.id and month<j.month order by month desc limit 1;
  if p.max_growth_bps is not null and previous is not null and ((previous=0 and total>0) or (previous>0 and abs(total-previous)::numeric*10000>previous::numeric*p.max_growth_bps)) then raise exception 'Release blocked';end if;
  proof:=proof||jsonb_build_array('amount_limits');
  reason:='insufficient_available_balance';
  if w.id is null then raise exception 'Release blocked';end if;
  available:=public.refund_available(w.id);
  if available<total then raise exception 'Release blocked';end if;
  proof:=proof||jsonb_build_array('available_prepaid_balance');
  insert into public.monthly_auto_release_runs(job_id,binding_id,draft_id,policy_revision,state,proof)
  values(j.id,b.id,d.id,p.revision,'passed',jsonb_build_object('version','automatic-release-v1','checks',proof,'source_id',s.id,'source_sha256',s.report->>'rawSha256','quote_id',q.id,'policy',to_jsonb(p),'calculated',expected,'reference',ref)) returning id into r;
  reason:='publication_conflict';
  statement:=public.post_monthly_statement_internal(d.id,
   (case when p_test_org is not null then '[ACCEPTANCE-TEST-NOT-PAYABLE] ' else '' end)||to_char(j.month,'YYYY-MM')||' 广告投放及执行服务、综合服务费。',q.private_snapshot,r);
  set constraints public.complete_monthly_statement_posting immediate;
  return jsonb_build_object('state','published','jobId',j.id,'draftId',d.id,'statementId',statement);
 exception when others then
  -- This subtransaction rolls back any partial statement, debit and passed proof before recording the exception.
  insert into public.monthly_auto_release_runs(job_id,binding_id,draft_id,policy_revision,state,reason,proof)
  values(j.id,b.id,j.draft_id,p.revision,'blocked',reason,jsonb_build_object('version','automatic-release-v1','completed_checks',proof,'no_publication',true,'no_debit',true)) on conflict(job_id) do nothing;
  insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(null,'monthly_auto_release_run',j.id,'INSERT',jsonb_build_object('execution','automatic_rules','outcome','manual_required','reason',reason));
  return jsonb_build_object('state','manual_required','jobId',j.id,'draftId',j.draft_id,'reason',reason);
 end;
end $$;
notify pgrst,'reload schema';
commit;
