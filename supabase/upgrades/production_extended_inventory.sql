-- READ ONLY. Catalogs and bucket configuration only; no business rows or file contents.
begin read only;
set local statement_timeout='30s';
select jsonb_build_object(
 'constraints',coalesce((select jsonb_agg(jsonb_build_object('table',c.conrelid::regclass::text,'name',c.conname,'definition',pg_get_constraintdef(c.oid),'validated',c.convalidated) order by c.conrelid::regclass::text collate "C",c.conname collate "C") from pg_constraint c join pg_namespace n on n.oid=c.connamespace where n.nspname='public' and c.contype<>'n'),'[]'::jsonb),
 'triggers',coalesce((select jsonb_agg(jsonb_build_object('table',c.oid::regclass::text,'name',t.tgname,'enabled',t.tgenabled,'definition',pg_get_triggerdef(t.oid)) order by c.relname,t.tgname) from pg_trigger t join pg_class c on c.oid=t.tgrelid join pg_namespace n on n.oid=c.relnamespace where n.nspname='public' and not t.tgisinternal),'[]'::jsonb),
 'indexes',coalesce((select jsonb_agg(jsonb_build_object('table',tablename,'name',indexname,'definition',indexdef) order by tablename,indexname) from pg_indexes where schemaname='public'),'[]'::jsonb),
 'relation_acl',coalesce((select jsonb_agg(jsonb_build_object('name',c.relname,'kind',c.relkind,'acl',c.relacl::text) order by c.relname) from pg_class c join pg_namespace n on n.oid=c.relnamespace where n.nspname='public' and c.relkind in ('r','p','v','m','S')),'[]'::jsonb),
 'default_acl',coalesce((select jsonb_agg(jsonb_build_object('owner',pg_get_userbyid(d.defaclrole),'schema',n.nspname,'type',d.defaclobjtype,'acl',d.defaclacl::text) order by d.defaclrole,d.defaclnamespace,d.defaclobjtype) from pg_default_acl d left join pg_namespace n on n.oid=d.defaclnamespace),'[]'::jsonb),
 'role_memberships',coalesce((select jsonb_agg(jsonb_build_object('role',pg_get_userbyid(m.roleid),'member',pg_get_userbyid(m.member),'admin',m.admin_option) order by m.roleid,m.member) from pg_auth_members m),'[]'::jsonb),
 'buckets',coalesce((select jsonb_agg(jsonb_build_object('id',id,'public',public,'file_size_limit',file_size_limit,'allowed_mime_types',allowed_mime_types) order by id) from storage.buckets),'[]'::jsonb),
 'storage_policies',coalesce((select jsonb_agg(jsonb_build_object('table',tablename,'name',policyname,'roles',roles,'command',cmd,'qual',qual,'with_check',with_check) order by tablename,policyname) from pg_policies where schemaname='storage'),'[]'::jsonb)
) as production_extended_inventory;
rollback;
