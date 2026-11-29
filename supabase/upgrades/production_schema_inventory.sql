-- Production release preparation: catalog inventory only, no business rows or secrets.
-- Verify the intended Production project in the dashboard before execution.
-- This inventory does not certify a migration version or authorize an upgrade.
begin read only;
set local statement_timeout = '30s';
select jsonb_build_object(
  'purpose', 'production_schema_inventory',
  'captured_at', current_timestamp,
  'server_version', current_setting('server_version'),
  'tables', coalesce((
    select jsonb_agg(jsonb_build_object(
      'name', c.relname, 'rls', c.relrowsecurity, 'force_rls', c.relforcerowsecurity
    ) order by c.relname)
    from pg_class c join pg_namespace n on n.oid=c.relnamespace
    where n.nspname='public' and c.relkind in ('r','p')
  ), '[]'::jsonb),
  'columns', coalesce((
    select jsonb_agg(jsonb_build_object(
      'table', c.relname, 'column', a.attname,
      'type', format_type(a.atttypid,a.atttypmod), 'not_null', a.attnotnull,
      'default_hash', md5(coalesce(pg_get_expr(d.adbin,d.adrelid),''))
    ) order by c.relname,a.attnum)
    from pg_attribute a join pg_class c on c.oid=a.attrelid
    join pg_namespace n on n.oid=c.relnamespace
    left join pg_attrdef d on d.adrelid=a.attrelid and d.adnum=a.attnum
    where n.nspname='public' and c.relkind in ('r','p') and a.attnum>0 and not a.attisdropped
  ), '[]'::jsonb),
  'functions', coalesce((
    select jsonb_agg(jsonb_build_object(
      'signature', p.oid::regprocedure::text,
      'definition_hash', md5(pg_get_functiondef(p.oid)),
      'security_definer', p.prosecdef,
      'acl', p.proacl::text
    ) order by p.oid::regprocedure::text)
    from pg_proc p join pg_namespace n on n.oid=p.pronamespace
    where n.nspname='public' and p.prokind in ('f','p')
  ), '[]'::jsonb),
  'policies', coalesce((
    select jsonb_agg(jsonb_build_object(
      'table', tablename, 'name', policyname, 'roles', roles,
      'command', cmd, 'permissive', permissive,
      'expression_hash', md5(coalesce(qual,'') || chr(10) || coalesce(with_check,''))
    ) order by tablename,policyname)
    from pg_policies where schemaname='public'
  ), '[]'::jsonb)
) as production_schema_inventory;
rollback;
