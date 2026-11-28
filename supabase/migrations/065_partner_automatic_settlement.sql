-- Preview worker only. Authorizes calculation/approval, never transfers or verifies payment.
begin;
alter table public.partner_commissions add column approval_mode text not null default 'manual' check(approval_mode in ('manual','automatic_rules'));
alter table public.partner_commissions add column automation_proof jsonb;
alter table public.partner_commissions alter column prepared_by drop not null;
alter table public.partner_commissions add constraint commission_actor_mode check((approval_mode='manual' and prepared_by is not null) or (approval_mode='automatic_rules' and prepared_by is null and reviewed_by is null and automation_proof is not null));
alter table public.partner_settlements add column approval_mode text not null default 'manual' check(approval_mode in ('manual','automatic_rules'));
alter table public.partner_settlements add column automation_proof jsonb;
alter table public.partner_settlements alter column prepared_by drop not null;
alter table public.partner_settlements add constraint settlement_actor_mode check((approval_mode='manual' and prepared_by is not null) or (approval_mode='automatic_rules' and prepared_by is null and reviewed_by is null and approved_by is null and automation_proof is not null));
create table public.partner_automation_policies(
 agent_id uuid primary key references public.partner_agents(id),enabled boolean not null,revision integer not null,
 first_month date not null check(extract(day from first_month)=1),commission_limit bigint check(commission_limit>0 and commission_limit<=9999999999),settlement_limit bigint check(settlement_limit>0 and settlement_limit<=9999999999),
 agreement text not null check(char_length(btrim(agreement)) between 3 and 1000),authorization_snapshot jsonb not null,authorized_by uuid not null references auth.users(id),authorized_at timestamptz not null default clock_timestamp()
);
create table public.partner_automation_status(
 agent_id uuid primary key references public.partner_agents(id),state text not null check(state in ('idle','approved','manual_required','disabled')),reason text,
 checked_at timestamptz not null default clock_timestamp(),commission_count integer not null default 0,settlement_id uuid references public.partner_settlements(id)
);
create table public.partner_automation_authorizations(
 id uuid primary key default gen_random_uuid(),agent_id uuid not null references public.partner_agents(id),revision integer not null,snapshot jsonb not null,actor_id uuid not null references auth.users(id),created_at timestamptz not null default clock_timestamp(),unique(agent_id,revision)
);
create trigger immutable_partner_auto_authorization before update or delete on public.partner_automation_authorizations for each row execute function public.lock_posted_money();
alter table public.partner_automation_policies enable row level security;
alter table public.partner_automation_status enable row level security;
alter table public.partner_automation_authorizations enable row level security;
revoke all on public.partner_automation_policies,public.partner_automation_status,public.partner_automation_authorizations from public,anon,authenticated;
create function public.partner_automation_snapshot(p_agent uuid) returns jsonb language sql stable security definer set search_path='' as $$
 select jsonb_build_object('agent',to_jsonb(a),'assignments',coalesce((select jsonb_agg(to_jsonb(x) order by x.id) from public.partner_assignments x where x.agent_id=a.id),'[]'::jsonb)) from public.partner_agents a where a.id=p_agent
$$;
revoke all on function public.partner_automation_snapshot(uuid) from public,anon,authenticated,service_role;
create function public.configure_partner_automation(p_agent uuid,p_enabled boolean,p_first_month date,p_commission_limit bigint,p_settlement_limit bigint,p_revision integer,p_agreement text) returns integer language plpgsql security definer set search_path='' as $$
declare a public.partner_agents%rowtype;r integer;snapshot jsonb;
begin
 if not public.has_staff_access(array['admin']::text[]) then raise exception 'Administrator MFA required' using errcode='42501';end if;
 perform pg_advisory_xact_lock(hashtextextended('partner-automation',0));
 select * into a from public.partner_agents where id=p_agent for update;
 if not found or p_enabled is null or p_first_month is null or extract(day from p_first_month)<>1 or p_agreement is null or char_length(btrim(p_agreement)) not between 3 and 1000 then raise exception 'Invalid authorization' using errcode='22023';end if;
 if p_enabled and (not a.active or not exists(select 1 from public.partner_assignments where agent_id=a.id) or not exists(select 1 from auth.users u where u.id=a.user_id and lower(to_jsonb(u)->>'email')=a.expected_email and nullif(to_jsonb(u)->>'email_confirmed_at','') is not null and u.deleted_at is null and (u.banned_until is null or u.banned_until<=now()))) then raise exception 'Active verified agent and assignments required' using errcode='22023';end if;
 select revision into r from public.partner_automation_policies where agent_id=p_agent;
 if coalesce(r,0) is distinct from p_revision then raise exception 'Authorization changed' using errcode='40001';end if;
 r:=coalesce(r,0)+1;snapshot:=public.partner_automation_snapshot(p_agent);
 insert into public.partner_automation_policies(agent_id,enabled,revision,first_month,commission_limit,settlement_limit,agreement,authorization_snapshot,authorized_by) values(p_agent,p_enabled,r,p_first_month,p_commission_limit,p_settlement_limit,btrim(p_agreement),snapshot,auth.uid())
 on conflict(agent_id) do update set enabled=excluded.enabled,revision=excluded.revision,first_month=excluded.first_month,commission_limit=excluded.commission_limit,settlement_limit=excluded.settlement_limit,agreement=excluded.agreement,authorization_snapshot=excluded.authorization_snapshot,authorized_by=excluded.authorized_by,authorized_at=clock_timestamp();
 insert into public.partner_automation_authorizations(agent_id,revision,snapshot,actor_id) select agent_id,r,to_jsonb(p),auth.uid() from public.partner_automation_policies p where agent_id=p_agent;
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'partner_automation_policy',p_agent,'UPDATE',jsonb_build_object('revision',r,'enabled',p_enabled,'payment_automation',false));return r;
end $$;
revoke all on function public.configure_partner_automation(uuid,boolean,date,bigint,bigint,integer,text) from public,anon,service_role;
grant execute on function public.configure_partner_automation(uuid,boolean,date,bigint,bigint,integer,text) to authenticated;
-- Serialize existing manual partner actions with automation; all previous checks stay in the core.
alter function public.partner_finance_action(text,uuid,jsonb) rename to partner_finance_action_manual_core;
revoke all on function public.partner_finance_action_manual_core(text,uuid,jsonb) from public,anon,authenticated,service_role;
create function public.partner_finance_action(p_action text,p_request uuid,p_data jsonb) returns jsonb language plpgsql security definer set search_path='' as $$
begin
 perform pg_advisory_xact_lock(hashtextextended('partner-automation',0));
 if p_action='payment_record' and p_data->>'kind'='commission' and exists(select 1 from public.partner_settlements where id=(p_data->>'id')::uuid and approval_mode='automatic_rules') then
  if not public.has_ops_capability('finance.prepare') then raise exception 'Forbidden' using errcode='42501';end if;
  perform 1 from public.client_wallets w where w.organization_id in(select c.organization_id from public.partner_commissions c where c.settlement_id=(p_data->>'id')::uuid) order by w.id for update;
  if exists(select 1 from public.partner_settlements b join public.partner_automation_policies p on p.agent_id=b.agent_id join public.partner_agents a on a.id=b.agent_id where b.id=(p_data->>'id')::uuid and (not a.active or public.partner_automation_snapshot(a.id) is distinct from p.authorization_snapshot))
   or exists(select 1 from public.partner_commissions c where c.settlement_id=(p_data->>'id')::uuid and (exists(select 1 from public.monthly_statement_differences where statement_id=c.statement_id) or exists(select 1 from public.monthly_adjustment_drafts where statement_id=c.statement_id) or exists(select 1 from public.monthly_statement_rechecks where statement_id=c.statement_id and error_code is not null) or exists(select 1 from public.service_requests where organization_id=c.organization_id and (category='billing' or statement_id is not null) and status<>'resolved'))) then raise exception 'Automatic settlement needs manual exception review' using errcode='22023';end if;
 end if;
 return public.partner_finance_action_manual_core(p_action,p_request,p_data);
end $$;
revoke all on function public.partner_finance_action(text,uuid,jsonb) from public,anon,service_role;
grant execute on function public.partner_finance_action(text,uuid,jsonb) to authenticated;
create function public.run_partner_automation(p_test_org uuid) returns jsonb language plpgsql security definer set search_path='' as $$
declare p public.partner_automation_policies%rowtype;a public.partner_agents%rowtype;s public.monthly_client_statements%rowtype;x public.partner_assignments%rowtype;c public.partner_commissions%rowtype;
 aid uuid;org uuid;sid uuid;ids uuid[];amount bigint;base bigint;total bigint;n integer:=0;reason text;outcome text:='idle';v_period date:=(date_trunc('month',now() at time zone 'Asia/Shanghai')-interval '1 month')::date;proof jsonb;
begin
 perform pg_advisory_xact_lock(hashtextextended('partner-automation',0));
 if p_test_org is null or not exists(select 1 from public.organizations where id=p_test_org and name='财务流程验收企业（虚构）') then raise exception 'Preview test scope required' using errcode='42501';end if;
 -- Fair bounded work: one enabled agent per tick, oldest checked first.
 select q.* into p from public.partner_automation_policies q left join public.partner_automation_status z on z.agent_id=q.agent_id where q.enabled order by z.checked_at nulls first,q.agent_id limit 1 for update of q;
 if p.agent_id is null then return jsonb_build_object('state','disabled');end if;aid:=p.agent_id;
 begin
  reason:='authorization_changed';
  select * into a from public.partner_agents where id=aid for update;
  perform 1 from public.staff_members where user_id=p.authorized_by for share;
  perform 1 from auth.users where id in(p.authorized_by,a.user_id) order by id for share;
  if not a.active or public.partner_automation_snapshot(aid) is distinct from p.authorization_snapshot or not exists(select 1 from public.staff_members where user_id=p.authorized_by and active and role='admin') or not exists(select 1 from auth.users u where u.id=p.authorized_by and u.deleted_at is null and (u.banned_until is null or u.banned_until<=now())) or not exists(select 1 from auth.users u where u.id=a.user_id and lower(to_jsonb(u)->>'email')=a.expected_email and nullif(to_jsonb(u)->>'email_confirmed_at','') is not null and u.deleted_at is null and (u.banned_until is null or u.banned_until<=now())) then raise exception 'Blocked';end if;
  -- Follow the same wallet locks as refunds, billing publication and source dispute changes.
  perform 1 from public.client_wallets w where w.organization_id in(select organization_id from public.partner_assignments where agent_id=aid) order by w.id for update;
  reason:='test_scope';
  if exists(select 1 from public.partner_assignments q where q.agent_id=aid and q.organization_id<>p_test_org and not public.preview_billing_test_org(q.organization_id)) then raise exception 'Blocked';end if;
  proof:=jsonb_build_object('execution','automatic_rules','policy_revision',p.revision,'authorization_at',p.authorized_at,'test_only',true,'no_payment',true);
  for s in select st.* from public.monthly_client_statements st join public.partner_assignments q on q.organization_id=st.organization_id and st.month>=q.valid_from and (q.valid_until is null or st.month<q.valid_until) where q.agent_id=aid and st.month>=p.first_month and st.month<=v_period and st.published_at>=p.authorized_at and floor(((case when q.basis='service' then st.service_cny_minor else st.total_cny_minor end)::numeric*q.rate_bps+5000)/10000)>0 and not exists(select 1 from public.partner_commissions k where k.statement_id=st.id) order by st.published_at,st.id limit 25 loop
   reason:='statement_test_label';if s.summary_zh not like '[ACCEPTANCE-TEST-NOT-PAYABLE]%' then raise exception 'Blocked';end if;
   reason:='refund_or_billing_dispute';
   if public.partner_org_refund_hold(s.organization_id) or exists(select 1 from public.service_requests where organization_id=s.organization_id and (category='billing' or statement_id is not null) and status<>'resolved') then raise exception 'Blocked';end if;
   reason:='source_difference_or_adjustment';
   if exists(select 1 from public.monthly_statement_differences where statement_id=s.id) or exists(select 1 from public.monthly_adjustment_drafts where statement_id=s.id) or exists(select 1 from public.monthly_statement_rechecks where statement_id=s.id and error_code is not null) then raise exception 'Blocked';end if;
   reason:='receipt_support';
   if not exists(select 1 from public.bank_receipts where wallet_id=s.wallet_id and status='credited') or coalesce((select sum(amount_minor) from public.bank_receipts where wallet_id=s.wallet_id and status='credited'),0)-coalesce((select sum(gross_minor) from public.balance_refunds where wallet_id=s.wallet_id and status='paid'),0)<(select coalesce(sum(total_cny_minor),0) from public.monthly_client_statements where wallet_id=s.wallet_id and published_at<=s.published_at) then raise exception 'Blocked';end if;
   select * into strict x from public.partner_assignments where agent_id=aid and organization_id=s.organization_id and s.month>=valid_from and (valid_until is null or s.month<valid_until);
   base:=case when x.basis='service' then s.service_cny_minor else s.total_cny_minor end;amount:=floor((base::numeric*x.rate_bps+5000)/10000)::bigint;
   if amount=0 then continue;end if;
   reason:='commission_limit';if amount<0 or amount>9999999999 or (p.commission_limit is not null and amount>p.commission_limit) then raise exception 'Blocked';end if;
   insert into public.partner_commissions(agent_id,assignment_id,organization_id,statement_id,period,kind,base_minor,rate_bps,amount_minor,basis,available_on,evidence,status,prepared_by,approval_mode,automation_proof,review_note) values(aid,x.id,s.organization_id,s.id,s.month,'earned',base,x.rate_bps,amount,x.basis,greatest((s.published_at at time zone 'Asia/Shanghai')::date,s.month)+x.wait_days,'[ACCEPTANCE-TEST-NOT-PAYABLE] 系统规则核算；不代表已付款','approved',null,'automatic_rules',proof||jsonb_build_object('assignment',to_jsonb(x),'statement_id',s.id,'base_minor',base::text,'amount_minor',amount::text),'系统规则批准；无人工复核身份');n:=n+1;
  end loop;
  reason:='manual_commission_or_adjustment';
  if exists(select 1 from public.partner_commissions where agent_id=aid and settlement_id is null and (status='pending' or (status='approved' and approval_mode<>'automatic_rules'))) then raise exception 'Blocked';end if;
  -- One automatic settlement for each closed Beijing calendar month; late arrivals carry forward.
  if not exists(select 1 from public.partner_settlements where agent_id=aid and period=v_period and status<>'rejected') then
   select array_agg(k.id order by k.id),coalesce(sum(k.amount_minor),0) into ids,total from public.partner_commissions k where k.agent_id=aid and k.status='approved' and k.settlement_id is null and k.approval_mode='automatic_rules' and k.period<=v_period and k.available_on<=(now() at time zone 'Asia/Shanghai')::date;
   if total>0 then
    for c in select * from public.partner_commissions where id=any(ids) for update loop
     reason:='refund_or_billing_dispute';if public.partner_org_refund_hold(c.organization_id) or exists(select 1 from public.service_requests where organization_id=c.organization_id and (category='billing' or statement_id is not null) and status<>'resolved') then raise exception 'Blocked';end if;
     reason:='source_difference_or_adjustment';if exists(select 1 from public.monthly_statement_differences where statement_id=c.statement_id) or exists(select 1 from public.monthly_adjustment_drafts where statement_id=c.statement_id) or exists(select 1 from public.monthly_statement_rechecks where statement_id=c.statement_id and error_code is not null) then raise exception 'Blocked';end if;
    end loop;
    reason:='settlement_limit';if total>9999999999 or (p.settlement_limit is not null and total>p.settlement_limit) then raise exception 'Blocked';end if;
    insert into public.partner_settlements(agent_id,period,total_minor,status,prepared_by,approval_mode,automation_proof,review_note) values(aid,v_period,total,'approved',null,'automatic_rules',proof||jsonb_build_object('commission_ids',to_jsonb(ids),'total_minor',total::text),'系统规则批准；待线下付款，不代表已付款') returning id into sid;
    insert into public.partner_settlement_items select sid,id,amount_minor from public.partner_commissions where id=any(ids);
    update public.partner_commissions set settlement_id=sid where id=any(ids);
   end if;
  end if;
  outcome:=case when n>0 or sid is not null then 'approved' else 'idle' end;reason:=null;
 exception when others then outcome:='manual_required';n:=0;sid:=null;end;
 insert into public.partner_automation_status(agent_id,state,reason,commission_count,settlement_id) values(aid,outcome,reason,n,sid) on conflict(agent_id) do update set state=excluded.state,reason=excluded.reason,checked_at=clock_timestamp(),commission_count=excluded.commission_count,settlement_id=excluded.settlement_id;
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(null,'partner_automation',aid,'INSERT',jsonb_build_object('execution','automatic_rules','state',outcome,'reason',reason,'commission_count',n,'settlement_id',sid,'policy_revision',p.revision,'no_payment',true));
 return jsonb_build_object('state',outcome,'agentId',aid,'reason',reason,'commissionCount',n,'settlementId',sid);
end $$;
revoke all on function public.run_partner_automation(uuid) from public,anon,authenticated;
grant execute on function public.run_partner_automation(uuid) to service_role;
create function public.read_partner_automation() returns jsonb language plpgsql stable security definer set search_path='' as $$
declare aid uuid;
begin
 if not public.has_ops_capability('finance.read') then aid:=(public.require_partner_agent(false)).id;end if;
 return coalesce((select jsonb_agg(jsonb_build_object('agentId',a.id,'label',a.label,'policy',case when public.has_staff_access(array['admin']::text[]) then to_jsonb(p)-'authorization_snapshot' else jsonb_build_object('enabled',coalesce(p.enabled,false)) end,'status',to_jsonb(s))) from public.partner_agents a left join public.partner_automation_policies p on p.agent_id=a.id left join public.partner_automation_status s on s.agent_id=a.id where aid is null or a.id=aid),'[]'::jsonb);
end $$;
revoke all on function public.read_partner_automation() from public,anon,service_role;
grant execute on function public.read_partner_automation() to authenticated;
-- Surface exceptions in the existing staff home task list; no email or payment notification.
alter function public.get_home_attention() rename to get_home_attention_before_partner_automation;
revoke all on function public.get_home_attention_before_partner_automation() from public,anon,authenticated,service_role;
create function public.get_home_attention() returns jsonb language plpgsql stable security definer set search_path='' as $$
declare result jsonb;n integer;oldest timestamptz;items jsonb;
begin
 result:=public.get_home_attention_before_partner_automation();
 if result->>'role'='staff' and public.has_ops_capability('finance.read') then
  select count(*),min(s.checked_at) into n,oldest from public.partner_automation_status s join public.partner_automation_policies p using(agent_id) where p.enabled and s.state='manual_required';
  if n>0 then
   items:=jsonb_build_array(jsonb_build_object('key','partner_auto_exception','bucket','attention','count',n,'oldest',oldest,'org',null,'company',null))||coalesce(result->'items','[]'::jsonb);
   select jsonb_agg(value order by ordinality) into items from (select value,ordinality from jsonb_array_elements(items) with ordinality limit 200)x;
   result:=jsonb_set(jsonb_set(result,'{items}',items),'{totalGroups}',to_jsonb((result->>'totalGroups')::integer+1));
  end if;
 end if;return result;
end $$;
revoke all on function public.get_home_attention() from public,anon,service_role;
grant execute on function public.get_home_attention() to authenticated;
-- System-generated records have no human preparer; retain the boolean UI contract.
do $$declare definition text;begin
 select pg_get_functiondef('public.read_partner_workspace(text)'::regprocedure) into definition;
 definition:=replace(definition,'x.prepared_by=auth.uid() prepared_by_me','coalesce(x.prepared_by=auth.uid(),false) prepared_by_me');
 execute definition;
end $$;
notify pgrst,'reload schema';
commit;
