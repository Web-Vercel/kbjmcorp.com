-- Additional per-assignment commission basis; do not reinterpret old service/total records.
begin;
alter table public.partner_assignments drop constraint partner_assignments_basis_check;
alter table public.partner_assignments add constraint partner_assignments_basis_check check(basis in ('service','total','china_service'));
create function public.partner_commission_base(p_statement uuid,p_basis text) returns bigint language plpgsql stable security definer set search_path='' as $$
declare s public.monthly_client_statements%rowtype;q public.agency_quote_snapshots%rowtype;china bigint;cross_border bigint;
begin
 select * into s from public.monthly_client_statements where id=p_statement;
 if not found then raise exception 'Published statement required' using errcode='22023';end if;
 if p_basis='service' then return s.service_cny_minor;elsif p_basis='total' then return s.total_cny_minor;elsif p_basis is distinct from 'china_service' then raise exception 'Unknown commission basis' using errcode='22023';end if;
 -- Use the immutable quote pinned to this published bill, never today's customer rates.
 select qx.* into q from public.monthly_settlement_drafts d join public.agency_quote_snapshots qx on qx.id=d.quote_id where d.id=s.draft_id and d.organization_id=s.organization_id and d.month=s.month and qx.organization_id=s.organization_id and qx.period=s.month;
 if q.id is null or coalesce(q.private_snapshot->>'chinaFeeCnyMinor','') !~ '^[0-9]{1,10}$' or coalesce(q.private_snapshot->>'customerCostMinor','') !~ '^[0-9]{1,10}$' or coalesce(q.private_snapshot->>'upstreamCnyMinor','') !~ '^[0-9]{1,10}$' or coalesce(q.private_snapshot->>'finalMinor','') !~ '^[0-9]{1,10}$' then raise exception 'Verified China service fee breakdown required; manual check needed' using errcode='22023';end if;
 china:=(q.private_snapshot->>'chinaFeeCnyMinor')::bigint;cross_border:=(q.private_snapshot->>'customerCostMinor')::bigint;
 if china+cross_border<>s.service_cny_minor or (q.private_snapshot->>'upstreamCnyMinor')::bigint<>s.upstream_cny_minor or (q.private_snapshot->>'finalMinor')::bigint<>s.total_cny_minor then raise exception 'Commission breakdown differs from published bill' using errcode='22023';end if;
 return china;
end $$;
revoke all on function public.partner_commission_base(uuid,text) from public,anon,authenticated,service_role;
-- One shared calculation for human preparation and system approval, preserving all other guards.
do $$declare definition text;old text;begin
 old:='base:=case when assignment.basis=''service'' then st.service_cny_minor else st.total_cny_minor end;';
 select pg_get_functiondef('public.partner_finance_action_manual_core(text,uuid,jsonb)'::regprocedure) into definition;
 if position(old in definition)=0 then raise exception 'Unexpected manual commission function version';end if;
 definition:=replace(definition,old,'base:=public.partner_commission_base(st.id,assignment.basis);');execute definition;
 select pg_get_functiondef('public.run_partner_automation(uuid)'::regprocedure) into definition;
 old:='case when q.basis=''service'' then st.service_cny_minor else st.total_cny_minor end';
 if position(old in definition)=0 then raise exception 'Unexpected automatic commission candidate function version';end if;
 definition:=replace(definition,old,'public.partner_commission_base(st.id,q.basis)');
 old:='base:=case when x.basis=''service'' then s.service_cny_minor else s.total_cny_minor end;';
 if position(old in definition)=0 then raise exception 'Unexpected automatic commission calculation version';end if;
 definition:=replace(definition,old,'reason:=''commission_basis_unavailable'';base:=public.partner_commission_base(s.id,x.basis);');
 definition:=replace(definition,'for s in select st.*','reason:=''commission_basis_unavailable'';for s in select st.*');execute definition;
end $$;
notify pgrst,'reload schema';
commit;
