-- Approved manual earned commissions remain manual and do not block independent automatic items.
-- Pending review and all unallocated approved deductions still block automatic settlement.
begin;
do $$declare definition text;old text;begin
 select pg_get_functiondef('public.run_partner_automation(uuid)'::regprocedure) into definition;
 old:='status=''pending'' or (status=''approved'' and approval_mode<>''automatic_rules'')';
 if position(old in definition)=0 then raise exception 'Unexpected partner automation guard version';end if;
 definition:=replace(definition,old,'status=''pending'' or (status=''approved'' and kind=''adjustment'')');
 execute definition;
end $$;
notify pgrst,'reload schema';
commit;
