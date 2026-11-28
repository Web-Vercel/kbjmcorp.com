-- Unified account entry UI; existing identities and grants are not migrated.
begin;
create table public.internal_account_profiles(user_id uuid primary key references public.staff_members(user_id),label text not null check(char_length(btrim(label)) between 3 and 80),revision integer not null default 1,changed_by uuid not null references auth.users(id),note text not null check(char_length(btrim(note)) between 3 and 1000),changed_at timestamptz not null default clock_timestamp());
alter table public.internal_account_profiles enable row level security;
revoke all on public.internal_account_profiles from public,anon,authenticated,service_role;
create function public.provision_internal_account(p_user uuid,p_email text,p_label text,p_position text,p_note text,p_admin_confirm boolean) returns integer language plpgsql security definer set search_path='' as $$
declare u jsonb;unit text;position text;
begin
 perform pg_advisory_xact_lock(hashtextextended('internal-account-administration',0));
 if not public.has_staff_access(array['admin']::text[]) or p_user=auth.uid() then raise exception 'Administrator MFA required; no self change' using errcode='42501';end if;
 if p_position is null or p_position not in ('admin','finance_preparer','finance_reviewer','ad_operations') or p_label is null or char_length(btrim(p_label)) not between 3 and 80 or p_note is null or char_length(btrim(p_note)) not between 3 and 1000 then raise exception 'Invalid staff configuration' using errcode='22023';end if;
 if p_position='admin' and p_admin_confirm is distinct from true then raise exception 'Explicit administrator confirmation required' using errcode='42501';end if;
 perform pg_advisory_xact_lock(hashtextextended('live-access:'||p_user::text,0));
 select to_jsonb(x) into u from auth.users x where x.id=p_user for update;
 if u is null or p_email is null or lower(u->>'email') is distinct from lower(btrim(p_email)) or nullif(u->>'email_confirmed_at','') is null or nullif(u->>'deleted_at','') is not null or (nullif(u->>'banned_until','')::timestamptz>now()) then raise exception 'Verified active Auth identity required' using errcode='22023';end if;
 if exists(select 1 from public.staff_members where user_id=p_user) or exists(select 1 from public.memberships where user_id=p_user) or exists(select 1 from public.live_access_accounts where user_id=p_user) or exists(select 1 from public.partner_agents where user_id=p_user) then raise exception 'Identity already configured; use existing account management' using errcode='40001';end if;
 insert into public.staff_members(user_id,role,active) values(p_user,case when p_position='admin' then 'admin' else 'operator' end,false);
 if p_position<>'admin' then
  unit:=case when p_position='ad_operations' then 'kbjm_ca' else 'zhidian_cn' end;
  insert into public.staff_unit_roles(user_id,unit_code,role,active,assigned_by) values(p_user,unit,p_position,true,auth.uid());
 end if;
 insert into public.internal_account_profiles(user_id,label,changed_by,note) values(p_user,btrim(p_label),auth.uid(),btrim(p_note));
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'internal_account',p_user,'INSERT',jsonb_build_object('position',p_position,'active',false,'label',btrim(p_label),'note',btrim(p_note)));
 return 1;
end $$;
create function public.set_internal_account_state(p_user uuid,p_active boolean,p_revision integer,p_note text) returns integer language plpgsql security definer set search_path='' as $$
declare s public.staff_members%rowtype;r integer;label text;
begin
 perform pg_advisory_xact_lock(hashtextextended('internal-account-administration',0));
 if not public.has_staff_access(array['admin']::text[]) or p_user=auth.uid() then raise exception 'Administrator MFA required; no self change' using errcode='42501';end if;
 if p_active is null or p_note is null or char_length(btrim(p_note)) not between 3 and 1000 then raise exception 'State and reason required' using errcode='22023';end if;
 perform pg_advisory_xact_lock(hashtextextended('live-access:'||p_user::text,0));
 select * into s from public.staff_members where user_id=p_user for update;
 if not found then raise exception 'Existing internal account required' using errcode='22023';end if;
 select revision into r from public.internal_account_profiles where user_id=p_user;
 if coalesce(r,0) is distinct from p_revision then raise exception 'Account changed' using errcode='40001';end if;
 if not p_active and s.role='admin' and (select count(*) from public.staff_members where role='admin' and active)<=1 then raise exception 'Cannot disable last administrator' using errcode='42501';end if;
 select coalesce(to_jsonb(u)->>'email',p_user::text) into label from auth.users u where u.id=p_user and u.deleted_at is null and (u.banned_until is null or u.banned_until<=now());
 if label is null then raise exception 'Auth identity unavailable' using errcode='22023';end if;
 update public.staff_members set active=p_active where user_id=p_user;
 insert into public.internal_account_profiles(user_id,label,revision,changed_by,note) values(p_user,left(label,80),coalesce(r,0)+1,auth.uid(),btrim(p_note)) on conflict(user_id) do update set revision=excluded.revision,changed_by=excluded.changed_by,note=excluded.note,changed_at=clock_timestamp();
 -- Reuse the existing credential/session cutoff; do not remove authenticators or history.
 insert into public.account_credential_state(user_id,session_after) values(p_user,clock_timestamp()) on conflict(user_id) do update set session_after=excluded.session_after;
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'internal_account',p_user,'UPDATE',jsonb_build_object('active',p_active,'revision',coalesce(r,0)+1,'note',btrim(p_note)));
 return coalesce(r,0)+1;
end $$;
create function public.list_internal_account_profiles() returns jsonb language plpgsql stable security definer set search_path='' as $$
begin
 if not public.has_staff_access(array['admin']::text[]) then raise exception 'Administrator MFA required' using errcode='42501';end if;
 return coalesce((select jsonb_agg(jsonb_build_object('userId',s.user_id,'revision',coalesce(p.revision,0),'note',p.note)) from public.staff_members s left join public.internal_account_profiles p on p.user_id=s.user_id),'[]'::jsonb);
end $$;
revoke all on function public.provision_internal_account(uuid,text,text,text,text,boolean),public.set_internal_account_state(uuid,boolean,integer,text),public.list_internal_account_profiles() from public,anon,service_role;
grant execute on function public.provision_internal_account(uuid,text,text,text,text,boolean),public.set_internal_account_state(uuid,boolean,integer,text),public.list_internal_account_profiles() to authenticated;
alter function public.list_managed_accounts() rename to list_managed_accounts_before_internal_profiles;
revoke all on function public.list_managed_accounts_before_internal_profiles() from public,anon,authenticated,service_role;
create function public.list_managed_accounts() returns jsonb language plpgsql stable security definer set search_path='' as $$
declare accounts jsonb;
begin
 accounts:=public.list_managed_accounts_before_internal_profiles();
 return coalesce((select jsonb_agg(case when p.user_id is not null then jsonb_set(a.value,'{label}',to_jsonb(p.label)) else a.value end order by a.ordinality) from jsonb_array_elements(accounts) with ordinality a left join public.internal_account_profiles p on p.user_id=(a.value->>'userId')::uuid),'[]'::jsonb);
end $$;
revoke all on function public.list_managed_accounts() from public,anon,service_role;
grant execute on function public.list_managed_accounts() to authenticated;
notify pgrst,'reload schema';
commit;
