-- Internal, receipt-scoped attribution. No changes to approvals or posted money.
begin;
create function public.get_bank_receipt_operator_trace(p_receipts uuid[]) returns jsonb
language plpgsql stable security definer set search_path='' as $$
begin
 if not public.account_credential_session_valid() or coalesce(auth.jwt()->>'aal','')<>'aal2' or not exists(select 1 from public.staff_members where user_id=auth.uid() and active and role in ('admin','operator')) then raise exception 'Internal staff required' using errcode='42501';end if;
 if p_receipts is null or cardinality(p_receipts)>100 then raise exception 'Invalid receipt scope' using errcode='22023';end if;
 return coalesce((select jsonb_agg(jsonb_build_object(
  'receiptId',r.id,
  'prepared',jsonb_build_object('userId',r.prepared_by,'label',coalesce(nullif(pp.label,pu.email),case when ps.role='admin' then '管理员 / Administrator' else '内部员工 / Staff' end),'email',pu.email,'at',r.prepared_at),
  'reviewed',case when r.reviewed_by is null then null else jsonb_build_object('userId',r.reviewed_by,'label',coalesce(nullif(rp.label,ru.email),case when rs.role='admin' then '管理员 / Administrator' else '内部员工 / Staff' end),'email',ru.email,'at',r.reviewed_at) end
 ) order by r.id)
 from public.bank_receipts r
 left join public.internal_account_profiles pp on pp.user_id=r.prepared_by
 left join public.staff_members ps on ps.user_id=r.prepared_by
 left join auth.users pu on pu.id=r.prepared_by
 left join public.internal_account_profiles rp on rp.user_id=r.reviewed_by
 left join public.staff_members rs on rs.user_id=r.reviewed_by
 left join auth.users ru on ru.id=r.reviewed_by
 where r.id=any(p_receipts) and public.has_ops_capability('finance.read',r.organization_id)), '[]'::jsonb);
end $$;
revoke all on function public.get_bank_receipt_operator_trace(uuid[]) from public,anon,authenticated,service_role;
grant execute on function public.get_bank_receipt_operator_trace(uuid[]) to authenticated;
commit;
