-- CANDIDATE FOR LOCAL REHEARSAL ONLY. Not an approved Production upgrade.
-- Requires reviewed complete schema and separate real baseline/backup verification.
begin;
set local lock_timeout='5s';
set local statement_timeout='30s';
do $guard$ begin
 if not exists(select 1 from pg_proc where oid=to_regprocedure('public.publish_monthly_adjustment(uuid,uuid)') and md5(prosrc)='fd10c88e7065c55d6a4d6bded3018c4e') then
 raise exception 'Adjustment baseline differs; stop and review';end if;
 end $guard$;
create or replace function public.publish_monthly_adjustment(p_draft uuid,p_test_org uuid) returns uuid language plpgsql security definer set search_path='' as $$
declare a public.monthly_adjustment_drafts%rowtype;s public.monthly_client_statements%rowtype;x public.monthly_statement_differences%rowtype;prior bigint;
begin
 if p_test_org is not null then raise exception 'Test scope disabled in production' using errcode='42501';end if;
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

revoke execute on function public.preview_billing_test_org(uuid),
 public.list_preview_billing_test_companies(uuid),public.open_preview_test_wallet(uuid),
 public.release_automatic_month(text,uuid),public.run_partner_automation(uuid),
 public.claim_monthly_automation(text),public.claim_statement_recheck(text),
 public.complete_monthly_automation(uuid,uuid,jsonb,jsonb),public.fail_monthly_automation(uuid,uuid,text),
 public.observe_monthly_source(uuid,uuid,jsonb),public.record_statement_recheck(uuid,uuid,jsonb)
 from public,anon,authenticated,service_role;
commit;
