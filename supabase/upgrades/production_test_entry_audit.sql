-- Read-only inspection. No permissions or business data are changed.
-- For the first Production release, these Preview-only entrypoints should
-- be absent or inaccessible to API roles. Findings require review, not blind revocation.
begin read only;
set local statement_timeout='30s';
with expected(signature) as (values
 ('public.preview_billing_test_org(uuid)'),
 ('public.list_preview_billing_test_companies(uuid)'),
 ('public.open_preview_test_wallet(uuid)')
), inspected as (
 select signature,to_regprocedure(signature) as oid from expected
), access as (
 select i.signature,i.oid is not null as installed,
   r.rolname as api_role,
   case when i.oid is null then false
        else has_function_privilege(r.oid,i.oid,'EXECUTE') end as can_execute
 from inspected i cross join pg_roles r
 where r.rolname in ('anon','authenticated','service_role')
)
select signature,installed,
 jsonb_object_agg(api_role,can_execute order by api_role) as effective_api_execute,
 not bool_or(can_execute) as isolated_from_api_roles
from access group by signature,installed order by signature;
rollback;
