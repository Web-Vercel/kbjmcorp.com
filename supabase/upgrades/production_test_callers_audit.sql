-- Read-only: list financial callers of the Preview helper and effective API grants.
-- This reports direct textual references; it is not an exhaustive dynamic call graph.
begin read only;
set local statement_timeout='30s';
with callers as (
 select p.oid,p.oid::regprocedure::text signature,p.prosecdef security_definer,
        pg_get_userbyid(p.proowner) function_owner
 from pg_proc p join pg_namespace n on n.oid=p.pronamespace
 where n.nspname='public' and p.prokind='f'
 and (p.proname in ('release_automatic_month','run_partner_automation','publish_monthly_adjustment')
      or p.prosrc like '%public.preview_billing_test_org(%')
)
select c.signature,c.security_definer,c.function_owner,
 jsonb_object_agg(r.rolname,has_function_privilege(r.oid,c.oid,'EXECUTE') order by r.rolname) effective_api_execute
from callers c cross join pg_roles r
where r.rolname in ('anon','authenticated','service_role')
group by c.signature,c.security_definer,c.function_owner order by c.signature;
rollback;
