-- GENERATED: npm run db:bundle. Do not hand-edit.
-- NEW ISOLATED SUPABASE PROJECT ONLY. No customer data, Auth users or staff grants are seeded.
-- Review the selected project's name/region in the dashboard before running.
-- Run the entire file once in Supabase SQL Editor. Existing app tables cause a stop.
-- This is one atomic transaction; it does not delete or replace existing business records.
-- Do not run this after applying individual migrations or alongside Supabase CLI migrations.
-- Included source SHA256:
-- 001_initial.sql d80d8065e4c484a7300f59d2b317cb2b14de304a32dad720f35db8105a6270ee
-- 002_auth_rate_limits.sql 08246e503304b0df7fe440d729afb3c95d6333c70c569078f52a5ffe22c3e8c9
-- 003_inquiry_contacts.sql 4447f661111de32ec2b2f1a247e8d5182f203de9a7b342ec8dd94159d13c110c
-- 004_global_inquiry_market.sql f768bf6e52d4674ad7b8bc1504964caf415a9937ce75e2e56d571d47d67a5eab
-- 005_staff_crm_projects.sql ee51c24f430ee83d6a672b9c6ad7d19e30458c0086aa2c7343fa89c1f2d0f12a
-- 006_client_access.sql 015707a0aa3d268af7fae3d732d7e6ef3b338487f5e1a7276db00fba66ca4de2
-- 007_project_workflow.sql 8081f064864a2d72ab59fa4ed546d3eae9ebcb69e9e4c321c5ef1f5de005c93c
-- 008_client_billing.sql ce6a0161a65c7ba75a608935b571081a5ab3b1bcd46ff22622a771fea8e7de80
-- 009_cny_settlement.sql c55d427d52ca195fdeeff2cd3ee01a9c3384af3fbe4f92d6050c92be307aeae9
-- 010_crm_clients_contracts.sql 605680bcc2ecac8f31d78328eccfca1394a9dc11f3cd6e4900be31768e300e63
-- 011_three_party_operations.sql 4b91a8f0962c3c2dc466058b8a361d2d57d57a0710d02a4770e534fde1bc4815
-- 012_manual_bank_collections.sql ee9de382b65a3094e2a817ab64452aba2e24a0cc80ef300e7d32a5afca844ad2
-- 013_customer_applications.sql 91151489990f0fdf03212f14bb620769c8290903326df54965046bbaff7c37ad
-- 014_ops_cash_summary.sql 5a2e877b2af44f76cb7cc85f8d9f0a51904c21adb31721ce0a9cc1d2db3552be
-- 015_ops_monthly_cash.sql 125990d097a40e515d9f8110ada35a9f5a7bf87d461f83a6e8e7f5fade88ad2b
-- 016_agency_fee_drafts.sql cb6888cd4aa1bab0981d357bc9fe0ac576261aec406fd5a469e7d07349349b93
-- 017_private_fx.sql 07c181834efff3f7d37db38ae811a946631d53f81cd4bc950d983c96c03759ae
-- 018_agency_quote_snapshots.sql 5d1c74dcfbeb124e5689e40f67a5b8100bb74e3e8635879d50f7c343673f161d
-- 019_quote_revision_archive.sql e6331dca9ea21649152fe3a297f760bec20217db50159aa9724849b5bde3874c
-- 020_ads_readonly_reporting.sql cb697c796ffdd38a3f808524b39f377867953a90168d12502a2e82a8af226f72
-- 021_ads_source_handoff.sql ec3c9ee0a055a21e5a87bb9fd36b712bb5ea4074dda656146a9a5a6f3f57a895
-- 022_ads_calendar_month.sql b99326a0be1e43229a2dad9062ec43338a759d14f9f22fdb0135ab5755be4982
-- 023_ads_operational_periods.sql 947ee35a5b910f6af4cf387562df74699ca9667b49466bb00954ce4eaa828f4d
-- 024_monthly_settlement_review.sql 5b4439a72ad6e93c03e9bce53df6ded041fe5eb99ff8ec7fe6ddfbc4160cc3f3
-- 025_monthly_statement_posting.sql 23ec645c0978af62c94a0e3bde11717a95ff87a3ebbdef04511fd7918460f67e
-- 026_monthly_activity_coverage.sql 5cc380e0dae0f846aac9e55fd9c14e9934fe3313ec8593414ac1b24ab049037a
-- 027_month_close_workbench.sql 6002c4a9355eead799fcd906c1a89e3b80e81a402ae2ee31e7d5174a1352837b
-- 028_upstream_reconciliation.sql fd0aca1c376fd857ccdf580e74492f5b58fdf4dabcd5ff9968bf74455cdb52c9
-- 029_upstream_payment_verification.sql 48d78d968fa777e4bf95b83617a10aa48591fe24562e85f0e4e63e9d9eeb8ada
-- 030_upstream_payment_reversals.sql 729f4d46136522c831d1f6ec4f2ca3ab15752dd908d874fd379884028dfa4aac
-- 031_client_statement_read_receipts.sql a73e38b385d1977f9eddfdaa6356713b7bae0dbe30556ea596201d65be3abdb3
-- 032_client_statement_navigation.sql 501e10325daaa2bd294d7d0e9400e0b8270dddde627135819177dbc815ac3b94
-- 033_client_monthly_funds.sql c391942787a642de1956f1fabcfa850b58220659c12c1a0cb5115340944a1e55
-- 034_ops_monthly_funds.sql 00ed9b48240ed2a5ac5363d63561edb95024188e777f5bfec8f8bef5865e2dbb
-- 035_statement_service_questions.sql 15f544d35b8d54592aca8718a01f82527218b56511dc36712615264da8b28137
-- 036_statement_question_workbench.sql 5725c69ac4eed1925152e5629780d16034d33e8105a92b775a88d16b37174a0d
-- 037_service_reply_receipts.sql 44d73fa2022a88ba3924088fd1bf5755d010f00fc566a98f4c34286ca107a0e2
-- 038_scoped_live_accounts.sql 66bc6764982c9e07c038b2b1176c720b4d72db2c1dd6d117d532b0ef5b78f73e
-- 039_investor_business_readonly.sql c235d2ad15f77674ed21dc21cc33f3bc723be9cc1d6cc737e53efb7fc6ab80f1
-- 040_business_analytics.sql 348c2b1ce562e53961e122eb0ab823df32e6d5051f6b4f8601f9356fcb7f3713
-- 041_agents_refunds.sql a41e17c7f46d7c3a0de84e5b48cd0d0f94eb99f3fe45079ba865425a78227574
-- 042_agent_password_login.sql 49b3dfdc2778cc24797ebcceedd4fd6038dc62bd1ae84f3cee4f051125ddbd24
-- 043_client_password_login.sql 17625c9ce6b702b181e1d56b11fc738eb68d6e9501d44f4260a7af87135967c8
-- 044_partner_lead_review_note.sql 95a36ffd65d6257758db0f8b3b9a0fa774ff873b5db2abf419b3e7ce9f952311
-- 045_home_attention.sql 2d66870cf529dd636757f5b13dad0ea5bf6107486c9cfbfa8a4f0ee57397d374
-- 046_admin_account_credentials.sql 5180878c6cf6e49e5e2b662bc234324a8c0419ddb1959f57b3a41e471281934d
-- 047_agent_refund_progress.sql 2b0edb8ad1a87f048005bfcca6d4d57509dc813e58430a17fbd00c1687bab45a
-- 048_saved_partner_history.sql 79cfe9d62afc53cb25db636510b35b10ca370a20c64afed0b94bf5c1fda626b1
-- 049_partner_file_visibility.sql dc6d32a4aa6031e941e26ab8677b2f0d8427470b5898c6adbe5c4c301a131a01
-- 050_manual_settlement_fx_registration.sql 097e66605b3006f1ca0e2e532b196cbe7e2580276ff084cd0146d4fc4a040dcb
-- 051_manual_statement_publication.sql 8559a3a313a235abb63d08853b9ed7f87fd013f3f22239fa97c04f82b73b9158
-- 052_live_client_projects.sql f5ea506f7a7ecaaf9eed04e89b291374b1839c6d96742ec5bef1cafc714da7fa
-- 053_live_client_company_profiles.sql 12d3471f184a2ca41a23d6a15e3b421dc1f709e66ff53dcdde23c466def68dee
-- 054_investor_password_login.sql 474bcbc50db4adbc0b3e1b15938001c0a6ccdb88ea2bf412c6350723aa69e5df
-- 055_monthly_pricing_rates.sql 01fe5aeded27081dc9ac533c0bb636493651917c379740cc78506e2f337913a3
-- 056_monthly_automation_jobs.sql 2559427f79b5c01681ec806f63eea048afe0ac6adea1641676b4eda237eb5864
-- 057_monthly_automation_first_month.sql f1b0354c4940c50ce6fa1863a553dfec1180bb115e4e1c671151dc3f51848476
-- 058_account_billing_overview.sql 7877a831fc921d3cbe7688d890867e9cb646b59c03333646ddd653ff2c4b14b9
-- 059_automatic_statement_release.sql c9475056f5025a795916b57749cf4d17682af539687a322d0e390d174027957a
-- 060_automatic_release_pricing_defaults.sql fd5f72a138ad0408dabb95357466d60c00b6234b011b04624a609271d3503bee
-- 061_monthly_source_stabilization.sql e9cf1282e5448cf0ed45d244c5d5a31f15c05e92c9610ee3cca9a19096ea945b
-- 062_monthly_statement_adjustments.sql 079e40574994ead6c981c4c41e5b5f6fee14fcbb0c5da49e71999d1324d5e940
-- 063_api_monthly_billing_readiness.sql e230564711fc64890791f6c7e9cd6aa3e97402865a64371172103c415ca68152
-- 064_authorized_preview_billing_accounts.sql be3a58a102b777bd102b60faacf473454554f73536685e48162ad82d0477128f
-- 065_partner_automatic_settlement.sql 4d61ff3753d7648b0939a2817c2c744d2ccbcf7c28431c304017c48260c3a63f
-- 066_unified_account_provisioning.sql af04231bfaf12c13cf860c82cc8446d6e334c804e8138a017af23ae53564bca0
-- 067_china_service_commission_basis.sql 39546fc443c4de263c84395a5c08209c82ec80d5933215d6fa72483b4353b56a
-- 068_partner_wait_default.sql 702883b84083ba5453dc8fa187ba3cd3b4c27db80efc881bb1df5da1c7abd36b
-- 069_partner_legacy_commission_coexistence.sql 38870e62e1c80fd181a435aabbc6126eb2fc5d6bb7520a0c1270708e157c3cf7
-- 070_receipt_operator_trace.sql 83289b1ce2c0c158da40854670bba18d1783c82f5eeeaa9816372abd002c3913

begin;
select pg_advisory_xact_lock(187654321,130013);
do $bootstrap_guard$
begin
 if to_regclass('auth.users') is null or not exists(select 1 from pg_roles where rolname='authenticated') or not exists(select 1 from pg_roles where rolname='service_role') then
  raise exception 'Supabase Auth schema and roles required; nothing was initialized';
 end if;
 if exists(select 1 from pg_class c join pg_namespace n on n.oid=c.relnamespace where n.nspname='public' and c.relname in ('account_credential_operations','account_credential_state','ad_accounts','ad_sync_runs','ads_monthly_coverage_checks','ads_monthly_coverage_reviews','ads_reporting_bindings','ads_reporting_snapshots','ads_source_handoffs','agency_fee_rule_drafts','agency_quote_derivations','agency_quote_lifecycle','agency_quote_snapshots','audit_events','auth_rate_limits','balance_refunds','bank_receipts','billing_fx_quotes','campaign_metrics_daily','campaigns','client_contracts','client_operating_links','client_profiles','client_statement_read_receipts','client_topups','client_wallets','collection_accounts','crm_contacts','crm_opportunities','customer_application_history','customer_applications','customer_invites','finance_access','inquiries','inquiry_notes','internal_account_profiles','live_access_accounts','live_sales_updates','memberships','monthly_ad_report_lines','monthly_ad_reports','monthly_adjustment_drafts','monthly_adjustment_publications','monthly_adjustment_reviews','monthly_auto_release_policies','monthly_auto_release_runs','monthly_automation_jobs','monthly_automation_settings','monthly_client_statements','monthly_pricing_rates','monthly_settlement_drafts','monthly_settlement_reviews','monthly_source_observations','monthly_statement_differences','monthly_statement_rechecks','operating_units','ops_reconciliations','ops_source_packets','organizations','partner_actions','partner_agents','partner_assignments','partner_automation_authorizations','partner_automation_policies','partner_automation_status','partner_commissions','partner_file_visibility','partner_files','partner_leads','partner_payments','partner_settlement_items','partner_settlements','project_activity','project_reviews','project_submissions','projects','refund_policies','service_request_messages','service_requests','staff_members','staff_unit_roles','upstream_payment_allocations','upstream_payment_records','upstream_payment_reversals','upstream_payment_reviews','upstream_reversal_reviews','wallet_collection_accounts','wallet_entries')) then
  raise exception 'Existing application objects detected. Stop and inspect migration history; do not overwrite';
 end if;
end;
$bootstrap_guard$;

-- START 001_initial.sql
-- Design draft. Apply only to a NEW, explicitly approved Supabase project.

-- gen_random_uuid() is built into supported PostgreSQL versions.
create table public.organizations (
 id uuid primary key default gen_random_uuid(), name text not null,
 created_at timestamptz not null default now()
);
create table public.memberships (
 organization_id uuid not null references public.organizations(id) on delete cascade,
 user_id uuid not null references auth.users(id) on delete cascade,
 role text not null check(role in ('owner','admin','viewer')),
 primary key (organization_id,user_id)
);
create table public.inquiries (
 id uuid primary key default gen_random_uuid(),
 company text not null check(char_length(company) between 2 and 160),
 email text not null check(char_length(email)<=254),
 message text not null check(char_length(message) between 10 and 4000),
 locale text not null check(locale in ('zh','en')),
 status text not null default 'new' check(status in ('new','qualified','closed')),
 consent_at timestamptz not null, consent_version text not null,
 created_at timestamptz not null default now()
);
-- Internal CRM tables: service-role only; no client access policies.
create table public.crm_contacts (
 id uuid primary key default gen_random_uuid(),
 inquiry_id uuid references public.inquiries(id) on delete set null,
 organization_id uuid references public.organizations(id) on delete set null,
 name text, email text not null, notes text,
 created_at timestamptz not null default now()
);
create table public.crm_opportunities (
 id uuid primary key default gen_random_uuid(),
 contact_id uuid references public.crm_contacts(id) on delete set null,
 stage text not null default 'discovery' check(stage in ('discovery','proposal','won','lost')),
 estimated_value numeric(14,2) check(estimated_value>=0), currency char(3),
 created_at timestamptz not null default now()
);
create table public.ad_accounts (
 id uuid primary key default gen_random_uuid(),
 organization_id uuid not null references public.organizations(id) on delete cascade,
 platform text not null, external_id text not null, label text,
 unique(organization_id,platform,external_id),unique(id,organization_id)
);
create table public.campaigns (
 id uuid primary key default gen_random_uuid(),
 organization_id uuid not null references public.organizations(id) on delete cascade,
 ad_account_id uuid not null, external_id text not null, name text not null,
 foreign key(ad_account_id,organization_id) references public.ad_accounts(id,organization_id),
 unique(ad_account_id,external_id),unique(id,organization_id)
);
create table public.campaign_metrics_daily (
 organization_id uuid not null references public.organizations(id) on delete cascade,
 campaign_id uuid not null, day date not null, currency char(3) not null,
 impressions bigint not null default 0 check(impressions>=0),
 clicks bigint not null default 0 check(clicks>=0),
 spend numeric(16,4) not null default 0 check(spend>=0),
 conversions numeric(16,4) not null default 0 check(conversions>=0),
 foreign key(campaign_id,organization_id) references public.campaigns(id,organization_id),
 primary key(campaign_id,day)
);
create index memberships_user_idx on public.memberships(user_id);
create index inquiry_created_idx on public.inquiries(created_at desc);
create index campaign_org_idx on public.campaigns(organization_id);
create index metrics_org_day_idx on public.campaign_metrics_daily(organization_id,day);
alter table public.organizations enable row level security;
alter table public.memberships enable row level security;
alter table public.inquiries enable row level security;
alter table public.crm_contacts enable row level security;
alter table public.crm_opportunities enable row level security;
alter table public.ad_accounts enable row level security;
alter table public.campaigns enable row level security;
alter table public.campaign_metrics_daily enable row level security;
-- Explicitly revoke defaults. Only server service-role processes write business data.
revoke all on public.organizations,public.memberships,public.inquiries,public.crm_contacts,public.crm_opportunities,public.ad_accounts,public.campaigns,public.campaign_metrics_daily from anon,authenticated;
grant select on public.organizations,public.memberships,public.ad_accounts,public.campaigns,public.campaign_metrics_daily to authenticated;
grant all on public.organizations,public.memberships,public.inquiries,public.crm_contacts,public.crm_opportunities,public.ad_accounts,public.campaigns,public.campaign_metrics_daily to service_role;
create policy own_membership on public.memberships for select to authenticated using(user_id=(select auth.uid()));
create policy member_organization on public.organizations for select to authenticated using(exists(select 1 from public.memberships m where m.organization_id=id and m.user_id=(select auth.uid())));
create policy member_accounts on public.ad_accounts for select to authenticated using(exists(select 1 from public.memberships m where m.organization_id=ad_accounts.organization_id and m.user_id=(select auth.uid())));
create policy member_campaigns on public.campaigns for select to authenticated using(exists(select 1 from public.memberships m where m.organization_id=campaigns.organization_id and m.user_id=(select auth.uid())));
create policy member_metrics on public.campaign_metrics_daily for select to authenticated using(exists(select 1 from public.memberships m where m.organization_id=campaign_metrics_daily.organization_id and m.user_id=(select auth.uid())));
-- END 001_initial.sql

-- START 002_auth_rate_limits.sql
-- Apply to the separate Supabase project after 001_initial.sql.

create table public.auth_rate_limits (
 bucket text primary key,
 window_start bigint not null,
 attempts integer not null check(attempts >= 0),
 updated_at timestamptz not null default now()
);
alter table public.auth_rate_limits enable row level security;
revoke all on public.auth_rate_limits from public, anon, authenticated;
grant all on public.auth_rate_limits to service_role;

-- Atomic across all configured buckets. Hashed phone buckets never store raw phone numbers.
-- A global bound also limits a distributed attack using many different numbers.
create function public.consume_auth_limits(p_keys text[], p_limits integer[], p_windows integer[])
returns integer language plpgsql security definer set search_path = '' as $$
declare
 i integer; current_epoch bigint := floor(extract(epoch from clock_timestamp()));
 start_at bigint; current_row public.auth_rate_limits%rowtype; wait_seconds integer := 0;
begin
 if cardinality(p_keys) is null or cardinality(p_keys) < 1 or cardinality(p_keys) > 8
 or cardinality(p_keys) <> cardinality(p_limits) or cardinality(p_keys) <> cardinality(p_windows)
 then raise exception 'Invalid limit configuration'; end if;
 perform pg_advisory_xact_lock(721904831);
 for i in 1..cardinality(p_keys) loop
  if p_keys[i] is null or p_limits[i] is null or p_windows[i] is null
  or p_limits[i] < 1 or p_windows[i] < 1 or p_windows[i] > 86400
  then raise exception 'Invalid limit configuration'; end if;
  start_at := (current_epoch / p_windows[i]) * p_windows[i];
  select * into current_row from public.auth_rate_limits where bucket = p_keys[i];
  if found and current_row.window_start = start_at and current_row.attempts >= p_limits[i] then
   wait_seconds := greatest(wait_seconds, (start_at + p_windows[i] - current_epoch)::integer);
  end if;
 end loop;
 if wait_seconds > 0 then return wait_seconds; end if;
 for i in 1..cardinality(p_keys) loop
  start_at := (current_epoch / p_windows[i]) * p_windows[i];
  insert into public.auth_rate_limits as target(bucket,window_start,attempts,updated_at)
  values(p_keys[i],start_at,1,now()) on conflict(bucket) do update
  set attempts = case when target.window_start = excluded.window_start then target.attempts + 1 else 1 end,
  window_start = excluded.window_start, updated_at = now();
 end loop;
 return 0;
end;
$$;
revoke all on function public.consume_auth_limits(text[],integer[],integer[]) from public, anon, authenticated;
grant execute on function public.consume_auth_limits(text[],integer[],integer[]) to service_role;
comment on table public.auth_rate_limits is 'Server-only fixed-window abuse counters; schedule deletion of rows older than 48 hours.';
-- END 002_auth_rate_limits.sql

-- START 003_inquiry_contacts.sql
-- Mainland-China-first lead intake: phone OR email, independent of Auth accounts.

alter table public.inquiries alter column email drop not null;
alter table public.inquiries add column phone_e164 text
 check(phone_e164 is null or phone_e164 ~ '^\+861[3-9][0-9]{9}$');
alter table public.inquiries add column target_market text not null default 'undecided'
 check(target_market in ('undecided','north-america','europe','asia-pacific','other'));
alter table public.inquiries add constraint inquiry_contact_required check(
 nullif(btrim(email),'') is not null or phone_e164 is not null
);
comment on column public.inquiries.phone_e164 is 'Private inquiry follow-up contact only. Never grants Auth or organization membership.';
-- END 003_inquiry_contacts.sql

-- START 004_global_inquiry_market.sql
-- Keep UI, server validation and persisted market options aligned.

alter table public.inquiries drop constraint inquiries_target_market_check;
alter table public.inquiries add constraint inquiries_target_market_check
 check(target_market in ('undecided','north-america','europe','asia-pacific','global','other'));
-- END 004_global_inquiry_market.sql

-- START 005_staff_crm_projects.sql
-- Phase 2 foundation. Test locally first; bootstrap staff out-of-band, never from browser metadata.

create table public.staff_members (
 user_id uuid primary key references auth.users(id) on delete cascade,
 role text not null check(role in ('admin','operator')),
 active boolean not null default true,
 created_at timestamptz not null default now()
);
alter table public.staff_members enable row level security;
revoke all on public.staff_members from public,anon,authenticated;
grant select on public.staff_members to authenticated;
grant all on public.staff_members to service_role;
create policy own_staff_identity on public.staff_members for select to authenticated using(user_id=(select auth.uid()));

create function public.has_staff_access(p_roles text[] default array['admin','operator']::text[])
returns boolean language sql stable security definer set search_path='' as $$
 select coalesce(auth.jwt()->>'aal','')='aal2' and exists(
  select 1 from public.staff_members s where s.user_id=auth.uid() and s.active and s.role=any(p_roles)
 );
$$;
revoke all on function public.has_staff_access(text[]) from public,anon;
grant execute on function public.has_staff_access(text[]) to authenticated,service_role;

alter table public.inquiries add column converted_organization_id uuid references public.organizations(id);
alter table public.crm_contacts alter column email drop not null;
alter table public.crm_contacts add column phone_e164 text check(phone_e164 is null or phone_e164 ~ '^\+861[3-9][0-9]{9}$');
alter table public.crm_contacts add constraint crm_contact_method_required check(nullif(btrim(email),'') is not null or phone_e164 is not null);
create unique index crm_contact_inquiry_unique on public.crm_contacts(inquiry_id) where inquiry_id is not null;

create table public.inquiry_notes (
 id uuid primary key default gen_random_uuid(),
 inquiry_id uuid not null references public.inquiries(id) on delete cascade,
 author_id uuid not null references auth.users(id),
 body text not null check(char_length(btrim(body)) between 1 and 2000),
 created_at timestamptz not null default now()
);
create index inquiry_notes_inquiry_created on public.inquiry_notes(inquiry_id,created_at);

alter table public.ad_accounts add column connection_status text not null default 'unverified'
 check(connection_status in ('unverified','connected','error','disconnected'));
alter table public.ad_accounts add column source_type text not null default 'manual'
 check(source_type in ('manual','file_import','api'));
alter table public.ad_accounts add column last_synced_at timestamptz;
-- One external account cannot silently become owned by two different client organizations.
create unique index ad_account_external_identity on public.ad_accounts(platform,external_id);

create table public.projects (
 id uuid primary key default gen_random_uuid(),
 organization_id uuid not null references public.organizations(id),
 ad_account_id uuid,
 name text not null check(char_length(btrim(name)) between 2 and 160),
 target_market text not null default 'undecided' check(target_market in ('undecided','north-america','europe','asia-pacific','global','other')),
 status text not null default 'briefing' check(status in ('briefing','creative','review','ready','active','paused','completed')),
 budget_amount numeric(14,2) check(budget_amount>=0),
 currency text not null default 'CAD' check(currency ~ '^[A-Z]{3}$'),
 created_by uuid references auth.users(id),
 created_at timestamptz not null default now(),
 updated_at timestamptz not null default now(),
 foreign key(ad_account_id,organization_id) references public.ad_accounts(id,organization_id)
);
create index projects_org_created on public.projects(organization_id,created_at desc);
create table public.ad_sync_runs (
 id uuid primary key default gen_random_uuid(),
 ad_account_id uuid not null references public.ad_accounts(id),
 source_type text not null check(source_type in ('manual','file_import','api')),
 status text not null check(status in ('queued','running','succeeded','failed')),
 started_at timestamptz not null default now(),
 finished_at timestamptz,
 imported_records integer not null default 0 check(imported_records>=0),
 error_code text
);
create table public.audit_events (
 id uuid primary key default gen_random_uuid(),
 actor_id uuid references auth.users(id),
 entity_type text not null, entity_id uuid not null,
 operation text not null check(operation in ('INSERT','UPDATE','DELETE')),
 changes jsonb not null default '{}'::jsonb,
 created_at timestamptz not null default now()
);
create index audit_events_created on public.audit_events(created_at desc);
alter table public.inquiry_notes enable row level security;
alter table public.projects enable row level security;
alter table public.ad_sync_runs enable row level security;
alter table public.audit_events enable row level security;
revoke all on public.inquiry_notes,public.projects,public.ad_sync_runs,public.audit_events from public,anon,authenticated;
grant all on public.inquiry_notes,public.projects,public.ad_sync_runs,public.audit_events to service_role;
grant select on public.inquiries,public.crm_contacts,public.crm_opportunities,public.inquiry_notes,public.projects,public.ad_sync_runs,public.audit_events to authenticated;
grant update(status) on public.inquiries to authenticated;
grant insert(inquiry_id,author_id,body) on public.inquiry_notes to authenticated;
grant insert(name) on public.organizations to authenticated;
grant insert(organization_id,ad_account_id,name,target_market,status,budget_amount,currency,created_by) on public.projects to authenticated;
grant update(status) on public.projects to authenticated;
grant insert(organization_id,platform,external_id,label) on public.ad_accounts to authenticated;

create policy staff_inquiries on public.inquiries for select to authenticated using((select public.has_staff_access()));
create policy staff_inquiry_status on public.inquiries for update to authenticated using((select public.has_staff_access())) with check((select public.has_staff_access()));
create policy staff_organizations on public.organizations for select to authenticated using((select public.has_staff_access()));
create policy staff_new_organization on public.organizations for insert to authenticated with check((select public.has_staff_access()));
create policy staff_crm_contacts on public.crm_contacts for select to authenticated using((select public.has_staff_access()));
create policy staff_crm_opportunities on public.crm_opportunities for select to authenticated using((select public.has_staff_access()));
create policy staff_notes_read on public.inquiry_notes for select to authenticated using((select public.has_staff_access()));
create policy staff_notes_write on public.inquiry_notes for insert to authenticated with check((select public.has_staff_access()) and author_id=(select auth.uid()));
create policy member_projects on public.projects for select to authenticated using(exists(select 1 from public.memberships m where m.organization_id=projects.organization_id and m.user_id=(select auth.uid())));
create policy staff_projects_read on public.projects for select to authenticated using((select public.has_staff_access()));
create policy staff_projects_create on public.projects for insert to authenticated with check((select public.has_staff_access()) and created_by=(select auth.uid()));
create policy staff_projects_update on public.projects for update to authenticated using((select public.has_staff_access())) with check((select public.has_staff_access()));
create policy staff_accounts_read on public.ad_accounts for select to authenticated using((select public.has_staff_access()));
create policy admin_accounts_create on public.ad_accounts for insert to authenticated with check(public.has_staff_access(array['admin']::text[]));
create policy staff_sync_read on public.ad_sync_runs for select to authenticated using((select public.has_staff_access()));
create policy staff_audit_read on public.audit_events for select to authenticated using((select public.has_staff_access()));

create function public.record_business_audit() returns trigger language plpgsql security definer set search_path='' as $$
declare before_row jsonb := case when TG_OP='INSERT' then '{}'::jsonb else to_jsonb(OLD) end;
 after_row jsonb := case when TG_OP='DELETE' then '{}'::jsonb else to_jsonb(NEW) end;
 row_id uuid := coalesce(after_row->>'id',before_row->>'id',after_row->>'user_id',before_row->>'user_id')::uuid;
begin
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes)
 values(auth.uid(),TG_TABLE_NAME,row_id,TG_OP,jsonb_build_object(
 'previous_status',before_row->>'status','status',after_row->>'status',
 'organization_id',coalesce(after_row->>'organization_id',after_row->>'converted_organization_id'),
 'connection_status',after_row->>'connection_status','role',after_row->>'role','active',after_row->>'active'));
 -- Do not copy messages, phone numbers, emails, notes, tokens or secrets into audit payloads.
 if TG_OP='DELETE' then return OLD; end if;
 return NEW;
end;
$$;
revoke all on function public.record_business_audit() from public,anon,authenticated;
create trigger staff_identity_audit after insert or update or delete on public.staff_members for each row execute function public.record_business_audit();
create trigger inquiry_audit after update on public.inquiries for each row execute function public.record_business_audit();
create trigger note_audit after insert on public.inquiry_notes for each row execute function public.record_business_audit();
create trigger organization_audit after insert or update on public.organizations for each row execute function public.record_business_audit();
create trigger project_audit after insert or update on public.projects for each row execute function public.record_business_audit();
create trigger ad_account_audit after insert or update on public.ad_accounts for each row execute function public.record_business_audit();

create function public.convert_inquiry_to_client(p_inquiry_id uuid,p_company_name text)
returns uuid language plpgsql security definer set search_path='' as $$
declare lead public.inquiries%rowtype; organization uuid;
begin
 if not public.has_staff_access() then raise exception 'Forbidden' using errcode='42501'; end if;
 if p_company_name is null or char_length(btrim(p_company_name)) not between 2 and 160 then raise exception 'Invalid company'; end if;
 select * into lead from public.inquiries where id=p_inquiry_id for update;
 if not found then raise exception 'Inquiry not found' using errcode='P0002'; end if;
 if lead.converted_organization_id is not null then return lead.converted_organization_id; end if;
 if lead.status='closed' then raise exception 'Closed inquiry' using errcode='22023'; end if;
 insert into public.organizations(name) values(btrim(p_company_name)) returning id into organization;
 insert into public.crm_contacts(inquiry_id,organization_id,email,phone_e164)
 values(lead.id,organization,lead.email,lead.phone_e164)
 on conflict(inquiry_id) where inquiry_id is not null do update set organization_id=excluded.organization_id;
 update public.inquiries set status='qualified',converted_organization_id=organization where id=lead.id;
 return organization;
end;
$$;
revoke all on function public.convert_inquiry_to_client(uuid,text) from public,anon;
grant execute on function public.convert_inquiry_to_client(uuid,text) to authenticated,service_role;
create function public.touch_project_timestamp() returns trigger language plpgsql set search_path='' as $$
begin NEW.updated_at=now(); return NEW; end;
$$;
revoke all on function public.touch_project_timestamp() from public,anon,authenticated;
create trigger project_timestamp before update on public.projects for each row execute function public.touch_project_timestamp();
-- END 005_staff_crm_projects.sql

-- START 006_client_access.sql
-- Verified, pre-existing Auth users only. Never look up users by a public phone number.

create policy staff_memberships_read on public.memberships for select to authenticated
 using ((select public.has_staff_access(array['admin']::text[])));
create function public.set_client_access(p_organization_id uuid,p_user_id uuid,p_action text)
returns void language plpgsql security definer set search_path='' as $$
declare previous_role text;
begin
 if not public.has_staff_access(array['admin']::text[]) then raise exception 'Forbidden' using errcode='42501'; end if;
 if p_action is null or p_action not in ('grant_viewer','revoke') then raise exception 'Invalid action' using errcode='22023'; end if;
 -- Serialize changes for this organization, including an absent membership row.
 perform 1 from public.organizations where id=p_organization_id for update;
 if not found then raise exception 'Invalid association' using errcode='22023'; end if;
 if not exists(select 1 from auth.users where id=p_user_id) then raise exception 'Invalid association' using errcode='22023'; end if;
 if exists(select 1 from public.staff_members where user_id=p_user_id) then raise exception 'Staff identity cannot be assigned as client' using errcode='22023'; end if;
 select role into previous_role from public.memberships where organization_id=p_organization_id and user_id=p_user_id;
 if p_action='grant_viewer' then
  if previous_role is not null then return; end if;
  insert into public.memberships(organization_id,user_id,role) values(p_organization_id,p_user_id,'viewer');
 else
  if previous_role is null then return; end if;
  delete from public.memberships where organization_id=p_organization_id and user_id=p_user_id;
 end if;
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes)
 values(auth.uid(),'client_access',p_organization_id,case when p_action='revoke' then 'DELETE' else 'INSERT' end,
 jsonb_build_object('organization_id',p_organization_id,'target_user_id',p_user_id,'previous_role',previous_role,'role',case when p_action='grant_viewer' then 'viewer' else null end));
end;
$$;
revoke all on function public.set_client_access(uuid,uuid,text) from public,anon;
grant execute on function public.set_client_access(uuid,uuid,text) to authenticated;
-- END 006_client_access.sql

-- START 007_project_workflow.sql
-- Versioned, shared project collaboration. No file storage or platform writes.

create function public.can_collaborate(p_organization_id uuid) returns boolean
language sql stable security definer set search_path='' as $$
 select exists(select 1 from public.memberships where user_id=auth.uid() and organization_id=p_organization_id and role in ('owner','admin'))
 and not exists(select 1 from public.staff_members where user_id=auth.uid());
$$;
revoke all on function public.can_collaborate(uuid) from public,anon;
grant execute on function public.can_collaborate(uuid) to authenticated;

create table public.project_submissions (
 id uuid primary key default gen_random_uuid(),
 project_id uuid not null references public.projects(id),
 kind text not null check(kind in ('brief','creative')),
 version integer not null check(version>0),
 title text not null check(char_length(btrim(title)) between 2 and 160),
 body text not null check(char_length(btrim(body)) between 10 and 1500),
 reference_url text check(reference_url is null or (char_length(reference_url)<=1000 and reference_url ~ '^https://[^[:space:]@]+$')),
 author_id uuid not null references auth.users(id),
 author_role text not null check(author_role in ('staff','client')),
 created_at timestamptz not null default now(),
 unique(project_id,kind,version)
);
create table public.project_reviews (
 id uuid primary key default gen_random_uuid(),
 submission_id uuid not null unique references public.project_submissions(id),
 decision text not null check(decision in ('approved','changes_requested')),
 feedback text not null check(char_length(btrim(feedback)) between 2 and 1000),
 reviewer_id uuid not null references auth.users(id),
 reviewer_role text not null check(reviewer_role in ('staff','client')),
 created_at timestamptz not null default now()
);
create table public.project_activity (
 id uuid primary key default gen_random_uuid(),
 project_id uuid not null references public.projects(id),
 event_type text not null check(event_type in ('status','submission','review','update')),
 detail text not null check(char_length(detail) between 1 and 1000),
 actor_id uuid references auth.users(id),
 actor_role text not null check(actor_role in ('staff','client','system')),
 created_at timestamptz not null default now()
);
create index project_submissions_lookup on public.project_submissions(project_id,kind,version desc);
create index project_activity_lookup on public.project_activity(project_id,created_at desc);
alter table public.project_submissions enable row level security;
alter table public.project_reviews enable row level security;
alter table public.project_activity enable row level security;
revoke all on public.project_submissions,public.project_reviews,public.project_activity from public,anon,authenticated;
grant all on public.project_submissions,public.project_reviews,public.project_activity to service_role;
-- Do not disclose staff/customer Auth identifiers in shared business records.
grant select(id,project_id,kind,version,title,body,reference_url,author_role,created_at) on public.project_submissions to authenticated;
grant select(id,submission_id,decision,feedback,reviewer_role,created_at) on public.project_reviews to authenticated;
grant select(id,project_id,event_type,detail,actor_role,created_at) on public.project_activity to authenticated;
create policy shared_submissions on public.project_submissions for select to authenticated using(exists(select 1 from public.projects p where p.id=project_id));
create policy shared_reviews on public.project_reviews for select to authenticated using(exists(select 1 from public.project_submissions s where s.id=submission_id));
create policy shared_activity on public.project_activity for select to authenticated using(exists(select 1 from public.projects p where p.id=project_id));

create function public.submit_project_content(p_project_id uuid,p_kind text,p_title text,p_body text,p_reference_url text,p_expected_version integer)
returns uuid language plpgsql security definer set search_path='' as $$
declare project public.projects%rowtype; latest integer; result uuid; staff boolean := public.has_staff_access();
begin
 select * into project from public.projects where id=p_project_id for update;
 if not found or not (staff or public.can_collaborate(project.organization_id)) then raise exception 'Not available' using errcode='42501'; end if;
 if project.status='completed' then raise exception 'Project closed' using errcode='22023'; end if;
 if p_kind is null or p_kind not in ('brief','creative') or (p_kind='brief' and staff) or (p_kind='creative' and not staff) then raise exception 'Forbidden action' using errcode='42501'; end if;
 select coalesce(max(version),0) into latest from public.project_submissions where project_id=p_project_id and kind=p_kind;
 if p_expected_version is null or latest<>p_expected_version then raise exception 'Stale revision' using errcode='40001'; end if;
 if latest>=100 then raise exception 'Revision limit' using errcode='54000'; end if;
 insert into public.project_submissions(project_id,kind,version,title,body,reference_url,author_id,author_role)
 values(p_project_id,p_kind,latest+1,btrim(p_title),btrim(p_body),nullif(btrim(p_reference_url),''),auth.uid(),case when staff then 'staff' else 'client' end) returning id into result;
 insert into public.project_activity(project_id,event_type,detail,actor_id,actor_role)
 values(p_project_id,'submission',p_kind||':'||(latest+1)::text,auth.uid(),case when staff then 'staff' else 'client' end);
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes)
 values(auth.uid(),'project_submission',result,'INSERT',jsonb_build_object('project_id',p_project_id,'kind',p_kind,'version',latest+1));
 update public.projects set updated_at=now() where id=p_project_id;
 return result;
end;
$$;
create function public.review_project_content(p_project_id uuid,p_submission_id uuid,p_decision text,p_feedback text)
returns void language plpgsql security definer set search_path='' as $$
declare project public.projects%rowtype; submission public.project_submissions%rowtype; staff boolean := public.has_staff_access();
begin
 select * into project from public.projects where id=p_project_id for update;
 if not found or not (staff or public.can_collaborate(project.organization_id)) then raise exception 'Not available' using errcode='42501'; end if;
 if project.status='completed' then raise exception 'Project closed' using errcode='22023'; end if;
 select * into submission from public.project_submissions where id=p_submission_id and project_id=p_project_id;
 if not found then raise exception 'Not available' using errcode='42501'; end if;
 if (submission.kind='brief' and not staff) or (submission.kind='creative' and staff) or submission.author_id=auth.uid() then raise exception 'Forbidden action' using errcode='42501'; end if;
 if exists(select 1 from public.project_submissions where project_id=p_project_id and kind=submission.kind and version>submission.version)
 or exists(select 1 from public.project_reviews where submission_id=p_submission_id) then raise exception 'Stale revision' using errcode='40001'; end if;
 insert into public.project_reviews(submission_id,decision,feedback,reviewer_id,reviewer_role)
 values(p_submission_id,p_decision,btrim(p_feedback),auth.uid(),case when staff then 'staff' else 'client' end);
 insert into public.project_activity(project_id,event_type,detail,actor_id,actor_role)
 values(p_project_id,'review',submission.kind||':'||submission.version::text||':'||p_decision,auth.uid(),case when staff then 'staff' else 'client' end);
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes)
 values(auth.uid(),'project_review',p_submission_id,'INSERT',jsonb_build_object('project_id',p_project_id,'decision',p_decision));
 update public.projects set updated_at=now() where id=p_project_id;
end;
$$;
create function public.publish_project_update(p_project_id uuid,p_body text)
returns void language plpgsql security definer set search_path='' as $$
begin
 if not public.has_staff_access() then raise exception 'Forbidden' using errcode='42501'; end if;
 perform 1 from public.projects where id=p_project_id for update;
 if not found then raise exception 'Project not found' using errcode='P0002'; end if;
 if p_body is null or char_length(btrim(p_body)) not between 2 and 1000 then raise exception 'Invalid update' using errcode='22023'; end if;
 if (select count(*) from public.project_activity where project_id=p_project_id and event_type='update')>=200 then raise exception 'Update limit' using errcode='54000'; end if;
 insert into public.project_activity(project_id,event_type,detail,actor_id,actor_role) values(p_project_id,'update',btrim(p_body),auth.uid(),'staff');
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'project_update',p_project_id,'INSERT','{}'::jsonb);
 update public.projects set updated_at=now() where id=p_project_id;
end;
$$;
revoke all on function public.submit_project_content(uuid,text,text,text,text,integer),public.review_project_content(uuid,uuid,text,text),public.publish_project_update(uuid,text) from public,anon;
grant execute on function public.submit_project_content(uuid,text,text,text,text,integer),public.review_project_content(uuid,uuid,text,text),public.publish_project_update(uuid,text) to authenticated;

create function public.project_status_activity() returns trigger language plpgsql security definer set search_path='' as $$
begin
 if OLD.status is distinct from NEW.status then
  insert into public.project_activity(project_id,event_type,detail,actor_id,actor_role)
  values(NEW.id,'status',OLD.status||':'||NEW.status,auth.uid(),case when public.has_staff_access() then 'staff' else 'system' end);
 end if;
 return NEW;
end;
$$;
revoke all on function public.project_status_activity() from public,anon,authenticated;
create trigger project_status_history after update on public.projects for each row execute function public.project_status_activity();
create or replace function public.set_client_access(p_organization_id uuid,p_user_id uuid,p_action text)
returns void language plpgsql security definer set search_path='' as $$
declare previous_role text; next_role text;
begin
 if not public.has_staff_access(array['admin']::text[]) then raise exception 'Forbidden' using errcode='42501'; end if;
 if p_action is null or p_action not in ('grant_viewer','grant_contributor','revoke') then raise exception 'Invalid action' using errcode='22023'; end if;
 -- Serialize changes for this organization, including an absent membership row.
 perform 1 from public.organizations where id=p_organization_id for update;
 if not found then raise exception 'Invalid association' using errcode='22023'; end if;
 if not exists(select 1 from auth.users where id=p_user_id) then raise exception 'Invalid association' using errcode='22023'; end if;
 if exists(select 1 from public.staff_members where user_id=p_user_id) then raise exception 'Staff identity cannot be assigned as client' using errcode='22023'; end if;
 select role into previous_role from public.memberships where organization_id=p_organization_id and user_id=p_user_id;
 if p_action in ('grant_viewer','grant_contributor') then
  next_role := case when p_action='grant_contributor' then 'admin' else 'viewer' end;
  if previous_role='owner' or previous_role=next_role or (previous_role='admin' and next_role='viewer') then return; end if;
  insert into public.memberships(organization_id,user_id,role) values(p_organization_id,p_user_id,next_role)
  on conflict(organization_id,user_id) do update set role=excluded.role;
 else
  if previous_role is null then return; end if;
  delete from public.memberships where organization_id=p_organization_id and user_id=p_user_id;
 end if;
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes)
 values(auth.uid(),'client_access',p_organization_id,case when p_action='revoke' then 'DELETE' when previous_role is not null then 'UPDATE' else 'INSERT' end,
 jsonb_build_object('organization_id',p_organization_id,'target_user_id',p_user_id,'previous_role',previous_role,'role',next_role));
end;
$$;
-- END 007_project_workflow.sql

-- START 008_client_billing.sql
-- Separate agency prepayment ledger. No payment gateway or provider API is enabled.

create table public.finance_access (
 organization_id uuid not null, user_id uuid not null,
 role text not null check(role in ('viewer','manager')),
 primary key(organization_id,user_id),
 foreign key(organization_id,user_id) references public.memberships(organization_id,user_id) on delete cascade
);
alter table public.finance_access enable row level security;
revoke all on public.finance_access from public,anon,authenticated;
grant select on public.finance_access to authenticated;
grant select,insert,update,delete on public.finance_access to service_role;
create policy own_finance_access on public.finance_access for select to authenticated using(user_id=(select auth.uid()));
create function public.has_finance_access(p_org uuid,p_write boolean default false) returns boolean
language sql stable security definer set search_path='' as $$
 select exists(select 1 from public.finance_access f join public.memberships m using(organization_id,user_id)
 where f.organization_id=p_org and f.user_id=auth.uid() and (not p_write or f.role='manager'));
$$;
revoke all on function public.has_finance_access(uuid,boolean) from public,anon;
grant execute on function public.has_finance_access(uuid,boolean) to authenticated;

create table public.client_wallets (
 id uuid primary key default gen_random_uuid(), organization_id uuid not null references public.organizations(id),
 currency text not null check(currency in ('CAD','USD','CNY','EUR','GBP','AUD')),
 created_at timestamptz not null default now(), unique(organization_id,currency), unique(id,organization_id,currency)
);
create table public.monthly_ad_reports (
 id uuid primary key default gen_random_uuid(), wallet_id uuid not null, organization_id uuid not null, currency text not null,
 ad_account_id uuid, source_account_name text not null default '' check(char_length(source_account_name)<=160),
 month date not null check(extract(day from month)=1), version integer not null default 1 check(version>0),
 ad_spend_minor bigint not null check(ad_spend_minor>=0 and ad_spend_minor<=9999999999),
 service_fee_minor bigint not null default 0 check(service_fee_minor>=0 and service_fee_minor<=9999999999),
 source_language text not null check(source_language in ('en','zh','other')),
 translation_status text not null default 'pending' check(translation_status in ('not_needed','pending','reviewed')),
 source_filename text not null check(char_length(source_filename) between 1 and 180),
 source_timezone text not null check(char_length(source_timezone) between 1 and 80),
 -- Private object identity; never returned to customers or embedded in public URLs.
 source_storage_key text, source_sha256 text check(source_sha256 is null or source_sha256 ~ '^[0-9a-f]{64}$'),
 summary_zh text check(char_length(summary_zh)<=4000), summary_en text check(char_length(summary_en)<=4000),
 reviewed_by uuid references auth.users(id), published_at timestamptz,
 foreign key(wallet_id,organization_id,currency) references public.client_wallets(id,organization_id,currency),
 foreign key(ad_account_id,organization_id) references public.ad_accounts(id,organization_id),
 unique(wallet_id,month,version),
 check(published_at is null or (source_storage_key is not null and source_sha256 is not null and reviewed_by is not null and ad_account_id is not null and nullif(btrim(source_account_name),'') is not null)),
 check(published_at is null or (source_language='zh' and translation_status='not_needed') or (translation_status='reviewed' and nullif(btrim(summary_zh),'') is not null))
);
create table public.monthly_ad_report_lines (
 id uuid primary key default gen_random_uuid(), report_id uuid not null references public.monthly_ad_reports(id),
 campaign text not null check(char_length(campaign) between 1 and 160), market text not null check(char_length(market) between 1 and 120),
 impressions bigint check(impressions between 0 and 9999999999999), clicks bigint check(clicks between 0 and 9999999999999), spend_minor bigint not null check(spend_minor between 0 and 9999999999)
);
create table public.client_topups (
 id uuid primary key default gen_random_uuid(), wallet_id uuid not null, organization_id uuid not null, currency text not null,
 amount_minor bigint not null check(amount_minor between 1 and 9999999999),
 reference text not null check(char_length(btrim(reference)) between 3 and 120),
 status text not null default 'pending' check(status in ('pending','credited','rejected')),
 requested_by uuid not null references auth.users(id), created_at timestamptz not null default now(),
 foreign key(wallet_id,organization_id,currency) references public.client_wallets(id,organization_id,currency),
 unique(wallet_id,reference)
);
create table public.wallet_entries (
 id uuid primary key default gen_random_uuid(), wallet_id uuid not null, organization_id uuid not null, currency text not null,
 kind text not null check(kind in ('topup','ad_spend','service_fee','refund','adjustment')),
 amount_minor bigint not null check(amount_minor<>0 and abs(amount_minor)<=9999999999),
 description text not null check(char_length(btrim(description)) between 2 and 240),
 source_reference text not null check(char_length(btrim(source_reference)) between 3 and 160),
 posted_at timestamptz not null default now(),
 foreign key(wallet_id,organization_id,currency) references public.client_wallets(id,organization_id,currency),
 unique(wallet_id,kind,source_reference),
 check((kind='topup' and amount_minor>0) or (kind in ('ad_spend','service_fee','refund') and amount_minor<0) or kind='adjustment')
);
create index wallet_entries_wallet_date on public.wallet_entries(wallet_id,posted_at desc);
create index monthly_reports_org_month on public.monthly_ad_reports(organization_id,month desc);
create index report_lines_report on public.monthly_ad_report_lines(report_id);
alter table public.client_wallets enable row level security;
alter table public.monthly_ad_reports enable row level security;
alter table public.monthly_ad_report_lines enable row level security;
alter table public.client_topups enable row level security;
alter table public.wallet_entries enable row level security;
revoke all on public.client_wallets,public.monthly_ad_reports,public.monthly_ad_report_lines,public.client_topups,public.wallet_entries from public,anon,authenticated;
grant select,insert,update,delete on public.client_wallets,public.monthly_ad_reports,public.monthly_ad_report_lines,public.client_topups to service_role;
grant select,insert on public.wallet_entries to service_role;
grant select on public.client_wallets to authenticated;
grant select(id,wallet_id,organization_id,currency,amount_minor,reference,status,created_at) on public.client_topups to authenticated;
grant select(id,wallet_id,kind,amount_minor,description,posted_at) on public.wallet_entries to authenticated;
grant select(id,wallet_id,organization_id,month,version,currency,ad_spend_minor,service_fee_minor,source_language,translation_status,source_filename,source_account_name,source_timezone,published_at,summary_zh,summary_en) on public.monthly_ad_reports to authenticated;
grant select on public.monthly_ad_report_lines to authenticated;
create policy finance_wallets on public.client_wallets for select to authenticated using(public.has_finance_access(organization_id));
create policy finance_entries on public.wallet_entries for select to authenticated using(public.has_finance_access(organization_id));
create policy finance_topups on public.client_topups for select to authenticated using(public.has_finance_access(organization_id));
create policy finance_reports on public.monthly_ad_reports for select to authenticated using(published_at is not null and public.has_finance_access(organization_id));
create policy finance_report_lines on public.monthly_ad_report_lines for select to authenticated using(exists(select 1 from public.monthly_ad_reports r where r.id=report_id));

create function public.get_client_wallets() returns table(id uuid,organization_id uuid,organization_name text,currency text,balance_minor text,credited_minor text,updated_at timestamptz,can_request boolean)
language sql stable security definer set search_path='' as $$
 select w.id,w.organization_id,o.name,w.currency,coalesce(sum(e.amount_minor),0)::text,
 coalesce(sum(e.amount_minor) filter(where e.kind='topup'),0)::text,max(e.posted_at),public.has_finance_access(w.organization_id,true)
 from public.client_wallets w join public.organizations o on o.id=w.organization_id left join public.wallet_entries e on e.wallet_id=w.id
 where public.has_finance_access(w.organization_id) group by w.id,o.name;
$$;
create function public.request_client_topup(p_wallet_id uuid,p_amount_minor bigint,p_reference text) returns uuid
language plpgsql security definer set search_path='' as $$
declare w public.client_wallets%rowtype; result uuid;
begin
 select * into w from public.client_wallets where id=p_wallet_id for update;
 if not found or not public.has_finance_access(w.organization_id,true) then raise exception 'Forbidden' using errcode='42501'; end if;
 if (select count(*) from public.client_topups where wallet_id=p_wallet_id and status='pending')>=10 then raise exception 'Pending request limit' using errcode='54000'; end if;
 insert into public.client_topups(wallet_id,organization_id,currency,amount_minor,reference,requested_by)
 values(w.id,w.organization_id,w.currency,p_amount_minor,btrim(p_reference),auth.uid()) returning id into result;
 -- A request never credits the wallet. Settlement requires trusted verification.
 return result;
end;
$$;
revoke all on function public.get_client_wallets(),public.request_client_topup(uuid,bigint,text) from public,anon;
grant execute on function public.get_client_wallets(),public.request_client_topup(uuid,bigint,text) to authenticated;
-- Browser roles cannot post money, alter balances, settle topups or publish reports.
-- Trusted financial posting, corrections, source validation and private storage remain a separate implementation.
create function public.lock_posted_money() returns trigger language plpgsql set search_path='' as $$
begin raise exception 'Posted ledger entries are immutable; append a documented correction' using errcode='42501'; end;
$$;
revoke all on function public.lock_posted_money() from public,anon,authenticated;
create trigger immutable_money before update or delete on public.wallet_entries for each row execute function public.lock_posted_money();
create function public.protect_published_report() returns trigger language plpgsql security definer set search_path='' as $$
begin
 if TG_OP<>'INSERT' and OLD.published_at is not null then raise exception 'Published reports are immutable; create a new revision' using errcode='42501'; end if;
 if TG_OP='DELETE' then return OLD; end if;
 if NEW.published_at is not null then
  if not exists(select 1 from public.monthly_ad_report_lines where report_id=NEW.id)
   or (select coalesce(sum(spend_minor),0) from public.monthly_ad_report_lines where report_id=NEW.id)<>NEW.ad_spend_minor then
   raise exception 'Report lines must reconcile before publication' using errcode='23514';
  end if;
  if not exists(select 1 from pg_catalog.pg_timezone_names where name=NEW.source_timezone) then raise exception 'Invalid source timezone' using errcode='23514'; end if;
 end if;
 return NEW;
end;
$$;
revoke all on function public.protect_published_report() from public,anon,authenticated;
create trigger protect_report before insert or update or delete on public.monthly_ad_reports for each row execute function public.protect_published_report();
create function public.protect_report_lines() returns trigger language plpgsql security definer set search_path='' as $$
declare parent_id uuid;
begin
 if TG_OP='UPDATE' and OLD.report_id<>NEW.report_id then raise exception 'Report identity cannot change' using errcode='42501'; end if;
 parent_id := case when TG_OP='DELETE' then OLD.report_id else NEW.report_id end;
 perform 1 from public.monthly_ad_reports where id=parent_id for update;
 if TG_OP<>'INSERT' and exists(select 1 from public.monthly_ad_reports where id=OLD.report_id and published_at is not null) then raise exception 'Published report lines are immutable' using errcode='42501'; end if;
 if TG_OP<>'DELETE' and exists(select 1 from public.monthly_ad_reports where id=NEW.report_id and published_at is not null) then raise exception 'Published report lines are immutable' using errcode='42501'; end if;
 if TG_OP='DELETE' then return OLD; end if;
 return NEW;
end;
$$;
revoke all on function public.protect_report_lines() from public,anon,authenticated;
create trigger protect_lines before insert or update or delete on public.monthly_ad_report_lines for each row execute function public.protect_report_lines();
-- END 008_client_billing.sql

-- START 009_cny_settlement.sql
-- New client settlement policy: CNY principal, CAD source spend, no automatic FX markup; agreed agency fees only.
-- Historical accounts/statements are not rewritten or converted in place.

create table public.billing_fx_quotes (
 id uuid primary key default gen_random_uuid(),
 cad_cny_rate text not null check(cad_cny_rate ~ '^[0-9]{1,6}(\.[0-9]{1,8})?$' and cad_cny_rate::numeric>0),
 value_date date not null, quoted_at timestamptz not null,
 source_name text not null check(char_length(btrim(source_name)) between 2 and 180),
 is_demo boolean not null default false
);
alter table public.billing_fx_quotes enable row level security;
revoke all on public.billing_fx_quotes from public,anon,authenticated;
grant select,insert on public.billing_fx_quotes to service_role;
grant select on public.billing_fx_quotes to authenticated;
create trigger immutable_fx_quote before update or delete on public.billing_fx_quotes for each row execute function public.lock_posted_money();
alter table public.monthly_ad_reports add column source_currency text check(source_currency is null or source_currency='CAD');
alter table public.monthly_ad_reports add column source_ad_spend_minor bigint check(source_ad_spend_minor between 0 and 9999999999);
alter table public.monthly_ad_reports add column fx_quote_id uuid references public.billing_fx_quotes(id);
alter table public.monthly_ad_reports add column settlement_date date;
alter table public.monthly_ad_reports add column fee_basis_points integer not null default 0 check(fee_basis_points between 0 and 10000);
alter table public.monthly_ad_reports add column fee_agreement_reference text check(char_length(btrim(fee_agreement_reference)) between 3 and 180);
alter table public.client_wallets alter column currency set default 'CNY';
alter table public.monthly_ad_report_lines add column source_cad_minor bigint check(source_cad_minor between 0 and 9999999999);
grant select(source_currency,source_ad_spend_minor,fx_quote_id,settlement_date,fee_basis_points,fee_agreement_reference) on public.monthly_ad_reports to authenticated;
-- A quote is visible only with a published statement the customer can read.
create policy report_fx_quote on public.billing_fx_quotes for select to authenticated using(exists(select 1 from public.monthly_ad_reports r where r.fx_quote_id=billing_fx_quotes.id));
create function public.validate_cny_statement() returns trigger language plpgsql security definer set search_path='' as $$
declare quote public.billing_fx_quotes%rowtype; converted numeric; fee numeric;
begin
 if NEW.published_at is null or NEW.currency<>'CNY' then return NEW; end if;
 if NEW.source_currency is distinct from 'CAD' or NEW.source_ad_spend_minor is null or NEW.settlement_date is null or NEW.fx_quote_id is null then raise exception 'CAD source and locked settlement quote required' using errcode='23514'; end if;
 select * into quote from public.billing_fx_quotes where id=NEW.fx_quote_id;
 if not found or quote.is_demo or quote.value_date<>NEW.settlement_date then raise exception 'Current settlement date quote required; demo rates are not publishable' using errcode='23514'; end if;
 if (quote.quoted_at at time zone 'Asia/Shanghai')::date<>NEW.settlement_date then raise exception 'Quote must be recorded on the settlement day' using errcode='23514'; end if;
 if NEW.published_at<quote.quoted_at then raise exception 'Quote must precede confirmation' using errcode='23514'; end if;
 if (NEW.published_at at time zone 'Asia/Shanghai')::date<>NEW.settlement_date then raise exception 'Confirmation day must match locked settlement day' using errcode='23514'; end if;
 if exists(select 1 from public.monthly_ad_report_lines where report_id=NEW.id and source_cad_minor is null)
 or (select coalesce(sum(source_cad_minor),0) from public.monthly_ad_report_lines where report_id=NEW.id)<>NEW.source_ad_spend_minor then raise exception 'Original CAD detail must reconcile' using errcode='23514'; end if;
 if NEW.fee_basis_points>0 and nullif(btrim(NEW.fee_agreement_reference),'') is null then raise exception 'Agreed fee evidence required' using errcode='23514'; end if;
 converted := round(NEW.source_ad_spend_minor::numeric*quote.cad_cny_rate::numeric,0);
 fee := round(converted*NEW.fee_basis_points/10000,0);
 if NEW.ad_spend_minor<>converted or NEW.service_fee_minor<>fee then raise exception 'CNY amount or agreed fee mismatch' using errcode='23514'; end if;
 if exists(select 1 from public.monthly_ad_report_lines where report_id=NEW.id and (spend_minor<floor(source_cad_minor::numeric*quote.cad_cny_rate::numeric) or spend_minor>ceil(source_cad_minor::numeric*quote.cad_cny_rate::numeric))) then raise exception 'Converted line allocation mismatch' using errcode='23514'; end if;
 return NEW;
end;
$$;
revoke all on function public.validate_cny_statement() from public,anon,authenticated;
create trigger validate_cny_fx before insert or update on public.monthly_ad_reports for each row execute function public.validate_cny_statement();
-- END 009_cny_settlement.sql

-- START 010_crm_clients_contracts.sql
-- Single-agency CRM: business records, explicit phone invitations and contract register.

create table public.client_profiles (
 organization_id uuid primary key references public.organizations(id),
 legal_name text not null check(char_length(btrim(legal_name)) between 2 and 160),
 registration_number text check(char_length(registration_number)<=80),
 country text not null check(country ~ '^[A-Z]{2}$'),
 website text check(website is null or (char_length(website)<=500 and website ~ '^https://[^[:space:]@]+$')),
 industry text not null default '' check(char_length(industry)<=100),
 status text not null default 'prospect' check(status in ('prospect','onboarding','active','paused','closed')),
 internal_notes text not null default '' check(char_length(internal_notes)<=2000),
 revision integer not null default 1 check(revision>0),
 created_at timestamptz not null default now(), updated_at timestamptz not null default now()
);
create unique index client_registration_unique on public.client_profiles(country,registration_number) where nullif(registration_number,'') is not null;
alter table public.crm_contacts add column title text not null default '' check(char_length(title)<=100);
alter table public.crm_contacts add column contact_kind text not null default 'business' check(contact_kind in ('business','finance','legal'));
alter table public.crm_contacts add column archived boolean not null default false;
alter table public.crm_contacts drop constraint if exists crm_contacts_phone_e164_check;
alter table public.crm_contacts add constraint crm_phone_format check(phone_e164 is null or (phone_e164 ~ '^\+[1-9][0-9]{6,14}$' and (phone_e164 not like '+86%' or phone_e164 ~ '^\+861[3-9][0-9]{9}$')));
alter table public.crm_contacts add constraint crm_contact_org_identity unique(id,organization_id);

create table public.customer_invites (
 id uuid primary key default gen_random_uuid(), organization_id uuid not null references public.organizations(id),
 contact_id uuid not null, phone_e164 text not null check(phone_e164 ~ '^\+861[3-9][0-9]{9}$'),
 business_role text not null check(business_role in ('viewer','admin')),
 finance_role text not null check(finance_role in ('none','viewer','manager')),
 evidence_reference text not null check(char_length(btrim(evidence_reference)) between 3 and 160),
 status text not null default 'pending' check(status in ('pending','accepted','revoked')),
 created_by uuid not null references auth.users(id), created_at timestamptz not null default now(),
 expires_at timestamptz not null, accepted_by uuid references auth.users(id), accepted_at timestamptz,
 foreign key(contact_id,organization_id) references public.crm_contacts(id,organization_id)
);
create unique index pending_customer_invite on public.customer_invites(organization_id,phone_e164) where status='pending';
create index pending_invite_phone on public.customer_invites(phone_e164,expires_at) where status='pending';
create index crm_contacts_organization on public.crm_contacts(organization_id);
create table public.client_contracts (
 id uuid primary key default gen_random_uuid(), organization_id uuid not null references public.organizations(id),
 template_version text not null default 'agency-draft-v1', template_body text not null check(char_length(template_body) between 20 and 18000), title text not null check(char_length(btrim(title)) between 2 and 160),
 client_legal_name text not null, provider_legal_name text not null check(char_length(btrim(provider_legal_name)) between 2 and 160),
 service_scope text not null check(char_length(btrim(service_scope)) between 10 and 1500),
 pricing_terms text not null check(char_length(btrim(pricing_terms)) between 10 and 1500),
 refund_terms text not null check(char_length(btrim(refund_terms)) between 10 and 1000),
 starts_on date not null, ends_on date not null check(ends_on>=starts_on),
 status text not null default 'draft' check(status in ('draft','sent','signed','expired','terminated')),
 client_visible boolean not null default false,
 signature_reference text check(char_length(signature_reference)<=180), signed_on date,
 created_by uuid not null references auth.users(id), created_at timestamptz not null default now(), updated_at timestamptz not null default now(),
 check(status<>'draft' or not client_visible),
 check(status<>'signed' or (signed_on is not null and char_length(btrim(signature_reference)) between 3 and 180))
);
create index client_contracts_organization on public.client_contracts(organization_id,created_at desc);
alter table public.client_profiles enable row level security;
alter table public.customer_invites enable row level security;
alter table public.client_contracts enable row level security;
revoke all on public.client_profiles,public.customer_invites,public.client_contracts from public,anon,authenticated;
grant select,insert,update,delete on public.client_profiles,public.customer_invites,public.client_contracts to service_role;
grant select on public.client_profiles,public.customer_invites to authenticated;
grant select(id,organization_id,template_version,template_body,title,client_legal_name,provider_legal_name,service_scope,pricing_terms,refund_terms,starts_on,ends_on,status,client_visible,signature_reference,signed_on,created_at,updated_at) on public.client_contracts to authenticated;
create policy staff_client_profiles on public.client_profiles for select to authenticated using((select public.has_staff_access()));
create policy admin_customer_invites on public.customer_invites for select to authenticated using(public.has_staff_access(array['admin']::text[]));
create policy admin_contracts on public.client_contracts for select to authenticated using(public.has_staff_access(array['admin']::text[]));
-- Contract prices/terms are financial information, not automatically visible to every project viewer.
create policy client_visible_contracts on public.client_contracts for select to authenticated using(client_visible and status<>'draft' and public.has_finance_access(organization_id));

create function public.save_crm_client(p_organization_id uuid,p_name text,p_legal_name text,p_registration text,p_country text,p_website text,p_industry text,p_status text,p_notes text,p_revision integer)
returns uuid language plpgsql security definer set search_path='' as $$
declare org uuid; current_revision integer;
begin
 if not public.has_staff_access() then raise exception 'Forbidden' using errcode='42501'; end if;
 if p_name is null or char_length(btrim(p_name)) not between 2 and 160 then raise exception 'Invalid name' using errcode='22023'; end if;
 if p_organization_id is null then
  insert into public.organizations(name) values(btrim(p_name)) returning id into org;
 else
  org:=p_organization_id;
  perform 1 from public.organizations where id=org for update;
  if not found then raise exception 'Client not found' using errcode='P0002'; end if;
  select revision into current_revision from public.client_profiles where organization_id=org;
  if p_revision is null or coalesce(current_revision,0)<>p_revision then raise exception 'Stale client revision' using errcode='40001'; end if;
  update public.organizations set name=btrim(p_name) where id=org;
 end if;
 insert into public.client_profiles(organization_id,legal_name,registration_number,country,website,industry,status,internal_notes)
 values(org,btrim(p_legal_name),nullif(btrim(p_registration),''),p_country,nullif(btrim(p_website),''),btrim(p_industry),p_status,btrim(p_notes))
 on conflict(organization_id) do update set legal_name=excluded.legal_name,registration_number=excluded.registration_number,country=excluded.country,website=excluded.website,industry=excluded.industry,status=excluded.status,internal_notes=excluded.internal_notes,revision=client_profiles.revision+1,updated_at=now();
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'crm_profile',org,case when p_organization_id is null then 'INSERT' else 'UPDATE' end,jsonb_build_object('status',p_status));
 return org;
end;
$$;
create function public.save_crm_contact(p_organization_id uuid,p_contact_id uuid,p_name text,p_title text,p_phone text,p_email text,p_kind text)
returns uuid language plpgsql security definer set search_path='' as $$
declare result uuid;
begin
 if not public.has_staff_access() then raise exception 'Forbidden' using errcode='42501'; end if;
 if p_name is null or char_length(btrim(p_name)) not between 1 and 100 then raise exception 'Invalid contact' using errcode='22023'; end if;
 if p_contact_id is null then
  insert into public.crm_contacts(organization_id,name,title,phone_e164,email,contact_kind) values(p_organization_id,btrim(p_name),btrim(p_title),nullif(p_phone,''),nullif(p_email,''),p_kind) returning id into result;
 else
  update public.crm_contacts set name=btrim(p_name),title=btrim(p_title),phone_e164=nullif(p_phone,''),email=nullif(p_email,''),contact_kind=p_kind where id=p_contact_id and organization_id=p_organization_id returning id into result;
  if result is null then raise exception 'Contact not found' using errcode='P0002'; end if;
  -- A changed contact identity invalidates its unclaimed authorization.
  update public.customer_invites set status='revoked' where contact_id=result and status='pending' and phone_e164 is distinct from nullif(p_phone,'');
 end if;
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'crm_contact',result,case when p_contact_id is null then 'INSERT' else 'UPDATE' end,jsonb_build_object('organization_id',p_organization_id));
 return result;
end;
$$;
create function public.invite_crm_contact(p_organization_id uuid,p_contact_id uuid,p_business_role text,p_finance_role text,p_evidence text)
returns uuid language plpgsql security definer set search_path='' as $$
declare contact public.crm_contacts%rowtype; result uuid;
begin
 if not public.has_staff_access(array['admin']::text[]) then raise exception 'Forbidden' using errcode='42501'; end if;
 perform 1 from public.organizations where id=p_organization_id for update;
 if not exists(select 1 from public.client_profiles where organization_id=p_organization_id and status<>'closed') then raise exception 'Complete an open client profile first' using errcode='22023'; end if;
 select * into contact from public.crm_contacts where id=p_contact_id and organization_id=p_organization_id for update;
 if not found or contact.archived or nullif(btrim(contact.name),'') is null or contact.phone_e164 is null or contact.phone_e164 !~ '^\+861[3-9][0-9]{9}$' then raise exception 'Mainland contact required' using errcode='22023'; end if;
 if p_business_role not in ('viewer','admin') or p_finance_role not in ('none','viewer','manager') then raise exception 'Invalid access' using errcode='22023'; end if;
 update public.customer_invites set status='revoked' where organization_id=p_organization_id and phone_e164=contact.phone_e164 and status='pending';
 insert into public.customer_invites(organization_id,contact_id,phone_e164,business_role,finance_role,evidence_reference,created_by,expires_at)
 values(p_organization_id,p_contact_id,contact.phone_e164,p_business_role,p_finance_role,btrim(p_evidence),auth.uid(),now()+interval '7 days') returning id into result;
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'customer_invite',result,'INSERT',jsonb_build_object('organization_id',p_organization_id,'business_role',p_business_role,'finance_role',p_finance_role));
 return result;
end;
$$;
create function public.claim_crm_invites() returns integer language plpgsql security definer set search_path='' as $$
declare verified_phone text; invitation public.customer_invites%rowtype; claimed integer:=0;
begin
 if auth.uid() is null or exists(select 1 from public.staff_members where user_id=auth.uid()) then return 0; end if;
 select '+'||ltrim(phone,'+') into verified_phone from auth.users where id=auth.uid() and phone_confirmed_at is not null and deleted_at is null and (banned_until is null or banned_until<=now());
 if verified_phone is null then return 0; end if;
 if (select count(*) from auth.users where phone in (verified_phone,ltrim(verified_phone,'+')) and phone_confirmed_at is not null and deleted_at is null)<>1 then return 0; end if;
 for invitation in select * from public.customer_invites where phone_e164=verified_phone and status='pending' and expires_at>now() order by organization_id for update loop
  if not exists(select 1 from public.staff_members where user_id=invitation.created_by and active and role='admin') then continue; end if;
  if not exists(select 1 from public.client_profiles where organization_id=invitation.organization_id and status<>'closed') then continue; end if;
  if not exists(select 1 from public.crm_contacts where id=invitation.contact_id and organization_id=invitation.organization_id and not archived and phone_e164=verified_phone) then continue; end if;
  insert into public.memberships(organization_id,user_id,role) values(invitation.organization_id,auth.uid(),invitation.business_role)
  on conflict(organization_id,user_id) do update set role=excluded.role;
  if invitation.finance_role='none' then delete from public.finance_access where organization_id=invitation.organization_id and user_id=auth.uid();
  else insert into public.finance_access(organization_id,user_id,role) values(invitation.organization_id,auth.uid(),invitation.finance_role) on conflict(organization_id,user_id) do update set role=excluded.role; end if;
  update public.customer_invites set status='accepted',accepted_by=auth.uid(),accepted_at=now() where id=invitation.id;
  insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'customer_invite_claim',invitation.id,'UPDATE',jsonb_build_object('organization_id',invitation.organization_id,'business_role',invitation.business_role,'finance_role',invitation.finance_role));
  claimed:=claimed+1;
 end loop;
 return claimed;
end;
$$;
create function public.revoke_crm_access(p_organization_id uuid,p_user_id uuid,p_invite_id uuid) returns void language plpgsql security definer set search_path='' as $$
begin
 if not public.has_staff_access(array['admin']::text[]) then raise exception 'Forbidden' using errcode='42501'; end if;
 if p_invite_id is not null then update public.customer_invites set status='revoked' where id=p_invite_id and organization_id=p_organization_id and status='pending'; end if;
 if p_user_id is not null then
  update public.customer_invites set status='revoked' where organization_id=p_organization_id and (accepted_by=p_user_id or contact_id in(select contact_id from public.customer_invites where organization_id=p_organization_id and accepted_by=p_user_id));
  delete from public.memberships where organization_id=p_organization_id and user_id=p_user_id;
 end if;
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'crm_access',p_organization_id,'UPDATE',jsonb_build_object('target_user_id',p_user_id,'invitation_id',p_invite_id,'action','revoke'));
end;
$$;
create function public.set_crm_finance_access(p_organization_id uuid,p_user_id uuid,p_role text) returns void language plpgsql security definer set search_path='' as $$
begin
 if not public.has_staff_access(array['admin']::text[]) then raise exception 'Forbidden' using errcode='42501'; end if;
 if p_role is null or p_role not in ('none','viewer','manager') or not exists(select 1 from public.memberships where organization_id=p_organization_id and user_id=p_user_id) or exists(select 1 from public.staff_members where user_id=p_user_id) then raise exception 'Invalid member' using errcode='22023'; end if;
 if p_role='none' then delete from public.finance_access where organization_id=p_organization_id and user_id=p_user_id;
 else insert into public.finance_access(organization_id,user_id,role) values(p_organization_id,p_user_id,p_role) on conflict(organization_id,user_id) do update set role=excluded.role; end if;
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'finance_access',p_organization_id,'UPDATE',jsonb_build_object('target_user_id',p_user_id,'role',p_role));
end;
$$;
create function public.invalidate_pending_crm_access() returns trigger language plpgsql security definer set search_path='' as $$
declare current_phone text;
begin
 select '+'||ltrim(phone,'+') into current_phone from auth.users where id=OLD.user_id;
 update public.customer_invites set status='revoked' where organization_id=OLD.organization_id and status='pending' and
 (phone_e164=current_phone or contact_id in(select contact_id from public.customer_invites where organization_id=OLD.organization_id and accepted_by=OLD.user_id));
 if TG_OP='DELETE' then return OLD; end if;
 return NEW;
end;
$$;
revoke all on function public.invalidate_pending_crm_access() from public,anon,authenticated;
create trigger revoke_pending_membership after delete on public.memberships for each row execute function public.invalidate_pending_crm_access();
create trigger revoke_pending_finance after update or delete on public.finance_access for each row execute function public.invalidate_pending_crm_access();

create function public.create_crm_contract(p_organization_id uuid,p_title text,p_provider text,p_scope text,p_pricing text,p_refund text,p_starts date,p_ends date,p_template_body text)
returns uuid language plpgsql security definer set search_path='' as $$
declare result uuid; legal text;
begin
 if not public.has_staff_access(array['admin']::text[]) then raise exception 'Forbidden' using errcode='42501'; end if;
 select legal_name into legal from public.client_profiles where organization_id=p_organization_id;
 if not found then raise exception 'Complete legal client profile first' using errcode='22023'; end if;
 insert into public.client_contracts(organization_id,title,client_legal_name,provider_legal_name,service_scope,pricing_terms,refund_terms,starts_on,ends_on,created_by,template_body)
 values(p_organization_id,btrim(p_title),legal,btrim(p_provider),btrim(p_scope),btrim(p_pricing),btrim(p_refund),p_starts,p_ends,auth.uid(),p_template_body) returning id into result;
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'crm_contract',result,'INSERT',jsonb_build_object('organization_id',p_organization_id,'status','draft'));
 return result;
end;
$$;
create function public.update_crm_contract(p_contract_id uuid,p_status text,p_client_visible boolean,p_signature_reference text,p_signed_on date,p_expected_status text)
returns void language plpgsql security definer set search_path='' as $$
declare previous public.client_contracts%rowtype;
begin
 if not public.has_staff_access(array['admin']::text[]) then raise exception 'Forbidden' using errcode='42501'; end if;
 select * into previous from public.client_contracts where id=p_contract_id for update;
 if not found then raise exception 'Contract not found' using errcode='P0002'; end if;
 if previous.status is distinct from p_expected_status then raise exception 'Stale contract status' using errcode='40001'; end if;
 if p_status<>previous.status and not ((previous.status='draft' and p_status='sent') or (previous.status='sent' and p_status in ('signed','terminated','expired')) or (previous.status='signed' and p_status in ('terminated','expired'))) then raise exception 'Invalid contract transition' using errcode='22023'; end if;
 if p_status='signed' and (p_signed_on is null or p_signed_on>(now() at time zone 'Asia/Shanghai')::date or p_signed_on>previous.ends_on or char_length(btrim(coalesce(p_signature_reference,''))) not between 3 and 180) then raise exception 'External signature evidence required' using errcode='22023'; end if;
 update public.client_contracts set status=p_status,client_visible=p_client_visible,signature_reference=case when previous.status in ('signed','expired','terminated') then previous.signature_reference else nullif(btrim(p_signature_reference),'') end,signed_on=case when previous.status in ('signed','expired','terminated') then previous.signed_on else p_signed_on end,updated_at=now() where id=p_contract_id;
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'crm_contract',p_contract_id,'UPDATE',jsonb_build_object('organization_id',previous.organization_id,'previous_status',previous.status,'status',p_status,'client_visible',p_client_visible));
end;
$$;
create function public.protect_issued_contract() returns trigger language plpgsql set search_path='' as $$
begin
 if TG_OP='UPDATE' and NEW.status<>OLD.status and not ((OLD.status='draft' and NEW.status='sent') or (OLD.status='sent' and NEW.status in ('signed','terminated','expired')) or (OLD.status='signed' and NEW.status in ('terminated','expired'))) then raise exception 'Invalid contract transition' using errcode='22023'; end if;
 if OLD.status<>'draft' then
  if TG_OP='DELETE' then raise exception 'Issued contract is immutable' using errcode='42501'; end if;
  if (to_jsonb(OLD)-array['status','client_visible','signature_reference','signed_on','updated_at']) is distinct from (to_jsonb(NEW)-array['status','client_visible','signature_reference','signed_on','updated_at']) then raise exception 'Issued contract terms are immutable' using errcode='42501'; end if;
  if OLD.status in ('signed','expired','terminated') and (OLD.signature_reference is distinct from NEW.signature_reference or OLD.signed_on is distinct from NEW.signed_on) then raise exception 'Signature record is immutable' using errcode='42501'; end if;
 end if;
 if TG_OP='DELETE' then return OLD; end if;
 return NEW;
end;
$$;
revoke all on function public.protect_issued_contract() from public,anon,authenticated;
create trigger protect_issued_contract before update or delete on public.client_contracts for each row execute function public.protect_issued_contract();

create function public.get_my_company_profiles() returns table(id uuid,name text,legal_name text,registration_number text,country text,website text,status text)
language sql stable security definer set search_path='' as $$
 select o.id,o.name,p.legal_name,p.registration_number,p.country,p.website,p.status from public.organizations o
 join public.memberships m on m.organization_id=o.id and m.user_id=auth.uid() left join public.client_profiles p on p.organization_id=o.id;
$$;
create function public.get_crm_finance_summary(p_organization_id uuid) returns jsonb language plpgsql stable security definer set search_path='' as $$
begin
 if not public.has_staff_access(array['admin']::text[]) then raise exception 'Forbidden' using errcode='42501'; end if;
 return coalesce((select jsonb_agg(jsonb_build_object('id',w.id,'currency',w.currency,'balance_minor',coalesce((select sum(amount_minor) from public.wallet_entries e where e.wallet_id=w.id),0)::text,'pending_topups',(select count(*) from public.client_topups t where t.wallet_id=w.id and t.status='pending'))) from public.client_wallets w where w.organization_id=p_organization_id),'[]'::jsonb);
end;
$$;
create function public.open_crm_wallet(p_organization_id uuid) returns uuid language plpgsql security definer set search_path='' as $$
declare result uuid;
begin
 if not public.has_staff_access(array['admin']::text[]) then raise exception 'Forbidden' using errcode='42501'; end if;
 insert into public.client_wallets(organization_id,currency) values(p_organization_id,'CNY') on conflict(organization_id,currency) do nothing returning id into result;
 if result is not null then insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'crm_wallet',result,'INSERT',jsonb_build_object('organization_id',p_organization_id));
 else select id into result from public.client_wallets where organization_id=p_organization_id and currency='CNY'; end if;
 return result;
end;
$$;
create function public.get_crm_members(p_organization_id uuid) returns table(user_id uuid,business_role text,finance_role text,phone_hint text)
language plpgsql stable security definer set search_path='' as $$
begin
 if not public.has_staff_access(array['admin']::text[]) then raise exception 'Forbidden' using errcode='42501'; end if;
 return query select m.user_id,m.role,coalesce(f.role,'none'),case when u.phone is null then '—' else left(u.phone,5)||'****'||right(u.phone,4) end from public.memberships m left join public.finance_access f using(organization_id,user_id) join auth.users u on u.id=m.user_id where m.organization_id=p_organization_id;
end;
$$;
revoke all on function public.get_crm_members(uuid) from public,anon;
grant execute on function public.get_crm_members(uuid) to authenticated;
revoke all on function public.save_crm_client(uuid,text,text,text,text,text,text,text,text,integer),public.save_crm_contact(uuid,uuid,text,text,text,text,text),public.invite_crm_contact(uuid,uuid,text,text,text),public.claim_crm_invites(),public.revoke_crm_access(uuid,uuid,uuid),public.set_crm_finance_access(uuid,uuid,text),public.create_crm_contract(uuid,text,text,text,text,text,date,date,text),public.update_crm_contract(uuid,text,boolean,text,date,text),public.get_my_company_profiles(),public.get_crm_finance_summary(uuid),public.open_crm_wallet(uuid) from public,anon;
grant execute on function public.save_crm_client(uuid,text,text,text,text,text,text,text,text,integer),public.save_crm_contact(uuid,uuid,text,text,text,text,text),public.invite_crm_contact(uuid,uuid,text,text,text),public.claim_crm_invites(),public.revoke_crm_access(uuid,uuid,uuid),public.set_crm_finance_access(uuid,uuid,text),public.create_crm_contract(uuid,text,text,text,text,text,date,date,text),public.update_crm_contract(uuid,text,boolean,text,date,text),public.get_my_company_profiles(),public.get_crm_finance_summary(uuid),public.open_crm_wallet(uuid) to authenticated;
create function public.close_crm_pending_invites() returns trigger language plpgsql security definer set search_path='' as $$
begin
 if NEW.status='closed' then update public.customer_invites set status='revoked' where organization_id=NEW.organization_id and status='pending'; end if;
 return NEW;
end;
$$;
revoke all on function public.close_crm_pending_invites() from public,anon,authenticated;
create trigger close_crm_pending after update on public.client_profiles for each row execute function public.close_crm_pending_invites();
-- END 010_crm_clients_contracts.sql

-- START 011_three_party_operations.sql
-- Operating roles are application responsibilities, not verified legal entities or media credentials.

create table public.operating_units (
 code text primary key, label text not null, country text not null, kind text not null check(kind in ('fulfilment','market')),
 active boolean not null default true
);
insert into public.operating_units(code,label,country,kind) values('kbjm_ca','KBJM · Canada fulfilment','CA','fulfilment'),('zhidian_cn','智点未来 · China market operations','CN','market');
create table public.staff_unit_roles (
 user_id uuid not null references public.staff_members(user_id), unit_code text not null references public.operating_units(code),
 role text not null check(role in ('ad_operations','customer_service','finance_preparer','finance_reviewer')),
 active boolean not null default true, assigned_by uuid references auth.users(id), assigned_at timestamptz not null default now(),
 primary key(user_id,unit_code,role),
 check((unit_code='kbjm_ca' and role='ad_operations') or (unit_code='zhidian_cn' and role in ('customer_service','finance_preparer','finance_reviewer')))
);
create table public.client_operating_links (
 organization_id uuid primary key references public.organizations(id),
 fulfilment_unit text not null default 'kbjm_ca' references public.operating_units(code),
 market_unit text not null default 'zhidian_cn' references public.operating_units(code),
 check(fulfilment_unit='kbjm_ca' and market_unit='zhidian_cn')
);
insert into public.client_operating_links(organization_id) select id from public.organizations;
create function public.link_default_operating_units() returns trigger language plpgsql security definer set search_path='' as $$
begin insert into public.client_operating_links(organization_id) values(NEW.id); return NEW; end;
$$;
revoke all on function public.link_default_operating_units() from public,anon,authenticated;
create trigger link_operating_units after insert on public.organizations for each row execute function public.link_default_operating_units();
alter table public.operating_units enable row level security;
alter table public.staff_unit_roles enable row level security;
alter table public.client_operating_links enable row level security;
revoke all on public.operating_units,public.staff_unit_roles,public.client_operating_links from public,anon,authenticated;
grant select on public.operating_units,public.staff_unit_roles to authenticated;
grant select,insert,update,delete on public.operating_units,public.staff_unit_roles,public.client_operating_links to service_role;
create policy staff_operating_units on public.operating_units for select to authenticated using(exists(select 1 from public.staff_members where user_id=auth.uid() and active));
create policy own_operating_roles on public.staff_unit_roles for select to authenticated using(user_id=auth.uid());

create function public.has_ops_capability(p_cap text,p_org uuid default null) returns boolean language sql stable security definer set search_path='' as $$
 select coalesce(auth.jwt()->>'aal','')='aal2' and exists(select 1 from public.staff_members s where s.user_id=auth.uid() and s.active and
 (s.role='admin' or (s.role='operator' and exists(select 1 from public.staff_unit_roles r join public.operating_units u on u.code=r.unit_code
 where r.user_id=s.user_id and r.active and u.active and
 ((p_cap in ('source.read','source.submit','account.link') and r.role='ad_operations')
 or (p_cap='finance.read' and r.role in ('finance_preparer','finance_reviewer'))
 or (p_cap='finance.prepare' and r.role='finance_preparer') or (p_cap='finance.review' and r.role='finance_reviewer')
 or (p_cap='support.handle' and r.role='customer_service') or (p_cap='client.read'))
 and (p_org is null or exists(select 1 from public.client_operating_links l where l.organization_id=p_org and
 ((u.kind='fulfilment' and l.fulfilment_unit=u.code) or (u.kind='market' and l.market_unit=u.code))))))));
$$;
revoke all on function public.has_ops_capability(text,uuid) from public,anon;
grant execute on function public.has_ops_capability(text,uuid) to authenticated;
-- Compatibility for the original China CRM: unassigned or Canadian operators get no legacy CRM rights.
create or replace function public.has_staff_access(p_roles text[] default array['admin','operator']::text[]) returns boolean language sql stable security definer set search_path='' as $$
 select coalesce(auth.jwt()->>'aal','')='aal2' and exists(select 1 from public.staff_members s where s.user_id=auth.uid() and s.active and s.role=any(p_roles)
 and (s.role='admin' or exists(select 1 from public.staff_unit_roles r join public.operating_units u on u.code=r.unit_code where r.user_id=s.user_id and r.active and u.active and r.unit_code='zhidian_cn' and r.role='customer_service')));
$$;
create policy ops_organizations on public.organizations for select to authenticated using(public.has_ops_capability('client.read',id));
create policy canada_accounts on public.ad_accounts for select to authenticated using(public.has_ops_capability('source.read',organization_id));
create policy finance_accounts on public.ad_accounts for select to authenticated using(public.has_ops_capability('finance.read',organization_id));
create policy ops_finance_wallets on public.client_wallets for select to authenticated using(public.has_ops_capability('finance.read',organization_id));
create policy ops_finance_entries on public.wallet_entries for select to authenticated using(public.has_ops_capability('finance.read',organization_id));
create policy ops_finance_topups on public.client_topups for select to authenticated using(public.has_ops_capability('finance.read',organization_id));
create policy ops_finance_reports on public.monthly_ad_reports for select to authenticated using(public.has_ops_capability('finance.read',organization_id));
create policy ops_finance_contracts on public.client_contracts for select to authenticated using(public.has_ops_capability('finance.read',organization_id));
create policy finance_rate_sources on public.billing_fx_quotes for select to authenticated using(public.has_ops_capability('finance.read'));

create function public.get_ops_context() returns jsonb language sql stable security definer set search_path='' as $$
 select jsonb_build_object('owner',public.has_staff_access(array['admin']::text[]),'roles',coalesce((select jsonb_agg(jsonb_build_object('unit',r.unit_code,'role',r.role)) from public.staff_unit_roles r join public.staff_members s on s.user_id=r.user_id join public.operating_units u on u.code=r.unit_code where r.user_id=auth.uid() and r.active and s.active and u.active and coalesce(auth.jwt()->>'aal','')='aal2'),'[]'::jsonb),
 'canSource',public.has_ops_capability('source.submit'),'canPrepare',public.has_ops_capability('finance.prepare'),'canReview',public.has_ops_capability('finance.review'),'canSupport',public.has_ops_capability('support.handle'));
$$;
create function public.assign_operating_role(p_user uuid,p_unit text,p_role text,p_active boolean) returns void language plpgsql security definer set search_path='' as $$
begin
 if not public.has_staff_access(array['admin']::text[]) then raise exception 'Forbidden' using errcode='42501'; end if;
 if not exists(select 1 from public.staff_members where user_id=p_user and active and role='operator') then raise exception 'Existing active staff operator required' using errcode='22023'; end if;
 insert into public.staff_unit_roles(user_id,unit_code,role,active,assigned_by) values(p_user,p_unit,p_role,p_active,auth.uid()) on conflict(user_id,unit_code,role) do update set active=excluded.active,assigned_by=auth.uid(),assigned_at=now();
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'operating_role',p_user,'UPDATE',jsonb_build_object('unit',p_unit,'role',p_role,'active',p_active));
end;
$$;
create function public.list_operating_staff() returns jsonb language plpgsql stable security definer set search_path='' as $$
begin
 if not public.has_staff_access(array['admin']::text[]) then raise exception 'Forbidden' using errcode='42501'; end if;
 return coalesce((select jsonb_agg(jsonb_build_object('user_id',s.user_id,'role',s.role,'active',s.active,'assignments',coalesce((select jsonb_agg(jsonb_build_object('unit',r.unit_code,'role',r.role,'active',r.active)) from public.staff_unit_roles r where r.user_id=s.user_id),'[]'::jsonb))) from public.staff_members s),'[]'::jsonb);
end;
$$;
create function public.ops_link_account(p_org uuid,p_external_id text,p_label text) returns uuid language plpgsql security definer set search_path='' as $$
declare result uuid;
begin
 if not public.has_ops_capability('account.link',p_org) then raise exception 'Forbidden' using errcode='42501'; end if;
 if char_length(btrim(p_external_id)) not between 1 and 160 or p_external_id !~ '^[a-zA-Z0-9._:-]+$' then raise exception 'Invalid account identity' using errcode='22023'; end if;
 insert into public.ad_accounts(organization_id,platform,external_id,label) values(p_org,'openai_ads',p_external_id,btrim(p_label)) returning id into result;
 return result;
end;
$$;
create table public.ops_source_packets (
 id uuid primary key default gen_random_uuid(), organization_id uuid not null references public.organizations(id),
 ad_account_id uuid not null, period date not null check(extract(day from period)=1), version integer not null,
 source_currency text not null check(source_currency in ('CAD','USD')), source_timezone text not null check(char_length(source_timezone) between 1 and 80), source_language text not null check(source_language in ('en','zh','other')),
 source_amount_minor bigint not null check(source_amount_minor between 0 and 9999999999),
 source_reference text not null check(char_length(btrim(source_reference)) between 3 and 180),
 source_sha256 text check(source_sha256 is null or source_sha256 ~ '^[0-9a-f]{64}$'),
 status text not null default 'submitted' check(status in ('submitted','needs_correction','under_review','ready_for_publication','superseded')),
 source_feedback text not null default '' check(char_length(source_feedback)<=1000),
 submitted_by uuid not null references auth.users(id), submitted_at timestamptz not null default now(),
 foreign key(ad_account_id,organization_id) references public.ad_accounts(id,organization_id), unique(ad_account_id,period,version)
);
create table public.ops_reconciliations (
 id uuid primary key default gen_random_uuid(), packet_id uuid not null references public.ops_source_packets(id), revision integer not null,
 fx_quote_id uuid not null references public.billing_fx_quotes(id), settlement_date date not null,
 ad_spend_cny_minor bigint not null check(ad_spend_cny_minor between 0 and 9999999999),
 fee_minor bigint not null check(fee_minor between 0 and 9999999999), fee_basis_points integer not null check(fee_basis_points between 0 and 10000),
 fee_agreement_reference text check(char_length(fee_agreement_reference)<=180),
 status text not null default 'pending' check(status in ('pending','approved','rejected','superseded')),
 prepared_by uuid not null references auth.users(id), prepared_at timestamptz not null default now(),
 reviewed_by uuid references auth.users(id), reviewed_at timestamptz, review_note text check(char_length(review_note)<=1000),
 check(reviewed_by is null or reviewed_by<>prepared_by), unique(packet_id,revision)
);
alter table public.ops_source_packets enable row level security;
alter table public.ops_reconciliations enable row level security;
revoke all on public.ops_source_packets,public.ops_reconciliations from public,anon,authenticated;
grant select(id,organization_id,ad_account_id,period,version,source_currency,source_timezone,source_language,source_amount_minor,source_reference,source_sha256,status,source_feedback,submitted_at) on public.ops_source_packets to authenticated;
grant select(id,packet_id,revision,fx_quote_id,settlement_date,ad_spend_cny_minor,fee_minor,fee_basis_points,fee_agreement_reference,status,prepared_by,prepared_at,reviewed_at,review_note) on public.ops_reconciliations to authenticated;
grant select,insert,update on public.ops_source_packets,public.ops_reconciliations to service_role;
create policy source_handoff_read on public.ops_source_packets for select to authenticated using(public.has_ops_capability('source.read',organization_id) or public.has_ops_capability('finance.read',organization_id));
create policy finance_handoff_read on public.ops_reconciliations for select to authenticated using(exists(select 1 from public.ops_source_packets p where p.id=packet_id and public.has_ops_capability('finance.read',p.organization_id)));
create index ops_packet_org_date on public.ops_source_packets(organization_id,period desc);
create function public.submit_ops_source(p_org uuid,p_account uuid,p_period date,p_currency text,p_amount bigint,p_reference text,p_hash text,p_timezone text,p_language text) returns uuid language plpgsql security definer set search_path='' as $$
declare next_version integer; result uuid;
begin
 if not public.has_ops_capability('source.submit',p_org) then raise exception 'Forbidden' using errcode='42501'; end if;
 perform 1 from public.ad_accounts where id=p_account and organization_id=p_org for update;
 if not found then raise exception 'Account ownership mismatch' using errcode='22023'; end if;
 if not exists(select 1 from pg_catalog.pg_timezone_names where name=p_timezone) then raise exception 'Invalid source timezone' using errcode='22023'; end if;
 select coalesce(max(version),0)+1 into next_version from public.ops_source_packets where ad_account_id=p_account and period=p_period;
 if next_version>100 then raise exception 'Revision limit' using errcode='54000'; end if;
 insert into public.ops_source_packets(organization_id,ad_account_id,period,version,source_currency,source_timezone,source_language,source_amount_minor,source_reference,source_sha256,submitted_by) values(p_org,p_account,p_period,next_version,p_currency,p_timezone,p_language,p_amount,btrim(p_reference),nullif(p_hash,''),auth.uid()) returning id into result;
 update public.ops_reconciliations set status='superseded',reviewed_at=now(),review_note='Source superseded by a newer revision' where status='pending' and packet_id in(select id from public.ops_source_packets where ad_account_id=p_account and period=p_period and version<next_version);
 update public.ops_source_packets set status='superseded' where ad_account_id=p_account and period=p_period and version<next_version;
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'ops_source',result,'INSERT',jsonb_build_object('organization_id',p_org,'version',next_version));
 return result;
end;
$$;
create function public.return_ops_source(p_packet uuid,p_reason text) returns void language plpgsql security definer set search_path='' as $$
declare packet public.ops_source_packets%rowtype;
begin
 select * into packet from public.ops_source_packets where id=p_packet for update;
 if not found or not public.has_ops_capability('finance.read',packet.organization_id) then raise exception 'Forbidden' using errcode='42501'; end if;
 if packet.status not in ('submitted','needs_correction') then raise exception 'Source already under financial review' using errcode='40001'; end if;
 if p_reason is null or char_length(btrim(p_reason)) not between 3 and 1000 then raise exception 'Source feedback required' using errcode='22023'; end if;
 update public.ops_source_packets set status='needs_correction',source_feedback=btrim(p_reason) where id=p_packet;
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'ops_source',p_packet,'UPDATE',jsonb_build_object('status','needs_correction'));
end;
$$;
create function public.prepare_ops_reconciliation(p_packet uuid,p_quote uuid,p_fee_bps integer,p_fee_reference text) returns uuid language plpgsql security definer set search_path='' as $$
declare packet public.ops_source_packets%rowtype; quote public.billing_fx_quotes%rowtype; result uuid; next_revision integer; converted numeric;
begin
 select * into packet from public.ops_source_packets where id=p_packet;
 if not found or not public.has_ops_capability('finance.prepare',packet.organization_id) then raise exception 'Forbidden' using errcode='42501'; end if;
 perform 1 from public.ad_accounts where id=packet.ad_account_id for update;
 select * into packet from public.ops_source_packets where id=p_packet for update;
 if exists(select 1 from public.ops_source_packets where ad_account_id=packet.ad_account_id and period=packet.period and version>packet.version) or packet.status not in ('submitted','under_review') then raise exception 'Stale or returned source' using errcode='40001'; end if;
 if packet.source_currency<>'CAD' then raise exception 'Verified CAD to CNY adapter required' using errcode='22023'; end if;
 select * into quote from public.billing_fx_quotes where id=p_quote;
 if not found or quote.is_demo or quote.value_date<>(now() at time zone 'Asia/Shanghai')::date or (quote.quoted_at at time zone 'Asia/Shanghai')::date<>quote.value_date or quote.quoted_at>now() then raise exception 'Current verified quote required' using errcode='22023'; end if;
 if p_fee_bps is null or p_fee_bps not between 0 and 10000 or (p_fee_bps>0 and char_length(btrim(coalesce(p_fee_reference,'')))<3) then raise exception 'Agreed fee evidence required' using errcode='22023'; end if;
 if exists(select 1 from public.ops_reconciliations where packet_id=p_packet and status in ('pending','approved')) then raise exception 'Financial review already exists' using errcode='40001'; end if;
 select coalesce(max(revision),0)+1 into next_revision from public.ops_reconciliations where packet_id=p_packet;
 converted:=round(packet.source_amount_minor::numeric*quote.cad_cny_rate::numeric,0);
 insert into public.ops_reconciliations(packet_id,revision,fx_quote_id,settlement_date,ad_spend_cny_minor,fee_minor,fee_basis_points,fee_agreement_reference,prepared_by) values(p_packet,next_revision,p_quote,quote.value_date,converted,round(converted*p_fee_bps/10000,0),p_fee_bps,nullif(btrim(p_fee_reference),''),auth.uid()) returning id into result;
 update public.ops_source_packets set status='under_review' where id=p_packet;
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'ops_reconciliation',result,'INSERT',jsonb_build_object('packet_id',p_packet,'revision',next_revision));
 return result;
end;
$$;
create function public.review_ops_reconciliation(p_id uuid,p_decision text,p_note text) returns void language plpgsql security definer set search_path='' as $$
declare reconciliation public.ops_reconciliations%rowtype; packet public.ops_source_packets%rowtype;
begin
 select * into reconciliation from public.ops_reconciliations where id=p_id;
 select * into packet from public.ops_source_packets where id=reconciliation.packet_id;
 if reconciliation.id is null or not public.has_ops_capability('finance.review',packet.organization_id) then raise exception 'Forbidden' using errcode='42501'; end if;
 perform 1 from public.ad_accounts where id=packet.ad_account_id for update;
 select * into reconciliation from public.ops_reconciliations where id=p_id for update;
 if reconciliation.status<>'pending' or exists(select 1 from public.ops_source_packets where ad_account_id=packet.ad_account_id and period=packet.period and version>packet.version) then raise exception 'Stale review' using errcode='40001'; end if;
 if reconciliation.prepared_by=auth.uid() then raise exception 'Independent reviewer required' using errcode='42501'; end if;
 if p_decision is null or p_decision not in ('approved','rejected') or p_note is null or char_length(btrim(p_note)) not between 3 and 1000 then raise exception 'Review decision and note required' using errcode='22023'; end if;
 if p_decision='approved' and reconciliation.settlement_date<>(now() at time zone 'Asia/Shanghai')::date then raise exception 'Quote expired; prepare a fresh revision' using errcode='22023'; end if;
 update public.ops_reconciliations set status=p_decision,reviewed_by=auth.uid(),reviewed_at=now(),review_note=btrim(p_note) where id=p_id;
 update public.ops_source_packets set status=case when p_decision='approved' then 'ready_for_publication' else 'submitted' end where id=packet.id;
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'ops_reconciliation',p_id,'UPDATE',jsonb_build_object('status',p_decision));
 -- No wallet debit, client report publication, bank payment or advertising API call occurs here.
end;
$$;
create function public.protect_ops_packet() returns trigger language plpgsql set search_path='' as $$
begin
 if TG_OP='DELETE' or (to_jsonb(OLD)-array['status','source_feedback']) is distinct from (to_jsonb(NEW)-array['status','source_feedback']) then raise exception 'Source versions are immutable' using errcode='42501'; end if;
 return NEW;
end;
$$;
create function public.protect_ops_reconciliation() returns trigger language plpgsql set search_path='' as $$
begin
 if TG_OP='DELETE' or OLD.status<>'pending' or NEW.status not in ('approved','rejected','superseded') or (to_jsonb(OLD)-array['status','reviewed_by','reviewed_at','review_note']) is distinct from (to_jsonb(NEW)-array['status','reviewed_by','reviewed_at','review_note']) then raise exception 'Reconciliation revisions are immutable' using errcode='42501'; end if;
 return NEW;
end;
$$;
revoke all on function public.protect_ops_packet(),public.protect_ops_reconciliation() from public,anon,authenticated;
create trigger immutable_ops_source before update or delete on public.ops_source_packets for each row execute function public.protect_ops_packet();
create trigger immutable_ops_reconciliation before update or delete on public.ops_reconciliations for each row execute function public.protect_ops_reconciliation();

create table public.service_requests (
 id uuid primary key default gen_random_uuid(),organization_id uuid not null references public.organizations(id),
 category text not null check(category in ('account','report','billing','other')),
 subject text not null check(char_length(btrim(subject)) between 3 and 160),
 status text not null default 'open' check(status in ('open','in_progress','resolved')),
 created_by uuid not null references auth.users(id),created_at timestamptz not null default now(),updated_at timestamptz not null default now()
);
create table public.service_request_messages (
 id uuid primary key default gen_random_uuid(),request_id uuid not null references public.service_requests(id),
 body text not null check(char_length(btrim(body)) between 3 and 1500),
 author_id uuid not null references auth.users(id),author_role text not null check(author_role in ('client','staff')),
 created_at timestamptz not null default now()
);
alter table public.service_requests enable row level security;
alter table public.service_request_messages enable row level security;
revoke all on public.service_requests,public.service_request_messages from public,anon,authenticated;
grant select(id,organization_id,category,subject,status,created_at,updated_at) on public.service_requests to authenticated;
grant select(id,request_id,body,author_role,created_at) on public.service_request_messages to authenticated;
grant select,insert,update on public.service_requests,public.service_request_messages to service_role;
create index service_request_org_date on public.service_requests(organization_id,updated_at desc);
create index service_messages_request on public.service_request_messages(request_id,created_at);
create function public.can_read_service_request(p_org uuid,p_category text) returns boolean language sql stable security definer set search_path='' as $$
 select (case when p_category='billing' then public.has_ops_capability('finance.read',p_org) else public.has_ops_capability('support.handle',p_org) end)
 or (not exists(select 1 from public.staff_members where user_id=auth.uid()) and exists(select 1 from public.memberships where organization_id=p_org and user_id=auth.uid()) and (p_category<>'billing' or public.has_finance_access(p_org)));
$$;
revoke all on function public.can_read_service_request(uuid,text) from public,anon;
grant execute on function public.can_read_service_request(uuid,text) to authenticated;
create policy scoped_service_requests on public.service_requests for select to authenticated using(public.can_read_service_request(organization_id,category));
create policy scoped_service_messages on public.service_request_messages for select to authenticated using(exists(select 1 from public.service_requests r where r.id=request_id));
create function public.create_service_request(p_org uuid,p_category text,p_subject text,p_body text) returns uuid language plpgsql security definer set search_path='' as $$
declare result uuid;
begin
 if auth.uid() is null or exists(select 1 from public.staff_members where user_id=auth.uid()) or not public.can_read_service_request(p_org,p_category) then raise exception 'Forbidden' using errcode='42501'; end if;
 perform 1 from public.organizations where id=p_org for update;
 if (select count(*) from public.service_requests where organization_id=p_org and status<>'resolved')>=20 then raise exception 'Open request limit' using errcode='54000'; end if;
 insert into public.service_requests(organization_id,category,subject,created_by) values(p_org,p_category,btrim(p_subject),auth.uid()) returning id into result;
 insert into public.service_request_messages(request_id,body,author_id,author_role) values(result,btrim(p_body),auth.uid(),'client');
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'service_request',result,'INSERT',jsonb_build_object('organization_id',p_org,'category',p_category));
 return result;
end;
$$;
create function public.reply_service_request(p_id uuid,p_body text,p_status text) returns void language plpgsql security definer set search_path='' as $$
declare request public.service_requests%rowtype; staff boolean;
begin
 select * into request from public.service_requests where id=p_id for update;
 if not found or not public.can_read_service_request(request.organization_id,request.category) then raise exception 'Forbidden' using errcode='42501'; end if;
 if (select count(*) from public.service_request_messages where request_id=p_id)>=200 then raise exception 'Message limit' using errcode='54000'; end if;
 staff:=exists(select 1 from public.staff_members where user_id=auth.uid());
 insert into public.service_request_messages(request_id,body,author_id,author_role) values(p_id,btrim(p_body),auth.uid(),case when staff then 'staff' else 'client' end);
 update public.service_requests set status=case when staff then p_status when status='resolved' then 'open' else status end,updated_at=now() where id=p_id;
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'service_request',p_id,'UPDATE',jsonb_build_object('status',case when staff then p_status else 'client_reply' end));
end;
$$;
create function public.get_ops_wallet_summary(p_org uuid) returns jsonb language plpgsql stable security definer set search_path='' as $$
begin
 if not public.has_ops_capability('finance.read',p_org) then raise exception 'Forbidden' using errcode='42501'; end if;
 return coalesce((select jsonb_agg(jsonb_build_object('id',w.id,'currency',w.currency,'balance_minor',coalesce((select sum(e.amount_minor) from public.wallet_entries e where e.wallet_id=w.id),0)::text,'pending_topups',(select count(*) from public.client_topups t where t.wallet_id=w.id and t.status='pending'))) from public.client_wallets w where w.organization_id=p_org),'[]'::jsonb);
end;
$$;
revoke all on function public.get_ops_wallet_summary(uuid) from public,anon;
grant execute on function public.get_ops_wallet_summary(uuid) to authenticated;
revoke all on function public.get_ops_context(),public.assign_operating_role(uuid,text,text,boolean),public.list_operating_staff(),public.ops_link_account(uuid,text,text),public.submit_ops_source(uuid,uuid,date,text,bigint,text,text,text,text),public.return_ops_source(uuid,text),public.prepare_ops_reconciliation(uuid,uuid,integer,text),public.review_ops_reconciliation(uuid,text,text),public.create_service_request(uuid,text,text,text),public.reply_service_request(uuid,text,text) from public,anon;
grant execute on function public.get_ops_context(),public.assign_operating_role(uuid,text,text,boolean),public.list_operating_staff(),public.ops_link_account(uuid,text,text),public.submit_ops_source(uuid,uuid,date,text,bigint,text,text,text,text),public.return_ops_source(uuid,text),public.prepare_ops_reconciliation(uuid,uuid,integer,text),public.review_ops_reconciliation(uuid,text,text),public.create_service_request(uuid,text,text,text),public.reply_service_request(uuid,text,text) to authenticated;
-- END 011_three_party_operations.sql

-- START 012_manual_bank_collections.sql
-- Phase 1: verified bank receipts, independent approval and atomic CNY ledger posting.
-- No bank API, online payment, cash transfer or synthetic receipt is executed.

create table public.collection_accounts (
 id uuid primary key default gen_random_uuid(), legal_name text not null check(char_length(btrim(legal_name)) between 2 and 180),
 bank_name text not null check(char_length(btrim(bank_name)) between 2 and 180),
 account_number text not null check(account_number ~ '^[0-9A-Za-z -]{6,50}$'),
 currency text not null default 'CNY' check(currency='CNY'),
 verification_reference text not null check(char_length(btrim(verification_reference)) between 3 and 180),
 active boolean not null default true, created_by uuid not null references auth.users(id), created_at timestamptz not null default now(),
 unique(bank_name,account_number)
);
create table public.wallet_collection_accounts (
 wallet_id uuid primary key references public.client_wallets(id), collection_account_id uuid not null references public.collection_accounts(id),
 agreement_reference text not null check(char_length(btrim(agreement_reference)) between 3 and 180), assigned_by uuid not null references auth.users(id), assigned_at timestamptz not null default now()
);
create table public.bank_receipts (
 id uuid primary key default gen_random_uuid(), wallet_id uuid not null, organization_id uuid not null, currency text not null default 'CNY' check(currency='CNY'),
 collection_account_id uuid not null references public.collection_accounts(id), topup_id uuid references public.client_topups(id),
 amount_minor bigint not null check(amount_minor between 1 and 9999999999), payer_name text not null check(char_length(btrim(payer_name)) between 2 and 180),
 bank_reference text not null check(char_length(btrim(bank_reference)) between 3 and 120),
 bank_reference_normalized text generated always as (upper(regexp_replace(bank_reference,'[[:space:]]','','g'))) stored, booked_date date not null,
 evidence_reference text not null check(char_length(btrim(evidence_reference)) between 3 and 180),
 status text not null default 'pending' check(status in ('pending','credited','rejected')),
 prepared_by uuid not null references auth.users(id), prepared_at timestamptz not null default now(),
 reviewed_by uuid references auth.users(id), reviewed_at timestamptz, review_note text,
 foreign key(wallet_id,organization_id,currency) references public.client_wallets(id,organization_id,currency),
 check(reviewed_by is null or reviewed_by<>prepared_by)
);
create unique index one_active_bank_transaction on public.bank_receipts(collection_account_id,bank_reference_normalized) where status<>'rejected';
create unique index one_receipt_per_topup on public.bank_receipts(topup_id) where topup_id is not null and status<>'rejected';
alter table public.collection_accounts enable row level security;
alter table public.wallet_collection_accounts enable row level security;
alter table public.bank_receipts enable row level security;
revoke all on public.collection_accounts,public.wallet_collection_accounts,public.bank_receipts from public,anon,authenticated;
grant select on public.collection_accounts,public.wallet_collection_accounts to authenticated;
grant select(id,wallet_id,organization_id,currency,collection_account_id,topup_id,amount_minor,payer_name,bank_reference,booked_date,evidence_reference,status,prepared_by,prepared_at,reviewed_at,review_note) on public.bank_receipts to authenticated;
grant select,insert,update on public.collection_accounts,public.wallet_collection_accounts,public.bank_receipts to service_role;
create policy finance_collection_accounts on public.collection_accounts for select to authenticated using(public.has_ops_capability('finance.read'));
create policy finance_collection_links on public.wallet_collection_accounts for select to authenticated using(exists(select 1 from public.client_wallets w where w.id=wallet_id and public.has_ops_capability('finance.read',w.organization_id)));
create policy finance_bank_receipts on public.bank_receipts for select to authenticated using(public.has_ops_capability('finance.read',organization_id));
create function public.create_collection_account(p_legal text,p_bank text,p_number text,p_evidence text) returns uuid language plpgsql security definer set search_path='' as $$
declare result uuid;
begin
 if not public.has_staff_access(array['admin']::text[]) then raise exception 'Forbidden' using errcode='42501'; end if;
 insert into public.collection_accounts(legal_name,bank_name,account_number,verification_reference,created_by) values(btrim(p_legal),btrim(p_bank),btrim(p_number),btrim(p_evidence),auth.uid()) returning id into result;
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'collection_account',result,'INSERT','{"verified_manually":true}'::jsonb);
 return result;
end;
$$;
create function public.assign_collection_account(p_wallet uuid,p_account uuid,p_agreement text) returns void language plpgsql security definer set search_path='' as $$
begin
 if not public.has_staff_access(array['admin']::text[]) then raise exception 'Forbidden' using errcode='42501'; end if;
 if not exists(select 1 from public.client_wallets where id=p_wallet and currency='CNY') or not exists(select 1 from public.collection_accounts where id=p_account and active) then raise exception 'Active CNY collection account required' using errcode='22023'; end if;
 insert into public.wallet_collection_accounts(wallet_id,collection_account_id,agreement_reference,assigned_by) values(p_wallet,p_account,btrim(p_agreement),auth.uid()) on conflict(wallet_id) do update set collection_account_id=excluded.collection_account_id,agreement_reference=excluded.agreement_reference,assigned_by=auth.uid(),assigned_at=now();
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'wallet_collection',p_wallet,'UPDATE',jsonb_build_object('account_id',p_account));
end;
$$;
create function public.set_collection_account_active(p_account uuid,p_active boolean) returns void language plpgsql security definer set search_path='' as $$
begin
 if not public.has_staff_access(array['admin']::text[]) then raise exception 'Forbidden' using errcode='42501'; end if;
 if p_active is null then raise exception 'Status required' using errcode='22023'; end if;
 update public.collection_accounts set active=p_active where id=p_account;
 if not found then raise exception 'Account unavailable' using errcode='22023'; end if;
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'collection_account',p_account,'UPDATE',jsonb_build_object('active',p_active));
end;
$$;
create function public.get_collection_instructions(p_wallet uuid) returns table(legal_name text,bank_name text,account_number text,currency text,agreement_reference text) language sql stable security definer set search_path='' as $$
 select a.legal_name,a.bank_name,a.account_number,a.currency,l.agreement_reference from public.wallet_collection_accounts l join public.collection_accounts a on a.id=l.collection_account_id join public.client_wallets w on w.id=l.wallet_id where w.id=p_wallet and a.active and public.has_finance_access(w.organization_id);
$$;
create function public.prepare_bank_receipt(p_wallet uuid,p_topup uuid,p_amount bigint,p_payer text,p_bank_reference text,p_booked date,p_evidence text) returns uuid language plpgsql security definer set search_path='' as $$
declare w public.client_wallets%rowtype; account uuid; result uuid;
begin
 select * into w from public.client_wallets where id=p_wallet for update;
 if not found or not public.has_ops_capability('finance.prepare',w.organization_id) then raise exception 'Forbidden' using errcode='42501'; end if;
 select a.id into account from public.wallet_collection_accounts l join public.collection_accounts a on a.id=l.collection_account_id where l.wallet_id=p_wallet and a.active for share of l,a;
 if account is null or w.currency<>'CNY' then raise exception 'Verified collection instructions required' using errcode='22023'; end if;
 if p_booked is null or p_booked>(now() at time zone 'Asia/Shanghai')::date then raise exception 'Actual booked date required' using errcode='22023'; end if;
 if p_topup is not null and not exists(select 1 from public.client_topups where id=p_topup and wallet_id=p_wallet and amount_minor=p_amount and status='pending' and currency='CNY') then raise exception 'Topup does not match receipt' using errcode='22023'; end if;
 insert into public.bank_receipts(wallet_id,organization_id,collection_account_id,topup_id,amount_minor,payer_name,bank_reference,booked_date,evidence_reference,prepared_by) values(w.id,w.organization_id,account,p_topup,p_amount,btrim(p_payer),btrim(p_bank_reference),p_booked,btrim(p_evidence),auth.uid()) returning id into result;
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'bank_receipt',result,'INSERT',jsonb_build_object('wallet_id',w.id));
 return result;
end;
$$;
create function public.review_bank_receipt(p_receipt uuid,p_decision text,p_note text) returns void language plpgsql security definer set search_path='' as $$
declare r public.bank_receipts%rowtype;
begin
 select * into r from public.bank_receipts where id=p_receipt;
 if not found or not public.has_ops_capability('finance.review',r.organization_id) then raise exception 'Forbidden' using errcode='42501'; end if;
 -- Lock wallet before receipt, matching preparation's lock order.
 perform 1 from public.client_wallets where id=r.wallet_id for update;
 select * into r from public.bank_receipts where id=p_receipt for update;
 if r.prepared_by=auth.uid() then raise exception 'Independent reviewer required' using errcode='42501'; end if;
 if p_decision is null or p_decision not in ('credited','rejected') or p_note is null or char_length(btrim(p_note)) not between 3 and 1000 then raise exception 'Review decision and note required' using errcode='22023'; end if;
 -- Same decision retries succeed without a second posting; conflicting retries fail.
 if r.status<>'pending' then
  if r.status=p_decision then return; end if;
  raise exception 'Receipt already reviewed' using errcode='40001';
 end if;
 if p_decision='credited' then
  perform 1 from public.collection_accounts where id=r.collection_account_id and active for share;
  if not found then raise exception 'Collection account paused' using errcode='22023'; end if;
  if r.topup_id is not null then
   perform 1 from public.client_topups where id=r.topup_id and wallet_id=r.wallet_id and amount_minor=r.amount_minor and status='pending' for update;
   if not found then raise exception 'Topup no longer pending' using errcode='40001'; end if;
  end if;
  insert into public.wallet_entries(wallet_id,organization_id,currency,kind,amount_minor,description,source_reference) values(r.wallet_id,r.organization_id,'CNY','topup',r.amount_minor,'对公转账到账 / Verified bank receipt','bank-receipt:'||r.id::text);
  if r.topup_id is not null then update public.client_topups set status='credited' where id=r.topup_id; end if;
 end if;
 update public.bank_receipts set status=p_decision,reviewed_by=auth.uid(),reviewed_at=now(),review_note=btrim(p_note) where id=r.id;
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'bank_receipt',r.id,'UPDATE',jsonb_build_object('status',p_decision));
end;
$$;
create function public.protect_bank_receipt() returns trigger language plpgsql set search_path='' as $$
begin
 if TG_OP='DELETE' or OLD.status<>'pending' or NEW.status not in ('credited','rejected') or (to_jsonb(OLD)-array['status','reviewed_by','reviewed_at','review_note','bank_reference_normalized']) is distinct from (to_jsonb(NEW)-array['status','reviewed_by','reviewed_at','review_note','bank_reference_normalized']) then raise exception 'Receipt evidence is immutable' using errcode='42501'; end if;
 return NEW;
end;
$$;
create trigger immutable_bank_receipt before update or delete on public.bank_receipts for each row execute function public.protect_bank_receipt();
create function public.protect_collection_account() returns trigger language plpgsql set search_path='' as $$
begin
 if TG_OP='DELETE' or (to_jsonb(OLD)-'active') is distinct from (to_jsonb(NEW)-'active') then raise exception 'Collection account identity is immutable; create a new account' using errcode='42501'; end if;
 return NEW;
end;
$$;
create trigger immutable_collection_identity before update or delete on public.collection_accounts for each row execute function public.protect_collection_account();
revoke all on function public.protect_bank_receipt(),public.protect_collection_account() from public,anon,authenticated;
revoke all on function public.create_collection_account(text,text,text,text),public.assign_collection_account(uuid,uuid,text),public.set_collection_account_active(uuid,boolean),public.get_collection_instructions(uuid),public.prepare_bank_receipt(uuid,uuid,bigint,text,text,date,text),public.review_bank_receipt(uuid,text,text) from public,anon;
grant execute on function public.create_collection_account(text,text,text,text),public.assign_collection_account(uuid,uuid,text),public.set_collection_account_active(uuid,boolean),public.get_collection_instructions(uuid),public.prepare_bank_receipt(uuid,uuid,bigint,text,text,date,text),public.review_bank_receipt(uuid,text,text) to authenticated;
-- END 012_manual_bank_collections.sql

-- START 013_customer_applications.sql
-- Authenticated customer applications. Approval creates a prospect CRM record only.
-- Company membership, finance access, contracts, wallets and ad accounts require separate authorization.

create table public.customer_applications (
 id uuid primary key default gen_random_uuid(), applicant_id uuid not null references auth.users(id),
 legal_name text not null check(char_length(btrim(legal_name)) between 2 and 160),
 contact_name text not null check(char_length(btrim(contact_name)) between 2 and 100),
 phone_e164 text not null check(phone_e164 ~ '^\+861[3-9][0-9]{9}$'),
 email text check(email is null or (char_length(email)<=254 and email ~ '^[^[:space:]@]+@[^[:space:]@]+\.[^[:space:]@]+$')),
 website text check(website is null or (char_length(website)<=500 and website ~ '^https://[^[:space:]@]+$')),
 industry text not null check(char_length(btrim(industry)) between 2 and 100),
 target_market text not null check(target_market in ('undecided','north-america','europe','asia-pacific','global','other')),
 goals text not null check(char_length(btrim(goals)) between 10 and 2000),
 locale text not null check(locale in ('zh','en')), consent_at timestamptz not null default now(), consent_version text not null default 'application-v1',
 status text not null default 'submitted' check(status in ('submitted','needs_information','approved','rejected','withdrawn')),
 revision integer not null default 1 check(revision>0),
 feedback text, organization_id uuid references public.organizations(id),
 reviewed_by uuid references auth.users(id), reviewed_at timestamptz,
 created_at timestamptz not null default now(), updated_at timestamptz not null default now()
);
create unique index one_active_application on public.customer_applications(applicant_id) where status in ('submitted','needs_information');
create index applications_staff_queue on public.customer_applications(status,updated_at desc);
create table public.customer_application_history (
 id uuid primary key default gen_random_uuid(), application_id uuid not null references public.customer_applications(id),
 revision integer not null, event text not null check(event in ('submitted','resubmitted','needs_information','approved','rejected','withdrawn')),
 actor_id uuid not null references auth.users(id), created_at timestamptz not null default now(),
 snapshot jsonb not null
);
alter table public.customer_applications enable row level security;
alter table public.customer_application_history enable row level security;
revoke all on public.customer_applications,public.customer_application_history from public,anon,authenticated;
grant select(id,legal_name,contact_name,phone_e164,email,website,industry,target_market,goals,locale,status,revision,feedback,organization_id,created_at,updated_at,reviewed_at) on public.customer_applications to authenticated;
grant select on public.customer_application_history to service_role;
grant select,insert,update on public.customer_applications to service_role;
grant insert on public.customer_application_history to service_role;
create policy own_applications on public.customer_applications for select to authenticated using(applicant_id=auth.uid());
create policy china_application_queue on public.customer_applications for select to authenticated using(public.has_staff_access());
create trigger immutable_application_history before update or delete on public.customer_application_history for each row execute function public.lock_posted_money();
create function public.save_customer_application(p_id uuid,p_revision integer,p_legal text,p_contact text,p_email text,p_website text,p_industry text,p_market text,p_goals text,p_locale text) returns uuid language plpgsql security definer set search_path='' as $$
declare who uuid:=auth.uid(); verified_phone text; current_row public.customer_applications%rowtype; result uuid;
begin
 if who is null or exists(select 1 from public.staff_members where user_id=who) then raise exception 'Customer session required' using errcode='42501'; end if;
 -- Auth's verified phone is authoritative; caller metadata and submitted phone fields are ignored.
 select '+'||ltrim(phone,'+') into verified_phone from auth.users where id=who and phone_confirmed_at is not null and deleted_at is null and (banned_until is null or banned_until<=now()) for update;
 if verified_phone is null or verified_phone !~ '^\+861[3-9][0-9]{9}$' then raise exception 'Verified mainland phone required' using errcode='42501'; end if;
 if (select count(*) from auth.users where phone in (verified_phone,ltrim(verified_phone,'+')) and phone_confirmed_at is not null and deleted_at is null)<>1 then raise exception 'Unique verified identity required' using errcode='42501'; end if;
 if p_id is null then
  if p_revision is distinct from 0 then raise exception 'Invalid initial revision' using errcode='22023'; end if;
  if (select count(*) from public.customer_applications where applicant_id=who and created_at>now()-interval '24 hours')>=3 then raise exception 'Daily application limit' using errcode='54000'; end if;
  insert into public.customer_applications(applicant_id,legal_name,contact_name,phone_e164,email,website,industry,target_market,goals,locale) values(who,btrim(p_legal),btrim(p_contact),verified_phone,nullif(btrim(p_email),''),nullif(btrim(p_website),''),btrim(p_industry),p_market,btrim(p_goals),p_locale) returning id into result;
 else
  select * into current_row from public.customer_applications where id=p_id for update;
  if not found or current_row.applicant_id<>who then raise exception 'Forbidden' using errcode='42501'; end if;
  if current_row.status<>'needs_information' or p_revision is distinct from current_row.revision then raise exception 'Application changed or closed' using errcode='40001'; end if;
  if current_row.revision>=40 then raise exception 'Application revision limit; contact support' using errcode='54000'; end if;
  update public.customer_applications set legal_name=btrim(p_legal),contact_name=btrim(p_contact),phone_e164=verified_phone,email=nullif(btrim(p_email),''),website=nullif(btrim(p_website),''),industry=btrim(p_industry),target_market=p_market,goals=btrim(p_goals),locale=p_locale,status='submitted',revision=revision+1,feedback=null,reviewed_by=null,reviewed_at=null,consent_at=now(),updated_at=now() where id=p_id;
  result:=p_id;
 end if;
 insert into public.customer_application_history(application_id,revision,event,actor_id,snapshot) select id,revision,case when p_id is null then 'submitted' else 'resubmitted' end,who,to_jsonb(a)-array['applicant_id','reviewed_by'] from public.customer_applications a where id=result;
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(who,'customer_application',result,case when p_id is null then 'INSERT' else 'UPDATE' end,jsonb_build_object('event',case when p_id is null then 'submitted' else 'resubmitted' end));
 return result;
end;
$$;
create function public.withdraw_customer_application(p_id uuid,p_revision integer) returns void language plpgsql security definer set search_path='' as $$
declare a public.customer_applications%rowtype;
begin
 select * into a from public.customer_applications where id=p_id for update;
 if not found or a.applicant_id is distinct from auth.uid() or exists(select 1 from public.staff_members where user_id=auth.uid()) then raise exception 'Forbidden' using errcode='42501'; end if;
 if a.status not in ('submitted','needs_information') or p_revision is distinct from a.revision then raise exception 'Application changed or closed' using errcode='40001'; end if;
 update public.customer_applications set status='withdrawn',revision=revision+1,updated_at=now() where id=p_id;
 insert into public.customer_application_history(application_id,revision,event,actor_id,snapshot) values(p_id,a.revision+1,'withdrawn',auth.uid(),jsonb_build_object('previous_status',a.status));
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'customer_application',p_id,'UPDATE','{"status":"withdrawn"}');
end;
$$;
create function public.review_customer_application(p_id uuid,p_revision integer,p_decision text,p_feedback text) returns uuid language plpgsql security definer set search_path='' as $$
declare a public.customer_applications%rowtype; org uuid;
begin
 if not public.has_staff_access() then raise exception 'Forbidden' using errcode='42501'; end if;
 select * into a from public.customer_applications where id=p_id for update;
 if not found then raise exception 'Application unavailable' using errcode='P0002'; end if;
 if a.applicant_id=auth.uid() then raise exception 'Independent application reviewer required' using errcode='42501'; end if;
 if a.status<>'submitted' or p_revision is distinct from a.revision then raise exception 'Application changed or closed' using errcode='40001'; end if;
 if p_decision is null or p_decision not in ('needs_information','approved','rejected') or p_feedback is null or char_length(btrim(p_feedback)) not between 3 and 1000 then raise exception 'Customer-visible feedback required' using errcode='22023'; end if;
 if p_decision='approved' then
  -- An application is not proof of authority over an existing company: never auto-link by name/email/phone.
  org:=public.save_crm_client(null,a.legal_name,a.legal_name,'','CN',coalesce(a.website,''),a.industry,'prospect','Created from reviewed customer application',0);
  perform public.save_crm_contact(org,null,a.contact_name,'',a.phone_e164,coalesce(a.email,''),'business');
 end if;
 update public.customer_applications set status=p_decision,feedback=btrim(p_feedback),organization_id=org,reviewed_by=auth.uid(),reviewed_at=now(),revision=revision+1,updated_at=now() where id=p_id;
 insert into public.customer_application_history(application_id,revision,event,actor_id,snapshot) values(p_id,a.revision+1,p_decision,auth.uid(),jsonb_build_object('feedback',btrim(p_feedback),'organization_id',org));
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'customer_application',p_id,'UPDATE',jsonb_build_object('status',p_decision,'organization_id',org));
 return org;
end;
$$;
create function public.get_my_customer_applications() returns jsonb language sql stable security definer set search_path='' as $$
 select coalesce(jsonb_agg(to_jsonb(a)-array['applicant_id','reviewed_by']),'[]'::jsonb) from (select * from public.customer_applications where applicant_id=auth.uid() order by created_at desc limit 20) a;
$$;
revoke all on function public.get_my_customer_applications() from public,anon;
grant execute on function public.get_my_customer_applications() to authenticated;
revoke all on function public.save_customer_application(uuid,integer,text,text,text,text,text,text,text,text),public.withdraw_customer_application(uuid,integer),public.review_customer_application(uuid,integer,text,text) from public,anon;
grant execute on function public.save_customer_application(uuid,integer,text,text,text,text,text,text,text,text),public.withdraw_customer_application(uuid,integer),public.review_customer_application(uuid,integer,text,text) to authenticated;
-- END 013_customer_applications.sql

-- START 014_ops_cash_summary.sql
-- Read-only, single-statement cash snapshot. Does not approve or post money.

create function public.get_ops_cash_summary(p_org uuid) returns jsonb
language plpgsql stable security definer set search_path='' as $$
begin
 if not public.has_ops_capability('finance.read',p_org) then raise exception 'Forbidden' using errcode='42501'; end if;
 return coalesce((select jsonb_agg(jsonb_build_object(
  'id',w.id,'currency',w.currency,
  'balance_minor',coalesce((select sum(e.amount_minor) from public.wallet_entries e where e.wallet_id=w.id),0)::text,
  'pending_notice_count',(select count(*) from public.client_topups t where t.wallet_id=w.id and t.status='pending')::text,
  'pending_notice_minor',coalesce((select sum(t.amount_minor) from public.client_topups t where t.wallet_id=w.id and t.status='pending'),0)::text,
  'pending_receipt_count',(select count(*) from public.bank_receipts r where r.wallet_id=w.id and r.status='pending')::text,
  'pending_receipt_minor',coalesce((select sum(r.amount_minor) from public.bank_receipts r where r.wallet_id=w.id and r.status='pending'),0)::text,
  'recent_entries',coalesce((select jsonb_agg(x.record order by x.posted_at desc,x.id desc) from (
   select e.posted_at,e.id,jsonb_build_object('id',e.id,'kind',e.kind,'amount_minor',e.amount_minor::text,'description',e.description,'posted_at',e.posted_at) as record
   from public.wallet_entries e where e.wallet_id=w.id order by e.posted_at desc,e.id desc limit 10
  ) x),'[]'::jsonb)
 )) from public.client_wallets w where w.organization_id=p_org),'[]'::jsonb);
end $$;
revoke all on function public.get_ops_cash_summary(uuid) from public,anon;
grant execute on function public.get_ops_cash_summary(uuid) to authenticated;
-- END 014_ops_cash_summary.sql

-- START 015_ops_monthly_cash.sql
-- Read-only monthly ledger reconciliation, Beijing calendar boundaries.

create function public.get_ops_monthly_cash(p_org uuid,p_month date) returns jsonb
language plpgsql stable security definer set search_path='' as $$
declare starts timestamptz; ends timestamptz;
begin
 if not public.has_ops_capability('finance.read',p_org) then raise exception 'Forbidden' using errcode='42501'; end if;
 if p_month is null or extract(day from p_month)<>1 or p_month<date '2000-01-01' or p_month>date_trunc('month',now() at time zone 'Asia/Shanghai')::date then raise exception 'Valid current or past month required' using errcode='22023'; end if;
 starts:=p_month::timestamp at time zone 'Asia/Shanghai';
 ends:=(p_month+interval '1 month')::timestamp at time zone 'Asia/Shanghai';
 return coalesce((select jsonb_agg(jsonb_build_object(
  'id',w.id,'currency',w.currency,'month',p_month::text,'timezone','Asia/Shanghai',
  'opening_minor',s.opening::text,'topup_minor',s.topup::text,
  'ad_spend_minor',s.ad_spend::text,'service_fee_minor',s.service_fee::text,
  'refund_minor',s.refund::text,'adjustment_minor',s.adjustment::text,
  'closing_minor',s.closing::text,'entry_count',s.n::text,'as_of',statement_timestamp()
 )) from public.client_wallets w cross join lateral (
  select coalesce(sum(e.amount_minor) filter(where e.posted_at<starts),0) opening,
   coalesce(sum(e.amount_minor) filter(where e.posted_at>=starts and e.kind='topup'),0) topup,
   -coalesce(sum(e.amount_minor) filter(where e.posted_at>=starts and e.kind='ad_spend'),0) ad_spend,
   -coalesce(sum(e.amount_minor) filter(where e.posted_at>=starts and e.kind='service_fee'),0) service_fee,
   -coalesce(sum(e.amount_minor) filter(where e.posted_at>=starts and e.kind='refund'),0) refund,
   coalesce(sum(e.amount_minor) filter(where e.posted_at>=starts and e.kind='adjustment'),0) adjustment,
   coalesce(sum(e.amount_minor),0) closing,
   count(*) filter(where e.posted_at>=starts) n
  from public.wallet_entries e where e.wallet_id=w.id and e.posted_at<ends
 ) s where w.organization_id=p_org),'[]'::jsonb);
end $$;
revoke all on function public.get_ops_monthly_cash(uuid,date) from public,anon;
grant execute on function public.get_ops_monthly_cash(uuid,date) to authenticated;
-- END 015_ops_monthly_cash.sql

-- START 016_agency_fee_drafts.sql
-- Append-only commercial rule drafts. Not agreed prices; no billing or wallet writes.

create table public.agency_fee_rule_drafts (
 id uuid primary key default gen_random_uuid(), organization_id uuid not null references public.organizations(id),
 unit_code text not null check(unit_code in ('kbjm_ca','zhidian_cn')),
 currency text generated always as(case when unit_code='kbjm_ca' then 'CAD' else 'CNY' end) stored,
 revision integer not null check(revision>0), effective_month date not null check(extract(day from effective_month)=1),
 mode text not null check(mode in ('percentage','fixed','greater_of')),
 basis text not null check(basis in ('platform_ad_spend','upstream_total')),
 basis_points integer not null check(basis_points between 0 and 10000),
 fixed_minor bigint not null check(fixed_minor between 0 and 9999999999),
 minimum_minor bigint not null check(minimum_minor between 0 and 9999999999),
 waive_when_zero boolean not null default true,
 note text not null check(char_length(btrim(note)) between 3 and 1000),
 created_by uuid not null references auth.users(id),created_at timestamptz not null default now(),
 check(unit_code<>'kbjm_ca' or basis='platform_ad_spend'),
 unique(organization_id,unit_code,revision)
);
alter table public.agency_fee_rule_drafts enable row level security;
revoke all on public.agency_fee_rule_drafts from public,anon,authenticated;
grant select on public.agency_fee_rule_drafts to authenticated;
create policy finance_fee_drafts on public.agency_fee_rule_drafts for select to authenticated using(public.has_ops_capability('finance.read',organization_id));
create trigger immutable_fee_draft before update or delete on public.agency_fee_rule_drafts for each row execute function public.lock_posted_money();
create function public.save_agency_fee_draft(p_org uuid,p_unit text,p_month date,p_mode text,p_basis text,p_bps integer,p_fixed bigint,p_minimum bigint,p_waive boolean,p_note text) returns uuid
language plpgsql security definer set search_path='' as $$
declare result uuid; revision integer;
begin
 if not public.has_staff_access(array['admin']::text[]) then raise exception 'Forbidden' using errcode='42501'; end if;
 perform 1 from public.organizations where id=p_org for update;
 if not found then raise exception 'Company unavailable' using errcode='22023'; end if;
 select coalesce(max(d.revision),0)+1 into revision from public.agency_fee_rule_drafts d where d.organization_id=p_org and d.unit_code=p_unit;
 insert into public.agency_fee_rule_drafts(organization_id,unit_code,revision,effective_month,mode,basis,basis_points,fixed_minor,minimum_minor,waive_when_zero,note,created_by)
 values(p_org,p_unit,revision,p_month,p_mode,p_basis,p_bps,p_fixed,p_minimum,p_waive,btrim(p_note),auth.uid()) returning id into result;
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'agency_fee_draft',result,'INSERT',jsonb_build_object('organization_id',p_org,'unit',p_unit,'revision',revision,'draft_only',true));
 return result;
end $$;
revoke all on function public.save_agency_fee_draft(uuid,text,date,text,text,integer,bigint,bigint,boolean,text) from public,anon;
grant execute on function public.save_agency_fee_draft(uuid,text,date,text,text,integer,bigint,bigint,boolean,text) to authenticated;
-- END 016_agency_fee_drafts.sql

-- START 017_private_fx.sql
-- Internal FX confidentiality. Does not change stored rates, reports or money.

drop policy if exists report_fx_quote on public.billing_fx_quotes;
drop policy if exists finance_rate_sources on public.billing_fx_quotes;
create policy admin_only_fx on public.billing_fx_quotes for select to authenticated using(public.has_staff_access(array['admin']::text[]));
create or replace function public.prepare_ops_reconciliation(p_packet uuid,p_quote uuid,p_fee_bps integer,p_fee_reference text) returns uuid language plpgsql security definer set search_path='' as $$
declare packet public.ops_source_packets%rowtype; quote public.billing_fx_quotes%rowtype; result uuid; next_revision integer; converted numeric;
begin
 if not public.has_staff_access(array['admin']::text[]) then raise exception 'Administrator required for private FX' using errcode='42501'; end if;
 select * into packet from public.ops_source_packets where id=p_packet;
 if not found or not public.has_ops_capability('finance.prepare',packet.organization_id) then raise exception 'Forbidden' using errcode='42501'; end if;
 perform 1 from public.ad_accounts where id=packet.ad_account_id for update;
 select * into packet from public.ops_source_packets where id=p_packet for update;
 if exists(select 1 from public.ops_source_packets where ad_account_id=packet.ad_account_id and period=packet.period and version>packet.version) or packet.status not in ('submitted','under_review') then raise exception 'Stale or returned source' using errcode='40001'; end if;
 if packet.source_currency<>'CAD' then raise exception 'Verified CAD to CNY adapter required' using errcode='22023'; end if;
 select * into quote from public.billing_fx_quotes where id=p_quote;
 if not found or quote.is_demo or quote.value_date<>(now() at time zone 'Asia/Shanghai')::date or (quote.quoted_at at time zone 'Asia/Shanghai')::date<>quote.value_date or quote.quoted_at>now() then raise exception 'Current verified quote required' using errcode='22023'; end if;
 if p_fee_bps is null or p_fee_bps not between 0 and 10000 or (p_fee_bps>0 and char_length(btrim(coalesce(p_fee_reference,'')))<3) then raise exception 'Agreed fee evidence required' using errcode='22023'; end if;
 if exists(select 1 from public.ops_reconciliations where packet_id=p_packet and status in ('pending','approved')) then raise exception 'Financial review already exists' using errcode='40001'; end if;
 select coalesce(max(revision),0)+1 into next_revision from public.ops_reconciliations where packet_id=p_packet;
 converted:=round(packet.source_amount_minor::numeric*quote.cad_cny_rate::numeric,0);
 insert into public.ops_reconciliations(packet_id,revision,fx_quote_id,settlement_date,ad_spend_cny_minor,fee_minor,fee_basis_points,fee_agreement_reference,prepared_by) values(p_packet,next_revision,p_quote,quote.value_date,converted,round(converted*p_fee_bps/10000,0),p_fee_bps,nullif(btrim(p_fee_reference),''),auth.uid()) returning id into result;
 update public.ops_source_packets set status='under_review' where id=p_packet;
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'ops_reconciliation',result,'INSERT',jsonb_build_object('packet_id',p_packet,'revision',next_revision));
 return result;
end;
$$;

-- Authorize and validate the customer's published statement without returning the rate.
create function public.validate_client_statement(p_report uuid) returns boolean
language plpgsql stable security definer set search_path='' as $$
declare r public.monthly_ad_reports%rowtype; q public.billing_fx_quotes%rowtype; principal numeric;
begin
 select * into r from public.monthly_ad_reports where id=p_report and published_at is not null and public.has_finance_access(organization_id);
 if not found then return false; end if;
 if r.currency<>'CNY' then return true; end if;
 select * into q from public.billing_fx_quotes where id=r.fx_quote_id;
 if not found or q.is_demo or r.source_currency is distinct from 'CAD' or r.source_ad_spend_minor is null then return false; end if;
 if q.value_date is distinct from r.settlement_date or (q.quoted_at at time zone 'Asia/Shanghai')::date is distinct from r.settlement_date or (r.published_at at time zone 'Asia/Shanghai')::date is distinct from r.settlement_date or r.published_at<q.quoted_at then return false; end if;
 principal:=round(r.source_ad_spend_minor::numeric*q.cad_cny_rate::numeric,0);
 if r.ad_spend_minor<>principal or r.service_fee_minor<>round(principal*r.fee_basis_points/10000,0) or (r.fee_basis_points>0 and nullif(btrim(r.fee_agreement_reference),'') is null) then return false; end if;
 if not exists(select 1 from public.monthly_ad_report_lines where report_id=r.id) or exists(select 1 from public.monthly_ad_report_lines where report_id=r.id and source_cad_minor is null) then return false; end if;
 return (select sum(source_cad_minor)=r.source_ad_spend_minor and sum(spend_minor)=r.ad_spend_minor from public.monthly_ad_report_lines where report_id=r.id);
end $$;
revoke all on function public.validate_client_statement(uuid) from public,anon;
grant execute on function public.validate_client_statement(uuid) to authenticated;
-- END 017_private_fx.sql

-- START 018_agency_quote_snapshots.sql
-- Immutable internal quote drafts. Never publishes a report, bills, pays or posts money.

create table public.agency_quote_snapshots (
 id uuid primary key default gen_random_uuid(),organization_id uuid not null references public.organizations(id),
 period date not null check(extract(day from period)=1),revision integer not null check(revision>0),
 request_id uuid not null,request_fingerprint text not null check(request_fingerprint ~ '^[0-9a-f]{64}$'),
 private_snapshot jsonb not null check(jsonb_typeof(private_snapshot)='object' and octet_length(private_snapshot::text)<=32768),
 created_by uuid not null references auth.users(id),created_at timestamptz not null default now(),
 unique(created_by,request_id),unique(organization_id,period,revision)
);
alter table public.agency_quote_snapshots enable row level security;
revoke all on public.agency_quote_snapshots from public,anon,authenticated;
grant select on public.agency_quote_snapshots to authenticated;
create policy admin_quote_snapshot on public.agency_quote_snapshots for select to authenticated using(public.has_staff_access(array['admin']::text[]));
create trigger immutable_quote_snapshot before update or delete on public.agency_quote_snapshots for each row execute function public.lock_posted_money();
create function public.save_agency_quote_snapshot(p_org uuid,p_period date,p_request uuid,p_fingerprint text,p_snapshot jsonb) returns uuid
language plpgsql security definer set search_path='' as $$
declare old_record public.agency_quote_snapshots%rowtype; result uuid; version integer;
begin
 if not public.has_staff_access(array['admin']::text[]) then raise exception 'Forbidden' using errcode='42501'; end if;
 perform pg_advisory_xact_lock(hashtextextended(auth.uid()::text||p_request::text,0));
 select * into old_record from public.agency_quote_snapshots where created_by=auth.uid() and request_id=p_request;
 if found then
  if old_record.request_fingerprint is distinct from p_fingerprint or old_record.organization_id is distinct from p_org or old_record.period is distinct from p_period or old_record.private_snapshot is distinct from p_snapshot then raise exception 'Request changed; create a new draft' using errcode='40001'; end if;
  return old_record.id;
 end if;
 if p_snapshot->>'status' is distinct from 'draft' or p_snapshot->>'calculationVersion' is distinct from 'two-agency-v1' or coalesce(p_snapshot->>'finalMinor','') !~ '^[0-9]{1,18}$' then raise exception 'Draft calculation required' using errcode='22023'; end if;
 perform 1 from public.organizations where id=p_org for update;
 if not found then raise exception 'Company unavailable' using errcode='22023'; end if;
 select coalesce(max(s.revision),0)+1 into version from public.agency_quote_snapshots s where s.organization_id=p_org and s.period=p_period;
 insert into public.agency_quote_snapshots(organization_id,period,revision,request_id,request_fingerprint,private_snapshot,created_by)
 values(p_org,p_period,version,p_request,p_fingerprint,p_snapshot,auth.uid()) returning id into result;
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'agency_quote_snapshot',result,'INSERT',jsonb_build_object('organization_id',p_org,'period',p_period,'revision',version,'draft_only',true));
 return result;
end $$;
revoke all on function public.save_agency_quote_snapshot(uuid,date,uuid,text,jsonb) from public,anon;
grant execute on function public.save_agency_quote_snapshot(uuid,date,uuid,text,jsonb) to authenticated;
create function public.get_agency_quote_results(p_org uuid) returns jsonb
language plpgsql stable security definer set search_path='' as $$
begin
 if not public.has_ops_capability('finance.read',p_org) then raise exception 'Forbidden' using errcode='42501'; end if;
 return coalesce((select jsonb_agg(x.record order by x.created_at desc,x.id desc) from (
 select s.id,s.created_at,jsonb_build_object('id',s.id,'organization_id',s.organization_id,'period',s.period,'revision',s.revision,'status','draft','total_cny_minor',s.private_snapshot->>'finalMinor','created_at',s.created_at) record
 from public.agency_quote_snapshots s where s.organization_id=p_org order by s.created_at desc,s.id desc limit 20
 ) x),'[]'::jsonb);
end $$;
revoke all on function public.get_agency_quote_results(uuid) from public,anon;
grant execute on function public.get_agency_quote_results(uuid) to authenticated;
-- END 018_agency_quote_snapshots.sql

-- START 019_quote_revision_archive.sql
-- Lifecycle/provenance are separate from immutable quote amounts. No deletion or ledger changes.

create table public.agency_quote_lifecycle (
 quote_id uuid primary key references public.agency_quote_snapshots(id),
 archived boolean not null,revision integer not null check(revision>0),
 updated_by uuid not null references auth.users(id),updated_at timestamptz not null default now()
);
create table public.agency_quote_derivations (
 quote_id uuid primary key references public.agency_quote_snapshots(id),
 parent_id uuid not null references public.agency_quote_snapshots(id),check(quote_id<>parent_id)
);
alter table public.agency_quote_lifecycle enable row level security;
alter table public.agency_quote_derivations enable row level security;
revoke all on public.agency_quote_lifecycle,public.agency_quote_derivations from public,anon,authenticated;
grant select on public.agency_quote_lifecycle,public.agency_quote_derivations to authenticated;
create policy admin_quote_lifecycle on public.agency_quote_lifecycle for select to authenticated using(public.has_staff_access(array['admin']::text[]));
create policy admin_quote_derivations on public.agency_quote_derivations for select to authenticated using(public.has_staff_access(array['admin']::text[]));
create trigger immutable_quote_derivation before update or delete on public.agency_quote_derivations for each row execute function public.lock_posted_money();
create function public.set_agency_quote_archived(p_id uuid,p_archived boolean,p_revision integer,p_note text) returns integer
language plpgsql security definer set search_path='' as $$
declare state public.agency_quote_lifecycle%rowtype; current_revision integer; result integer;
begin
 if not public.has_staff_access(array['admin']::text[]) then raise exception 'Forbidden' using errcode='42501'; end if;
 if p_archived is null or p_revision is null or p_revision<0 or p_note is null or char_length(btrim(p_note)) not between 3 and 1000 then raise exception 'Invalid archive request' using errcode='22023'; end if;
 perform 1 from public.agency_quote_snapshots where id=p_id for update;
 if not found then raise exception 'Quote unavailable' using errcode='P0002'; end if;
 select * into state from public.agency_quote_lifecycle where quote_id=p_id;
 current_revision:=coalesce(state.revision,0);
 if coalesce(state.archived,false)=p_archived then return current_revision; end if;
 if current_revision<>p_revision then raise exception 'Archive state changed; refresh' using errcode='40001'; end if;
 result:=current_revision+1;
 insert into public.agency_quote_lifecycle(quote_id,archived,revision,updated_by) values(p_id,p_archived,result,auth.uid())
 on conflict(quote_id) do update set archived=excluded.archived,revision=excluded.revision,updated_by=auth.uid(),updated_at=now();
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'quote_lifecycle',p_id,'UPDATE',jsonb_build_object('archived',p_archived,'revision',result,'note',btrim(p_note)));
 return result;
end $$;
create function public.save_agency_quote_revision(p_org uuid,p_period date,p_request uuid,p_fingerprint text,p_snapshot jsonb,p_parent uuid default null) returns uuid
language plpgsql security definer set search_path='' as $$
declare result uuid; old_parent uuid;
begin
 if not public.has_staff_access(array['admin']::text[]) then raise exception 'Forbidden' using errcode='42501'; end if;
 if p_parent is not null and not exists(select 1 from public.agency_quote_snapshots where id=p_parent and organization_id=p_org) then raise exception 'Parent quote unavailable for company' using errcode='42501'; end if;
 result:=public.save_agency_quote_snapshot(p_org,p_period,p_request,p_fingerprint,p_snapshot);
 select parent_id into old_parent from public.agency_quote_derivations where quote_id=result;
 if old_parent is not null and old_parent is distinct from p_parent then raise exception 'Parent changed' using errcode='40001'; end if;
 if p_parent is not null then
  if exists(with recursive ancestors(id) as (select p_parent union select d.parent_id from public.agency_quote_derivations d join ancestors a on d.quote_id=a.id) select 1 from ancestors where id=result) then raise exception 'Quote derivation cycle' using errcode='22023'; end if;
  insert into public.agency_quote_derivations(quote_id,parent_id) values(result,p_parent) on conflict(quote_id) do nothing;
 end if;
 return result;
end $$;
create function public.list_agency_quotes(p_org uuid,p_include_archived boolean default false) returns jsonb
language plpgsql stable security definer set search_path='' as $$
begin
 if not public.has_ops_capability('finance.read',p_org) then raise exception 'Forbidden' using errcode='42501'; end if;
 return coalesce((select jsonb_agg(x.record order by x.created_at desc,x.id desc) from (
 select s.id,s.created_at,jsonb_build_object('id',s.id,'organization_id',s.organization_id,'period',s.period,'revision',s.revision,
 'status',case when coalesce(l.archived,false) then 'archived' else 'draft' end,'state_revision',coalesce(l.revision,0),
 'parent_id',d.parent_id,'total_cny_minor',s.private_snapshot->>'finalMinor','created_at',s.created_at) record
 from public.agency_quote_snapshots s left join public.agency_quote_lifecycle l on l.quote_id=s.id left join public.agency_quote_derivations d on d.quote_id=s.id
 where s.organization_id=p_org and (coalesce(p_include_archived,false) or not coalesce(l.archived,false))
 order by s.created_at desc,s.id desc limit 20
 ) x),'[]'::jsonb);
end $$;
create or replace function public.get_agency_quote_results(p_org uuid) returns jsonb language sql stable security definer set search_path='' as $$ select public.list_agency_quotes(p_org,false); $$;
revoke all on function public.set_agency_quote_archived(uuid,boolean,integer,text),public.save_agency_quote_revision(uuid,date,uuid,text,jsonb,uuid),public.list_agency_quotes(uuid,boolean) from public,anon;
grant execute on function public.set_agency_quote_archived(uuid,boolean,integer,text),public.save_agency_quote_revision(uuid,date,uuid,text,jsonb,uuid),public.list_agency_quotes(uuid,boolean) to authenticated;
-- END 019_quote_revision_archive.sql

-- START 020_ads_readonly_reporting.sql
-- Internal API acceptance snapshots only. No customer mapping, billing or ledger posting.

create table public.ads_reporting_snapshots (
 id uuid primary key default gen_random_uuid(),request_id uuid not null,
 account_id text not null,account_name text not null,currency text not null,timezone text not null,
 since date not null,until date not null,check_status text not null check(check_status in ('matched','difference','no_data')),
 daily_spend_micros numeric(18,0) not null check(daily_spend_micros>=0),
 period_spend_micros numeric(18,0) check(period_spend_micros>=0),
 report jsonb not null check(jsonb_typeof(report)='object' and octet_length(report::text)<=786432),
 created_by uuid not null references auth.users(id),created_at timestamptz not null default now(),
 unique(created_by,request_id),check(until=since+6)
);
create index ads_reporting_recent on public.ads_reporting_snapshots(created_at desc);
alter table public.ads_reporting_snapshots enable row level security;
revoke all on public.ads_reporting_snapshots from public,anon,authenticated;
grant select on public.ads_reporting_snapshots to authenticated;
create policy admin_ads_reporting on public.ads_reporting_snapshots for select to authenticated using(public.has_staff_access(array['admin']::text[]));
create trigger immutable_ads_reporting before update or delete on public.ads_reporting_snapshots for each row execute function public.lock_posted_money();
create function public.save_ads_reporting_snapshot(p_request uuid,p_report jsonb) returns uuid
language plpgsql security definer set search_path='' as $$
declare prior public.ads_reporting_snapshots%rowtype; result uuid;
begin
 if not public.has_staff_access(array['admin']::text[]) then raise exception 'Forbidden' using errcode='42501'; end if;
 if p_request is null or p_report->>'version' is distinct from 'ads-readonly-v1'
 or coalesce(p_report#>>'{account,id}','') !~ '^adacct_[A-Za-z0-9_-]+$'
 or coalesce(p_report#>>'{account,currency_code}','') !~ '^[A-Z]{3}$'
 or coalesce(p_report->>'dailySpendMicros','') !~ '^[0-9]{1,18}$'
 or coalesce(p_report->>'rawSha256','') !~ '^[a-f0-9]{64}$'
 or jsonb_typeof(p_report->'daily') is distinct from 'array'
 or jsonb_typeof(p_report->'rawResponses') is distinct from 'array'
 then raise exception 'Invalid report' using errcode='22023'; end if;
 perform pg_advisory_xact_lock(hashtextextended(auth.uid()::text||p_request::text,0));
 select * into prior from public.ads_reporting_snapshots where created_by=auth.uid() and request_id=p_request;
 if found then
  if prior.report is distinct from p_report then raise exception 'Request changed' using errcode='40001'; end if;
  return prior.id;
 end if;
 insert into public.ads_reporting_snapshots(request_id,account_id,account_name,currency,timezone,since,until,check_status,daily_spend_micros,period_spend_micros,report,created_by)
 values(p_request,p_report#>>'{account,id}',p_report#>>'{account,name}',p_report#>>'{account,currency_code}',p_report#>>'{account,timezone}',(p_report->>'since')::date,(p_report->>'until')::date,p_report->>'check',(p_report->>'dailySpendMicros')::numeric,(p_report->>'periodSpendMicros')::numeric,p_report,auth.uid()) returning id into result;
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'ads_readonly_snapshot',result,'INSERT',jsonb_build_object('account_id',p_report#>>'{account,id}','internal_only',true,'no_ledger_posting',true));
 return result;
end $$;
revoke all on function public.save_ads_reporting_snapshot(uuid,jsonb) from public,anon;
grant execute on function public.save_ads_reporting_snapshot(uuid,jsonb) to authenticated;
-- END 020_ads_readonly_reporting.sql

-- START 021_ads_source_handoff.sql
-- Explicit advertiser ownership and immutable, scoped internal source handoffs.
-- No customer publication, role grants, schedule, fee calculation or ledger writes.

create table public.ads_reporting_bindings (
 id uuid primary key default gen_random_uuid(),account_id text not null unique,
 ad_account_id uuid not null,organization_id uuid not null references public.organizations(id),
 ownership_reference text not null check(char_length(btrim(ownership_reference)) between 3 and 1000),
 active boolean not null default true,revision integer not null default 1 check(revision>0),
 created_by uuid not null references auth.users(id),created_at timestamptz not null default now(),
 updated_by uuid not null references auth.users(id),updated_at timestamptz not null default now(),
 foreign key(ad_account_id,organization_id) references public.ad_accounts(id,organization_id)
);
create table public.ads_source_handoffs (
 id uuid primary key default gen_random_uuid(),snapshot_id uuid not null unique references public.ads_reporting_snapshots(id),
 binding_id uuid not null references public.ads_reporting_bindings(id),
 note text not null check(char_length(btrim(note)) between 3 and 1000),
 shared_by uuid not null references auth.users(id),shared_at timestamptz not null default now()
);
alter table public.ads_reporting_bindings enable row level security;
alter table public.ads_source_handoffs enable row level security;
revoke all on public.ads_reporting_bindings,public.ads_source_handoffs from public,anon,authenticated;
grant select on public.ads_reporting_bindings,public.ads_source_handoffs to authenticated;
create policy admin_ads_bindings on public.ads_reporting_bindings for select to authenticated using(public.has_staff_access(array['admin']::text[]));
create policy admin_ads_handoffs on public.ads_source_handoffs for select to authenticated using(public.has_staff_access(array['admin']::text[]));
create trigger immutable_ads_handoff before update or delete on public.ads_source_handoffs for each row execute function public.lock_posted_money();
create function public.protect_ads_binding_identity() returns trigger language plpgsql set search_path='' as $$
begin
 if TG_OP='DELETE' then raise exception 'Binding history is immutable; pause access' using errcode='42501'; end if;
 if NEW.id is distinct from OLD.id or NEW.account_id is distinct from OLD.account_id or NEW.ad_account_id is distinct from OLD.ad_account_id or NEW.organization_id is distinct from OLD.organization_id or NEW.ownership_reference is distinct from OLD.ownership_reference or NEW.created_by is distinct from OLD.created_by or NEW.created_at is distinct from OLD.created_at then raise exception 'Binding destination is immutable' using errcode='42501'; end if;
 return NEW;
end $$;
revoke all on function public.protect_ads_binding_identity() from public,anon,authenticated;
create trigger protect_ads_binding before update or delete on public.ads_reporting_bindings for each row execute function public.protect_ads_binding_identity();
create function public.bind_ads_reporting_account(p_snapshot uuid,p_org uuid,p_reference text) returns uuid
language plpgsql security definer set search_path='' as $$
declare source public.ads_reporting_snapshots%rowtype; prior public.ads_reporting_bindings%rowtype; account public.ad_accounts%rowtype; result uuid;
begin
 if not public.has_staff_access(array['admin']::text[]) then raise exception 'Forbidden' using errcode='42501'; end if;
 if p_reference is null or char_length(btrim(p_reference)) not between 3 and 1000 then raise exception 'Ownership evidence required' using errcode='22023'; end if;
 select * into source from public.ads_reporting_snapshots where id=p_snapshot;
 if not found then raise exception 'Source unavailable' using errcode='22023'; end if;
 perform 1 from public.organizations where id=p_org;if not found then raise exception 'Company unavailable' using errcode='22023'; end if;
 perform pg_advisory_xact_lock(hashtextextended('ads-binding:'||source.account_id,0));
 select * into prior from public.ads_reporting_bindings where account_id=source.account_id;
 if found then
  if prior.organization_id is distinct from p_org then raise exception 'Account already linked to another company' using errcode='23505'; end if;
  return prior.id;
 end if;
 select * into account from public.ad_accounts where platform='openai_ads' and external_id=source.account_id;
 if found and account.organization_id is distinct from p_org then raise exception 'Account already linked to another company' using errcode='23505'; end if;
 if account.id is null then
  insert into public.ad_accounts(organization_id,platform,external_id,label) values(p_org,'openai_ads',source.account_id,source.account_name) returning * into account;
 end if;
 insert into public.ads_reporting_bindings(account_id,ad_account_id,organization_id,ownership_reference,created_by,updated_by)
 values(source.account_id,account.id,p_org,btrim(p_reference),auth.uid(),auth.uid()) returning id into result;
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'ads_reporting_binding',result,'INSERT',jsonb_build_object('organization_id',p_org,'account_id',source.account_id,'explicit_ownership_check',true));
 return result;
end $$;
create function public.set_ads_binding_active(p_id uuid,p_active boolean,p_revision integer,p_note text) returns integer
language plpgsql security definer set search_path='' as $$
declare binding public.ads_reporting_bindings%rowtype; result integer;
begin
 if not public.has_staff_access(array['admin']::text[]) then raise exception 'Forbidden' using errcode='42501'; end if;
 if p_active is null or p_revision is null or p_note is null or char_length(btrim(p_note)) not between 3 and 1000 then raise exception 'Invalid access change' using errcode='22023'; end if;
 select * into binding from public.ads_reporting_bindings where id=p_id for update;
 if not found then raise exception 'Binding unavailable' using errcode='22023'; end if;
 if binding.active=p_active then return binding.revision; end if;
 if binding.revision<>p_revision then raise exception 'State changed; refresh' using errcode='40001'; end if;
 result:=binding.revision+1;
 update public.ads_reporting_bindings set active=p_active,revision=result,updated_by=auth.uid(),updated_at=now() where id=p_id;
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'ads_reporting_binding',p_id,'UPDATE',jsonb_build_object('active',p_active,'revision',result,'note',btrim(p_note)));
 return result;
end $$;
create function public.share_ads_source_snapshot(p_snapshot uuid,p_binding uuid,p_note text) returns uuid
language plpgsql security definer set search_path='' as $$
declare binding public.ads_reporting_bindings%rowtype; source public.ads_reporting_snapshots%rowtype; prior public.ads_source_handoffs%rowtype; result uuid;
begin
 if not public.has_staff_access(array['admin']::text[]) then raise exception 'Forbidden' using errcode='42501'; end if;
 if p_note is null or char_length(btrim(p_note)) not between 3 and 1000 then raise exception 'Source review note required' using errcode='22023'; end if;
 select * into binding from public.ads_reporting_bindings where id=p_binding for update;
 if not found or not binding.active then raise exception 'Binding inactive' using errcode='42501'; end if;
 select * into source from public.ads_reporting_snapshots where id=p_snapshot for update;
 if not found or source.account_id is distinct from binding.account_id then raise exception 'Source account mismatch' using errcode='22023'; end if;
 select * into prior from public.ads_source_handoffs where snapshot_id=p_snapshot;
 if found then
  if prior.binding_id is distinct from p_binding or prior.note is distinct from btrim(p_note) then raise exception 'Handoff already frozen' using errcode='40001'; end if;
  return prior.id;
 end if;
 insert into public.ads_source_handoffs(snapshot_id,binding_id,note,shared_by) values(p_snapshot,p_binding,btrim(p_note),auth.uid()) returning id into result;
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'ads_source_handoff',result,'INSERT',jsonb_build_object('snapshot_id',p_snapshot,'organization_id',binding.organization_id,'source_check',source.check_status,'not_published',true,'no_ledger_posting',true));
 return result;
end $$;
create function public.list_ads_source_handoffs(p_org uuid) returns jsonb
language plpgsql stable security definer set search_path='' as $$
begin
 if not public.has_ops_capability('finance.read',p_org) then raise exception 'Forbidden' using errcode='42501'; end if;
 return coalesce((select jsonb_agg(x.record order by x.shared_at desc,x.id desc) from (
 select h.id,h.shared_at,jsonb_build_object('id',h.id,'snapshot_id',s.id,'organization_id',b.organization_id,
 'account_name',s.account_name,'account_id',s.account_id,'currency',s.currency,'timezone',s.timezone,'since',s.since,'until',s.until,
 'source_check',s.check_status,'daily_spend_micros',s.daily_spend_micros::text,'period_spend_micros',s.period_spend_micros::text,
 'missing_dates',s.report->'missingDates','end_boundary',s.report->>'endBoundary',
 'daily',coalesce((select jsonb_agg(jsonb_build_object('date',d->>'date','spend_micros',d->>'spendMicros','impressions',d->>'impressions','clicks',d->>'clicks') order by d->>'date') from jsonb_array_elements(s.report->'daily') d),'[]'::jsonb),
 'source_sha256',s.report->>'rawSha256','retrieved_at',s.created_at,'shared_at',h.shared_at,'note',h.note) record
 from public.ads_source_handoffs h join public.ads_reporting_bindings b on b.id=h.binding_id
 join public.ads_reporting_snapshots s on s.id=h.snapshot_id
 where b.organization_id=p_org and b.active
 order by h.shared_at desc,h.id desc limit 20
 ) x),'[]'::jsonb);
end $$;
revoke all on function public.bind_ads_reporting_account(uuid,uuid,text),public.set_ads_binding_active(uuid,boolean,integer,text),public.share_ads_source_snapshot(uuid,uuid,text),public.list_ads_source_handoffs(uuid) from public,anon;
grant execute on function public.bind_ads_reporting_account(uuid,uuid,text),public.set_ads_binding_active(uuid,boolean,integer,text),public.share_ads_source_snapshot(uuid,uuid,text),public.list_ads_source_handoffs(uuid) to authenticated;
-- END 021_ads_source_handoff.sql

-- START 022_ads_calendar_month.sql
-- Permit complete natural months in addition to the existing seven-day source snapshots.
-- This does not approve source data, publish statements or post any wallet entry.

alter table public.ads_reporting_snapshots drop constraint ads_reporting_snapshots_check;
alter table public.ads_reporting_snapshots add constraint ads_reporting_snapshot_period check(
 until=since+6 or (
  extract(day from since)=1
  and until=(since+interval '1 month'-interval '1 day')::date
 )
);
notify pgrst, 'reload schema';
-- END 022_ads_calendar_month.sql

-- START 023_ads_operational_periods.sql
-- Bounded completed-day operational source windows; never a billing authorization.

alter table public.ads_reporting_snapshots drop constraint if exists ads_reporting_snapshot_period;
alter table public.ads_reporting_snapshots drop constraint if exists ads_reporting_snapshots_check;
alter table public.ads_reporting_snapshots add constraint ads_reporting_snapshot_period check(until between since and since+30);
notify pgrst, 'reload schema';
-- END 023_ads_operational_periods.sql

-- START 024_monthly_settlement_review.sql
-- Traceable source + quote preparation and independent review. No statement publication or wallet posting.

create table public.monthly_settlement_drafts (
 id uuid primary key default gen_random_uuid(),organization_id uuid not null references public.organizations(id),
 binding_id uuid not null references public.ads_reporting_bindings(id),snapshot_id uuid not null references public.ads_reporting_snapshots(id),
 quote_id uuid not null unique references public.agency_quote_snapshots(id),month date not null,
 source_cad_minor bigint not null check(source_cad_minor>=0),total_cny_minor bigint not null check(total_cny_minor>=0),
 agreement_reference text not null check(char_length(btrim(agreement_reference)) between 3 and 1000),
 note text not null check(char_length(btrim(note)) between 3 and 1000),
 prepared_by uuid not null references auth.users(id),prepared_at timestamptz not null default now()
);
create table public.monthly_settlement_reviews (
 draft_id uuid primary key references public.monthly_settlement_drafts(id),decision text not null check(decision in ('approved','rejected')),
 note text not null check(char_length(btrim(note)) between 3 and 1000),reviewed_by uuid not null references auth.users(id),reviewed_at timestamptz not null default now()
);
alter table public.monthly_settlement_drafts enable row level security;
alter table public.monthly_settlement_reviews enable row level security;
revoke all on public.monthly_settlement_drafts,public.monthly_settlement_reviews from public,anon,authenticated;
-- Finance reads only the whitelisted, capability-scoped RPC projection below.
create trigger immutable_monthly_draft before update or delete on public.monthly_settlement_drafts for each row execute function public.lock_posted_money();
create trigger immutable_monthly_review before update or delete on public.monthly_settlement_reviews for each row execute function public.lock_posted_money();
create function public.prepare_monthly_settlement(p_snapshot uuid,p_quote uuid,p_agreement text,p_note text) returns uuid
language plpgsql security definer set search_path='' as $$
declare s public.ads_reporting_snapshots%rowtype;b public.ads_reporting_bindings%rowtype;q public.agency_quote_snapshots%rowtype;prior public.monthly_settlement_drafts%rowtype;result uuid;cad bigint;days integer;
begin
 select * into q from public.agency_quote_snapshots where id=p_quote for update;
 if not found or not public.has_ops_capability('finance.prepare',q.organization_id) then raise exception 'Forbidden' using errcode='42501'; end if;
 if p_agreement is null or char_length(btrim(p_agreement)) not between 3 and 1000 or p_note is null or char_length(btrim(p_note)) not between 3 and 1000 then raise exception 'Agreement and note required' using errcode='22023'; end if;
 select * into prior from public.monthly_settlement_drafts where quote_id=p_quote;
 if found then
  if prior.snapshot_id<>p_snapshot or prior.prepared_by<>auth.uid() or prior.agreement_reference<>btrim(p_agreement) or prior.note<>btrim(p_note) then raise exception 'Draft already exists for quote' using errcode='40001'; end if;
  return prior.id;
 end if;
 select * into s from public.ads_reporting_snapshots where id=p_snapshot;
 if not found then raise exception 'Source unavailable' using errcode='22023'; end if;
 select * into b from public.ads_reporting_bindings where account_id=s.account_id for share;
 if not found or not b.active or b.organization_id<>q.organization_id or not exists(select 1 from public.ads_source_handoffs h where h.snapshot_id=s.id and h.binding_id=b.id) then raise exception 'Source ownership or handoff invalid' using errcode='22023'; end if;
 if exists(select 1 from public.agency_quote_lifecycle where quote_id=q.id and archived) then raise exception 'Quote archived' using errcode='40001'; end if;
 if s.currency<>'CAD' or s.since<>q.period or extract(day from s.since)<>1 or s.until<>(s.since+interval '1 month'-interval '1 day')::date or s.until>=(now() at time zone s.timezone)::date then raise exception 'Closed CAD calendar month and matching quote required' using errcode='22023'; end if;
 days:=s.until-s.since+1;
 if s.check_status<>'matched' or s.period_spend_micros is null or s.period_spend_micros<>s.daily_spend_micros
 or s.report->'missingDates' is distinct from '[]'::jsonb
 or coalesce(s.report->>'endBoundary','') not in ('exclusive','last_day_label_verified')
 or jsonb_typeof(s.report->'daily') is distinct from 'array'
 then raise exception 'Source checks incomplete' using errcode='23514'; end if;
 if jsonb_array_length(s.report->'daily')<>days
 or (select count(distinct d->>'date') from jsonb_array_elements(s.report->'daily') d)<>days
 or exists(select 1 from jsonb_array_elements(s.report->'daily') d where coalesce(d->>'date','') !~ '^\d{4}-\d{2}-\d{2}$' or d->>'date'<s.since::text or d->>'date'>s.until::text or coalesce(d->>'spendMicros','') !~ '^[0-9]{1,18}$')
 then raise exception 'Daily coverage incomplete' using errcode='23514'; end if;
 if (select sum((d->>'spendMicros')::numeric) from jsonb_array_elements(s.report->'daily') d)<>s.daily_spend_micros then raise exception 'Daily sum mismatch' using errcode='23514'; end if;
 -- Round the complete month once, half-up, from millionths to CAD cents.
 cad:=round(s.period_spend_micros/10000,0)::bigint;
 if q.private_snapshot->>'calculationVersion' is distinct from 'two-agency-v1' or coalesce(q.private_snapshot->>'sourceCadMinor','') !~ '^[0-9]{1,10}$' or coalesce(q.private_snapshot->>'finalMinor','') !~ '^[0-9]{1,18}$' then raise exception 'Quote calculation unavailable' using errcode='22023'; end if;
 if (q.private_snapshot->>'sourceCadMinor')::bigint<>cad then raise exception 'Quote source amount differs' using errcode='22023'; end if;
 insert into public.monthly_settlement_drafts(organization_id,binding_id,snapshot_id,quote_id,month,source_cad_minor,total_cny_minor,agreement_reference,note,prepared_by)
 values(q.organization_id,b.id,s.id,q.id,q.period,cad,(q.private_snapshot->>'finalMinor')::bigint,btrim(p_agreement),btrim(p_note),auth.uid()) returning id into result;
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'monthly_settlement_draft',result,'INSERT',jsonb_build_object('snapshot_id',s.id,'quote_id',q.id,'no_ledger_posting',true));
 return result;
end $$;
create function public.review_monthly_settlement(p_draft uuid,p_decision text,p_note text) returns void
language plpgsql security definer set search_path='' as $$
declare d public.monthly_settlement_drafts%rowtype;r public.monthly_settlement_reviews%rowtype;
begin
 select * into d from public.monthly_settlement_drafts where id=p_draft for update;
 if not found or not public.has_ops_capability('finance.review',d.organization_id) then raise exception 'Forbidden' using errcode='42501'; end if;
 if d.prepared_by=auth.uid() then raise exception 'Independent reviewer required' using errcode='42501'; end if;
 if p_decision is null or p_decision not in ('approved','rejected') or p_note is null or char_length(btrim(p_note)) not between 3 and 1000 then raise exception 'Review input required' using errcode='22023'; end if;
 select * into r from public.monthly_settlement_reviews where draft_id=d.id;
 if found then
  if r.decision=p_decision and r.note=btrim(p_note) and r.reviewed_by=auth.uid() then return; end if;
  raise exception 'Review already recorded' using errcode='40001';
 end if;
 perform 1 from public.ads_reporting_bindings where id=d.binding_id and active for share;
 if not found then raise exception 'Source access paused' using errcode='40001'; end if;
 -- Serialize with quote archival so a stale quote cannot be approved concurrently.
 perform 1 from public.agency_quote_snapshots where id=d.quote_id for update;
 if p_decision='approved' and exists(select 1 from public.agency_quote_lifecycle where quote_id=d.quote_id and archived) then raise exception 'Quote archived' using errcode='40001'; end if;
 insert into public.monthly_settlement_reviews(draft_id,decision,note,reviewed_by) values(d.id,p_decision,btrim(p_note),auth.uid());
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'monthly_settlement_review',d.id,'INSERT',jsonb_build_object('decision',p_decision,'no_ledger_posting',true));
end $$;
create function public.list_monthly_settlements(p_org uuid) returns jsonb language plpgsql stable security definer set search_path='' as $$
begin
 if not public.has_ops_capability('finance.read',p_org) then raise exception 'Forbidden' using errcode='42501'; end if;
 return coalesce((select jsonb_agg(x.record order by x.prepared_at desc,x.id desc) from (
 select d.id,d.prepared_at,jsonb_build_object('id',d.id,'month',d.month,'snapshot_id',d.snapshot_id,'quote_id',d.quote_id,'quote_revision',q.revision,
 'source_cad_minor',d.source_cad_minor::text,'total_cny_minor',d.total_cny_minor::text,'agreement_reference',d.agreement_reference,'note',d.note,'prepared_by',d.prepared_by,'prepared_at',d.prepared_at,
 'status',coalesce(r.decision,'pending'),'review_note',r.note,'reviewed_at',r.reviewed_at,'quote_archived',coalesce(l.archived,false)) record
 from public.monthly_settlement_drafts d join public.ads_reporting_bindings b on b.id=d.binding_id and b.active join public.agency_quote_snapshots q on q.id=d.quote_id
 left join public.monthly_settlement_reviews r on r.draft_id=d.id left join public.agency_quote_lifecycle l on l.quote_id=d.quote_id
 where d.organization_id=p_org order by d.prepared_at desc,d.id desc limit 50
 )x),'[]'::jsonb);
end $$;
revoke all on function public.prepare_monthly_settlement(uuid,uuid,text,text),public.review_monthly_settlement(uuid,text,text),public.list_monthly_settlements(uuid) from public,anon;
grant execute on function public.prepare_monthly_settlement(uuid,uuid,text,text),public.review_monthly_settlement(uuid,text,text),public.list_monthly_settlements(uuid) to authenticated;
notify pgrst,'reload schema';
-- END 024_monthly_settlement_review.sql

-- START 025_monthly_statement_posting.sql
-- Publish one reviewed monthly settlement and post its CNY ledger debit atomically.
-- Does not transfer bank funds, pay upstream agencies or change advertising budgets.

create table public.monthly_client_statements (
 id uuid primary key default gen_random_uuid(),draft_id uuid not null unique references public.monthly_settlement_drafts(id),
 organization_id uuid not null references public.organizations(id),binding_id uuid not null references public.ads_reporting_bindings(id),
 wallet_id uuid not null,month date not null,currency text not null default 'CNY' check(currency='CNY'),
 upstream_cny_minor bigint not null check(upstream_cny_minor between 0 and 9999999999),
 service_cny_minor bigint not null check(service_cny_minor between 0 and 9999999999),
 total_cny_minor bigint not null check(total_cny_minor between 0 and 9999999999),
 summary_zh text not null check(char_length(btrim(summary_zh)) between 3 and 2000),
 usage jsonb not null check(jsonb_typeof(usage)='object'),
 published_by uuid not null references auth.users(id),published_at timestamptz not null default now(),
 foreign key(wallet_id,organization_id,currency) references public.client_wallets(id,organization_id,currency),
 unique(binding_id,month),check(total_cny_minor=upstream_cny_minor+service_cny_minor)
);
alter table public.monthly_client_statements enable row level security;
revoke all on public.monthly_client_statements from public,anon,authenticated;
create trigger immutable_monthly_statement before update or delete on public.monthly_client_statements for each row execute function public.lock_posted_money();
create function public.verify_monthly_statement_posting() returns trigger language plpgsql security definer set search_path='' as $$
declare upstream numeric;service numeric;n integer;
begin
 select coalesce(-sum(amount_minor) filter(where kind='ad_spend'),0),coalesce(-sum(amount_minor) filter(where kind='service_fee'),0),count(*) into upstream,service,n
 from public.wallet_entries where wallet_id=NEW.wallet_id and source_reference='monthly-statement:'||NEW.id::text;
 if upstream<>NEW.upstream_cny_minor or service<>NEW.service_cny_minor or n<>(case when NEW.upstream_cny_minor>0 then 1 else 0 end)+(case when NEW.service_cny_minor>0 then 1 else 0 end) then raise exception 'Statement ledger posting incomplete' using errcode='23514'; end if;
 return NEW;
end $$;
revoke all on function public.verify_monthly_statement_posting() from public,anon,authenticated;
create constraint trigger complete_monthly_statement_posting after insert on public.monthly_client_statements deferrable initially deferred for each row execute function public.verify_monthly_statement_posting();
create function public.get_monthly_publication_input(p_draft uuid) returns jsonb language plpgsql stable security definer set search_path='' as $$
begin
 if not public.has_staff_access(array['admin']::text[]) then raise exception 'Forbidden' using errcode='42501'; end if;
 return (select jsonb_build_object('draft_id',d.id,'quote_id',q.id,'organization_id',q.organization_id,'period',q.period,'private_snapshot',q.private_snapshot)
 from public.monthly_settlement_drafts d join public.agency_quote_snapshots q on q.id=d.quote_id where d.id=p_draft);
end $$;
create function public.publish_monthly_statement(p_draft uuid,p_summary text,p_expected jsonb) returns uuid
language plpgsql security definer set search_path='' as $$
declare d public.monthly_settlement_drafts%rowtype;b public.ads_reporting_bindings%rowtype;q public.agency_quote_snapshots%rowtype;s public.ads_reporting_snapshots%rowtype;w public.client_wallets%rowtype;
 prior public.monthly_client_statements%rowtype;result uuid;upstream bigint;service bigint;total bigint;balance numeric;public_usage jsonb;
begin
 if not public.has_staff_access(array['admin']::text[]) then raise exception 'Forbidden' using errcode='42501'; end if;
 if p_summary is null or char_length(btrim(p_summary)) not between 3 and 2000 or p_expected is null then raise exception 'Publication input required' using errcode='22023'; end if;
 select * into d from public.monthly_settlement_drafts where id=p_draft;
 if not found then raise exception 'Draft unavailable' using errcode='22023'; end if;
 -- All app money writers lock the wallet before recording entries.
 select * into w from public.client_wallets where organization_id=d.organization_id and currency='CNY' for update;
 if not found then raise exception 'CNY wallet required' using errcode='P0002'; end if;
 select * into d from public.monthly_settlement_drafts where id=p_draft for update;
 select * into q from public.agency_quote_snapshots where id=d.quote_id for update;
 if q.private_snapshot is distinct from p_expected then raise exception 'Quote changed' using errcode='40001'; end if;
 select * into prior from public.monthly_client_statements where draft_id=d.id;
 if found then
  if prior.summary_zh<>btrim(p_summary) then raise exception 'Published statement is immutable' using errcode='40001'; end if;
  return prior.id;
 end if;
 if not exists(select 1 from public.monthly_settlement_reviews where draft_id=d.id and decision='approved' and reviewed_by<>d.prepared_by) then raise exception 'Independent approval required' using errcode='23514'; end if;
 if exists(select 1 from public.agency_quote_lifecycle where quote_id=q.id and archived) then raise exception 'Quote archived' using errcode='40001'; end if;
 select * into b from public.ads_reporting_bindings where id=d.binding_id for share;
 if not found or not b.active or b.organization_id<>d.organization_id then raise exception 'Source access paused or changed' using errcode='40001'; end if;
 if exists(select 1 from public.monthly_client_statements where binding_id=b.id and month=d.month)
 or exists(select 1 from public.monthly_ad_reports where ad_account_id=b.ad_account_id and month=d.month and published_at is not null) then raise exception 'Account month already published' using errcode='23505'; end if;
 select * into s from public.ads_reporting_snapshots where id=d.snapshot_id;
 if s.account_id<>b.account_id or s.currency<>'CAD' or s.since<>d.month or s.until<>(s.since+interval '1 month'-interval '1 day')::date
 or s.check_status<>'matched' or s.period_spend_micros is null or s.period_spend_micros<>s.daily_spend_micros
 or s.report->'missingDates' is distinct from '[]'::jsonb or coalesce(s.report->>'endBoundary','') not in ('exclusive','last_day_label_verified')
 or not exists(select 1 from public.ads_source_handoffs where snapshot_id=s.id and binding_id=b.id) then raise exception 'Source is not ready' using errcode='23514'; end if;
 if q.organization_id<>d.organization_id or q.period<>d.month or q.private_snapshot->>'sourceCadMinor' is distinct from d.source_cad_minor::text
 or round(s.period_spend_micros/10000,0)::bigint<>d.source_cad_minor then raise exception 'Settlement source mismatch' using errcode='23514'; end if;
 if coalesce(q.private_snapshot->>'upstreamCnyMinor','') !~ '^[0-9]{1,10}$' or coalesce(q.private_snapshot->>'chinaFeeCnyMinor','') !~ '^[0-9]{1,10}$'
 or coalesce(q.private_snapshot->>'customerCostMinor','') !~ '^[0-9]{1,10}$' or coalesce(q.private_snapshot->>'finalMinor','') !~ '^[0-9]{1,10}$' then raise exception 'Quote totals invalid' using errcode='22023'; end if;
 upstream:=(q.private_snapshot->>'upstreamCnyMinor')::bigint;
 service:=(q.private_snapshot->>'chinaFeeCnyMinor')::bigint+(q.private_snapshot->>'customerCostMinor')::bigint;
 total:=(q.private_snapshot->>'finalMinor')::bigint;
 if total<>d.total_cny_minor or total<>upstream+service or total>9999999999 or service>9999999999 then raise exception 'Settlement totals invalid' using errcode='23514'; end if;
 select coalesce(sum(amount_minor),0) into balance from public.wallet_entries where wallet_id=w.id;
 if balance<total then raise exception 'Insufficient posted balance' using errcode='P0003'; end if;
 if exists(select 1 from jsonb_array_elements(s.report->'daily') v where coalesce(v->>'impressions','') !~ '^[0-9]{1,16}$' or coalesce(v->>'clicks','') !~ '^[0-9]{1,16}$') then raise exception 'Usage metrics invalid' using errcode='23514'; end if;
 -- Only public service-usage metrics are copied, never CAD cost, FX or upstream margins.
 select jsonb_build_object('account_name',s.account_name,'since',s.since,'until',s.until,'timezone',s.timezone,
 'impressions',sum((v->>'impressions')::numeric)::text,'clicks',sum((v->>'clicks')::numeric)::text,
 'daily',jsonb_agg(jsonb_build_object('date',v->>'date','impressions',v->>'impressions','clicks',v->>'clicks') order by v->>'date')) into public_usage
 from jsonb_array_elements(s.report->'daily') v;
 insert into public.monthly_client_statements(draft_id,organization_id,binding_id,wallet_id,month,upstream_cny_minor,service_cny_minor,total_cny_minor,summary_zh,usage,published_by)
 values(d.id,d.organization_id,b.id,w.id,d.month,upstream,service,total,btrim(p_summary),public_usage,auth.uid()) returning id into result;
 if upstream>0 then insert into public.wallet_entries(wallet_id,organization_id,currency,kind,amount_minor,description,source_reference)
 values(w.id,w.organization_id,'CNY','ad_spend',-upstream,'月度广告及执行服务 / Monthly advertising and execution','monthly-statement:'||result::text); end if;
 if service>0 then insert into public.wallet_entries(wallet_id,organization_id,currency,kind,amount_minor,description,source_reference)
 values(w.id,w.organization_id,'CNY','service_fee',-service,'约定运营服务及其他费用 / Agreed operating and other fees','monthly-statement:'||result::text); end if;
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'monthly_client_statement',result,'INSERT',jsonb_build_object('draft_id',d.id,'total_cny_minor',total::text,'atomic_ledger_posting',true));
 return result;
end $$;
create function public.list_monthly_statement_receipts(p_org uuid) returns jsonb language plpgsql stable security definer set search_path='' as $$
begin
 if not public.has_ops_capability('finance.read',p_org) then raise exception 'Forbidden' using errcode='42501'; end if;
 return coalesce((select jsonb_agg(jsonb_build_object('id',id,'draft_id',draft_id,'month',month,'total_cny_minor',total_cny_minor::text,'published_at',published_at) order by published_at desc)
 from (select * from public.monthly_client_statements where organization_id=p_org order by published_at desc limit 50)s),'[]'::jsonb);
end $$;
create function public.get_client_monthly_statements() returns jsonb language sql stable security definer set search_path='' as $$
 select coalesce(jsonb_agg(jsonb_build_object('id',s.id,'organization_name',o.name,'month',s.month,'currency',s.currency,
 'advertising_service_minor',s.upstream_cny_minor::text,'operating_other_minor',s.service_cny_minor::text,'total_minor',s.total_cny_minor::text,
 'summary_zh',s.summary_zh,'usage',s.usage,'published_at',s.published_at) order by s.month desc,s.published_at desc),'[]'::jsonb)
 from (select * from public.monthly_client_statements where public.has_finance_access(organization_id) order by month desc,published_at desc limit 100)s
 join public.organizations o on o.id=s.organization_id;
$$;
revoke all on function public.get_monthly_publication_input(uuid),public.publish_monthly_statement(uuid,text,jsonb),public.list_monthly_statement_receipts(uuid),public.get_client_monthly_statements() from public,anon;
grant execute on function public.get_monthly_publication_input(uuid),public.publish_monthly_statement(uuid,text,jsonb),public.list_monthly_statement_receipts(uuid),public.get_client_monthly_statements() to authenticated;
notify pgrst,'reload schema';
-- END 025_monthly_statement_posting.sql

-- START 026_monthly_activity_coverage.sql
-- Whole-month coverage is separate from raw API rows. No missing row is silently rewritten.

create table public.ads_monthly_coverage_checks (
 id uuid primary key default gen_random_uuid(),snapshot_id uuid not null references public.ads_reporting_snapshots(id),
 request_id uuid not null,prepared_by uuid not null references auth.users(id),prepared_at timestamptz not null default now(),
 kind text not null check(kind in ('activity','zero','not_active')),amount_micros numeric(18,0) not null check(amount_micros>=0),
 impressions numeric(16,0) not null check(impressions>=0),clicks numeric(16,0) not null check(clicks>=0),
 evidence_reference text not null check(char_length(btrim(evidence_reference)) between 3 and 1000),
 evidence_sha256 text not null check(evidence_sha256 ~ '^[a-f0-9]{64}$'),active_from date,
 note text not null check(char_length(btrim(note)) between 3 and 1000),unique(prepared_by,request_id),unique(id,snapshot_id)
);
create table public.ads_monthly_coverage_reviews (
 check_id uuid primary key,snapshot_id uuid not null,decision text not null check(decision in ('approved','rejected')),
 reviewed_by uuid not null references auth.users(id),reviewed_at timestamptz not null default now(),note text not null check(char_length(btrim(note)) between 3 and 1000),
 foreign key(check_id,snapshot_id) references public.ads_monthly_coverage_checks(id,snapshot_id)
);
create unique index one_approved_ads_month_coverage on public.ads_monthly_coverage_reviews(snapshot_id) where decision='approved';
alter table public.ads_monthly_coverage_checks enable row level security;
alter table public.ads_monthly_coverage_reviews enable row level security;
revoke all on public.ads_monthly_coverage_checks,public.ads_monthly_coverage_reviews from public,anon,authenticated;
create trigger immutable_coverage_check before update or delete on public.ads_monthly_coverage_checks for each row execute function public.lock_posted_money();
create trigger immutable_coverage_review before update or delete on public.ads_monthly_coverage_reviews for each row execute function public.lock_posted_money();
alter table public.monthly_settlement_drafts add column coverage_kind text not null default 'complete_rows';
alter table public.monthly_settlement_drafts add column coverage_check_id uuid references public.ads_monthly_coverage_checks(id);
create function public.resolve_ads_month(p_snapshot uuid) returns jsonb language plpgsql stable security definer set search_path='' as $$
declare s public.ads_reporting_snapshots%rowtype;proof public.ads_monthly_coverage_checks%rowtype;n integer;amount numeric;imps numeric;clicks numeric;kind text;normalized jsonb;base jsonb;full_bounds boolean;has_counts boolean;
begin
 select * into s from public.ads_reporting_snapshots where id=p_snapshot;
 if not found or s.currency<>'CAD' or extract(day from s.since)<>1 or s.until<>(s.since+interval '1 month'-interval '1 day')::date or s.until>=(now() at time zone s.timezone)::date then return jsonb_build_object('ready',false,'valid',false,'reason','not_closed_cad_month');end if;
 if jsonb_typeof(s.report->'daily') is distinct from 'array' then return jsonb_build_object('ready',false,'valid',false,'reason','invalid_daily');end if;
 if exists(select 1 from jsonb_array_elements(s.report->'daily') d where coalesce(d->>'date','') !~ '^\d{4}-\d{2}-\d{2}$' or d->>'date'<s.since::text or d->>'date'>s.until::text or coalesce(d->>'spendMicros','') !~ '^[0-9]{1,18}$' or coalesce(d->>'impressions','') !~ '^[0-9]{1,16}$' or coalesce(d->>'clicks','') !~ '^[0-9]{1,16}$')
 or (select count(distinct d->>'date') from jsonb_array_elements(s.report->'daily')d)<>jsonb_array_length(s.report->'daily') then return jsonb_build_object('ready',false,'valid',false,'reason','invalid_daily');end if;
 select count(*),coalesce(sum((d->>'spendMicros')::numeric),0),coalesce(sum((d->>'impressions')::numeric),0),coalesce(sum((d->>'clicks')::numeric),0) into n,amount,imps,clicks from jsonb_array_elements(s.report->'daily')d;
 if jsonb_typeof(s.report->'missingDates') is distinct from 'array' or s.report->'missingDates' is distinct from
 (select coalesce(jsonb_agg(g.day::date::text order by g.day),'[]'::jsonb) from generate_series(s.since::timestamp,s.until::timestamp,interval '1 day')g(day) where not exists(select 1 from jsonb_array_elements(s.report->'daily')d where d->>'date'=g.day::date::text))
 then return jsonb_build_object('ready',false,'valid',false,'reason','invalid_missing_dates');end if;
 base:=jsonb_build_object('valid',true,'observed_amount_micros',amount::text,'observed_impressions',imps::text,'observed_clicks',clicks::text);
 if amount<>s.daily_spend_micros or (s.period_spend_micros is not null and amount<>s.period_spend_micros) then return base||jsonb_build_object('valid',false,'ready',false,'reason','amount_difference');end if;
 has_counts:=coalesce(s.report->>'periodImpressions','') ~ '^[0-9]{1,16}$' and coalesce(s.report->>'periodClicks','') ~ '^[0-9]{1,16}$';
 if ((s.report->>'periodImpressions' is not null or s.report->>'periodClicks' is not null) and not has_counts) then return jsonb_build_object('valid',false,'ready',false,'reason','invalid_period_metrics');end if;
 if has_counts and ((s.report->>'periodImpressions')::numeric<>imps or (s.report->>'periodClicks')::numeric<>clicks) then return base||jsonb_build_object('valid',false,'ready',false,'reason','metric_difference');end if;
 full_bounds:=coalesce(s.report->>'startBoundary','requested')='requested' and coalesce(s.report->>'endBoundary','') in ('exclusive','last_day_label_verified')
 and ((s.report#>>'{periodRange,since}'=s.since::text) or (s.report->'periodRange' is null and n=s.until-s.since+1))
 and (s.report->'periodRange' is null or s.report#>>'{periodRange,until}'=case when s.report->>'endBoundary'='exclusive' then (s.until+1)::text else s.until::text end);
 if full_bounds and s.period_spend_micros is not null and ((n=s.until-s.since+1 and s.check_status='matched') or has_counts) then kind:=case when n=s.until-s.since+1 then 'complete_rows' else 'aggregate_verified' end;
 else
  select c.* into proof from public.ads_monthly_coverage_checks c join public.ads_monthly_coverage_reviews r on r.check_id=c.id and r.decision='approved' where c.snapshot_id=s.id order by r.reviewed_at desc limit 1;
  if not found then return base||jsonb_build_object('ready',false,'reason','external_confirmation_required');end if;
  if proof.amount_micros<>amount or proof.impressions<>imps or proof.clicks<>clicks then return base||jsonb_build_object('valid',false,'ready',false,'reason','proof_difference');end if;
  kind:=case proof.kind when 'activity' then 'reviewed_activity' when 'zero' then 'reviewed_zero' else 'not_active' end;
 end if;
 select jsonb_agg(jsonb_build_object('date',g.day::date::text,'spendMicros',coalesce(d->>'spendMicros','0'),'impressions',coalesce(d->>'impressions','0'),'clicks',coalesce(d->>'clicks','0'),
 'origin',case when d is not null then 'api' when kind='aggregate_verified' then 'aggregate_zero' when kind='not_active' then 'not_active' else 'reviewed_no_activity' end) order by g.day)
 into normalized from generate_series(s.since::timestamp,s.until::timestamp,interval '1 day')g(day)
 left join lateral(select value d from jsonb_array_elements(s.report->'daily') where value->>'date'=g.day::date::text)x on true;
 return base||jsonb_build_object('ready',true,'reason','verified','coverage_kind',kind,'coverage_check_id',proof.id,'amount_micros',amount::text,'impressions',imps::text,'clicks',clicks::text,'daily',normalized);
end $$;
revoke all on function public.resolve_ads_month(uuid) from public,anon,authenticated;
create function public.submit_ads_month_coverage(p_snapshot uuid,p_request uuid,p_kind text,p_amount text,p_impressions text,p_clicks text,p_evidence text,p_hash text,p_active_from date,p_note text) returns uuid
language plpgsql security definer set search_path='' as $$
declare s public.ads_reporting_snapshots%rowtype;b public.ads_reporting_bindings%rowtype;resolved jsonb;prior public.ads_monthly_coverage_checks%rowtype;result uuid;
begin
 select * into s from public.ads_reporting_snapshots where id=p_snapshot;
 select * into b from public.ads_reporting_bindings where account_id=s.account_id for share;
 if not found or not b.active or not public.has_ops_capability('finance.prepare',b.organization_id) then raise exception 'Forbidden' using errcode='42501';end if;
 if not exists(select 1 from public.ads_source_handoffs where snapshot_id=s.id and binding_id=b.id) then raise exception 'Source handoff required' using errcode='22023';end if;
 if p_request is null or p_kind is null or p_kind not in ('activity','zero','not_active') or coalesce(p_amount,'') !~ '^[0-9]{1,18}$' or coalesce(p_impressions,'') !~ '^[0-9]{1,16}$' or coalesce(p_clicks,'') !~ '^[0-9]{1,16}$'
 or p_evidence is null or char_length(btrim(p_evidence)) not between 3 and 1000 or coalesce(p_hash,'') !~ '^[a-f0-9]{64}$' or p_note is null or char_length(btrim(p_note)) not between 3 and 1000 then raise exception 'Coverage evidence required' using errcode='22023';end if;
 resolved:=public.resolve_ads_month(s.id);
 if coalesce((resolved->>'valid')::boolean,false) is not true or (resolved->>'observed_amount_micros')::numeric<>p_amount::numeric or (resolved->>'observed_impressions')::numeric<>p_impressions::numeric or (resolved->>'observed_clicks')::numeric<>p_clicks::numeric then raise exception 'Source and official evidence totals must agree' using errcode='23514';end if;
 if (p_kind in ('zero','not_active') and (p_amount::numeric<>0 or p_impressions::numeric<>0 or p_clicks::numeric<>0)) or (p_kind='activity' and p_amount::numeric=0 and p_impressions::numeric=0 and p_clicks::numeric=0)
 or (p_kind='not_active' and (p_active_from is null or p_active_from<=s.until or p_active_from>(now() at time zone s.timezone)::date)) or (p_kind<>'not_active' and p_active_from is not null) then raise exception 'Coverage classification invalid' using errcode='22023';end if;
 perform pg_advisory_xact_lock(hashtextextended(auth.uid()::text||p_request::text,0));
 select * into prior from public.ads_monthly_coverage_checks where prepared_by=auth.uid() and request_id=p_request;
 if found then
  if prior.snapshot_id<>s.id or prior.kind<>p_kind or prior.amount_micros<>p_amount::numeric or prior.impressions<>p_impressions::numeric or prior.clicks<>p_clicks::numeric or prior.evidence_reference<>btrim(p_evidence) or prior.evidence_sha256<>p_hash or prior.active_from is distinct from p_active_from or prior.note<>btrim(p_note) then raise exception 'Coverage request changed' using errcode='40001';end if;
  return prior.id;
 end if;
 insert into public.ads_monthly_coverage_checks(snapshot_id,request_id,prepared_by,kind,amount_micros,impressions,clicks,evidence_reference,evidence_sha256,active_from,note)
 values(s.id,p_request,auth.uid(),p_kind,p_amount::numeric,p_impressions::numeric,p_clicks::numeric,btrim(p_evidence),p_hash,p_active_from,btrim(p_note)) returning id into result;
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'ads_month_coverage',result,'INSERT',jsonb_build_object('snapshot_id',s.id,'kind',p_kind));
 return result;
end $$;
create function public.review_ads_month_coverage(p_check uuid,p_decision text,p_note text) returns void language plpgsql security definer set search_path='' as $$
declare c public.ads_monthly_coverage_checks%rowtype;b public.ads_reporting_bindings%rowtype;prior public.ads_monthly_coverage_reviews%rowtype;
begin
 select * into c from public.ads_monthly_coverage_checks where id=p_check;
 select b1.* into b from public.ads_reporting_bindings b1 join public.ads_reporting_snapshots s on s.account_id=b1.account_id where s.id=c.snapshot_id for share of b1;
 if not found or not b.active or not public.has_ops_capability('finance.review',b.organization_id) or c.prepared_by=auth.uid() then raise exception 'Independent authorized reviewer required' using errcode='42501';end if;
 if p_decision is null or p_decision not in ('approved','rejected') or p_note is null or char_length(btrim(p_note)) not between 3 and 1000 then raise exception 'Review required' using errcode='22023';end if;
 perform pg_advisory_xact_lock(hashtextextended(c.snapshot_id::text,260026));
 select * into prior from public.ads_monthly_coverage_reviews where check_id=c.id;
 if found then if prior.decision=p_decision and prior.note=btrim(p_note) and prior.reviewed_by=auth.uid() then return;end if;raise exception 'Review changed' using errcode='40001';end if;
 if p_decision='approved' and exists(select 1 from public.ads_monthly_coverage_checks c2 join public.ads_monthly_coverage_reviews r on r.check_id=c2.id and r.decision='approved' where c2.snapshot_id=c.snapshot_id) then raise exception 'Snapshot coverage already approved' using errcode='40001';end if;
 insert into public.ads_monthly_coverage_reviews(check_id,snapshot_id,decision,reviewed_by,note) values(c.id,c.snapshot_id,p_decision,auth.uid(),btrim(p_note));
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'ads_month_coverage_review',c.id,'INSERT',jsonb_build_object('decision',p_decision));
end $$;
create function public.list_ads_month_coverage(p_org uuid) returns jsonb language plpgsql stable security definer set search_path='' as $$
begin
 if not public.has_ops_capability('finance.read',p_org) then raise exception 'Forbidden' using errcode='42501';end if;
 return coalesce((select jsonb_agg(x.record order by x.prepared_at desc,x.id desc) from (
 select c.id,c.prepared_at,jsonb_build_object('id',c.id,'snapshot_id',c.snapshot_id,'account_name',s.account_name,'currency',s.currency,'since',s.since,'until',s.until,'timezone',s.timezone,'kind',c.kind,'amount_micros',c.amount_micros::text,'impressions',c.impressions::text,'clicks',c.clicks::text,'evidence_reference',c.evidence_reference,'evidence_sha256',c.evidence_sha256,'active_from',c.active_from,'note',c.note,'prepared_by',c.prepared_by,'status',coalesce(r.decision,'pending'),'review_note',r.note) record
 from public.ads_monthly_coverage_checks c join public.ads_reporting_snapshots s on s.id=c.snapshot_id join public.ads_reporting_bindings b on b.account_id=s.account_id and b.active and b.organization_id=p_org
 left join public.ads_monthly_coverage_reviews r on r.check_id=c.id order by c.prepared_at desc,c.id desc limit 50)x),'[]'::jsonb);
end $$;
revoke all on function public.submit_ads_month_coverage(uuid,uuid,text,text,text,text,text,text,date,text),public.review_ads_month_coverage(uuid,text,text),public.list_ads_month_coverage(uuid) from public,anon;
grant execute on function public.submit_ads_month_coverage(uuid,uuid,text,text,text,text,text,text,date,text),public.review_ads_month_coverage(uuid,text,text),public.list_ads_month_coverage(uuid) to authenticated;

create or replace function public.prepare_monthly_settlement(p_snapshot uuid,p_quote uuid,p_agreement text,p_note text) returns uuid
language plpgsql security definer set search_path='' as $$
declare s public.ads_reporting_snapshots%rowtype;b public.ads_reporting_bindings%rowtype;q public.agency_quote_snapshots%rowtype;prior public.monthly_settlement_drafts%rowtype;result uuid;cad bigint;days integer;effective jsonb;
begin
 select * into q from public.agency_quote_snapshots where id=p_quote for update;
 if not found or not public.has_ops_capability('finance.prepare',q.organization_id) then raise exception 'Forbidden' using errcode='42501'; end if;
 if p_agreement is null or char_length(btrim(p_agreement)) not between 3 and 1000 or p_note is null or char_length(btrim(p_note)) not between 3 and 1000 then raise exception 'Agreement and note required' using errcode='22023'; end if;
 select * into prior from public.monthly_settlement_drafts where quote_id=p_quote;
 if found then
  if prior.snapshot_id<>p_snapshot or prior.prepared_by<>auth.uid() or prior.agreement_reference<>btrim(p_agreement) or prior.note<>btrim(p_note) then raise exception 'Draft already exists for quote' using errcode='40001'; end if;
  return prior.id;
 end if;
 select * into s from public.ads_reporting_snapshots where id=p_snapshot;
 if not found then raise exception 'Source unavailable' using errcode='22023'; end if;
 select * into b from public.ads_reporting_bindings where account_id=s.account_id for share;
 if not found or not b.active or b.organization_id<>q.organization_id or not exists(select 1 from public.ads_source_handoffs h where h.snapshot_id=s.id and h.binding_id=b.id) then raise exception 'Source ownership or handoff invalid' using errcode='22023'; end if;
 if exists(select 1 from public.agency_quote_lifecycle where quote_id=q.id and archived) then raise exception 'Quote archived' using errcode='40001'; end if;
 if s.currency<>'CAD' or s.since<>q.period or extract(day from s.since)<>1 or s.until<>(s.since+interval '1 month'-interval '1 day')::date or s.until>=(now() at time zone s.timezone)::date then raise exception 'Closed CAD calendar month and matching quote required' using errcode='22023'; end if;
 days:=s.until-s.since+1;
 effective:=public.resolve_ads_month(s.id);
 if coalesce((effective->>'ready')::boolean,false) is not true then raise exception 'Monthly coverage incomplete or not verified' using errcode='23514';end if;
 s.check_status:='matched';s.daily_spend_micros:=(effective->>'amount_micros')::numeric;s.period_spend_micros:=s.daily_spend_micros;
 s.report:=s.report||jsonb_build_object('daily',effective->'daily','missingDates','[]'::jsonb,'endBoundary','exclusive');

 if s.check_status<>'matched' or s.period_spend_micros is null or s.period_spend_micros<>s.daily_spend_micros
 or s.report->'missingDates' is distinct from '[]'::jsonb
 or coalesce(s.report->>'endBoundary','') not in ('exclusive','last_day_label_verified')
 or jsonb_typeof(s.report->'daily') is distinct from 'array'
 then raise exception 'Source checks incomplete' using errcode='23514'; end if;
 if jsonb_array_length(s.report->'daily')<>days
 or (select count(distinct d->>'date') from jsonb_array_elements(s.report->'daily') d)<>days
 or exists(select 1 from jsonb_array_elements(s.report->'daily') d where coalesce(d->>'date','') !~ '^\d{4}-\d{2}-\d{2}$' or d->>'date'<s.since::text or d->>'date'>s.until::text or coalesce(d->>'spendMicros','') !~ '^[0-9]{1,18}$')
 then raise exception 'Daily coverage incomplete' using errcode='23514'; end if;
 if (select sum((d->>'spendMicros')::numeric) from jsonb_array_elements(s.report->'daily') d)<>s.daily_spend_micros then raise exception 'Daily sum mismatch' using errcode='23514'; end if;
 -- Round the complete month once, half-up, from millionths to CAD cents.
 cad:=round(s.period_spend_micros/10000,0)::bigint;
 if q.private_snapshot->>'calculationVersion' is distinct from 'two-agency-v1' or coalesce(q.private_snapshot->>'sourceCadMinor','') !~ '^[0-9]{1,10}$' or coalesce(q.private_snapshot->>'finalMinor','') !~ '^[0-9]{1,18}$' then raise exception 'Quote calculation unavailable' using errcode='22023'; end if;
 if (q.private_snapshot->>'sourceCadMinor')::bigint<>cad then raise exception 'Quote source amount differs' using errcode='22023'; end if;
 insert into public.monthly_settlement_drafts(organization_id,binding_id,snapshot_id,quote_id,month,source_cad_minor,total_cny_minor,agreement_reference,note,prepared_by,coverage_kind,coverage_check_id)
 values(q.organization_id,b.id,s.id,q.id,q.period,cad,(q.private_snapshot->>'finalMinor')::bigint,btrim(p_agreement),btrim(p_note),auth.uid(),effective->>'coverage_kind',(effective->>'coverage_check_id')::uuid) returning id into result;
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'monthly_settlement_draft',result,'INSERT',jsonb_build_object('snapshot_id',s.id,'quote_id',q.id,'no_ledger_posting',true));
 return result;
end $$;
create or replace function public.publish_monthly_statement(p_draft uuid,p_summary text,p_expected jsonb) returns uuid
language plpgsql security definer set search_path='' as $$
declare d public.monthly_settlement_drafts%rowtype;b public.ads_reporting_bindings%rowtype;q public.agency_quote_snapshots%rowtype;s public.ads_reporting_snapshots%rowtype;w public.client_wallets%rowtype;
 prior public.monthly_client_statements%rowtype;result uuid;upstream bigint;service bigint;total bigint;balance numeric;public_usage jsonb;effective jsonb;
begin
 if not public.has_staff_access(array['admin']::text[]) then raise exception 'Forbidden' using errcode='42501'; end if;
 if p_summary is null or char_length(btrim(p_summary)) not between 3 and 2000 or p_expected is null then raise exception 'Publication input required' using errcode='22023'; end if;
 select * into d from public.monthly_settlement_drafts where id=p_draft;
 if not found then raise exception 'Draft unavailable' using errcode='22023'; end if;
 -- All app money writers lock the wallet before recording entries.
 select * into w from public.client_wallets where organization_id=d.organization_id and currency='CNY' for update;
 if not found then raise exception 'CNY wallet required' using errcode='P0002'; end if;
 select * into d from public.monthly_settlement_drafts where id=p_draft for update;
 select * into q from public.agency_quote_snapshots where id=d.quote_id for update;
 if q.private_snapshot is distinct from p_expected then raise exception 'Quote changed' using errcode='40001'; end if;
 select * into prior from public.monthly_client_statements where draft_id=d.id;
 if found then
  if prior.summary_zh<>btrim(p_summary) then raise exception 'Published statement is immutable' using errcode='40001'; end if;
  return prior.id;
 end if;
 if not exists(select 1 from public.monthly_settlement_reviews where draft_id=d.id and decision='approved' and reviewed_by<>d.prepared_by) then raise exception 'Independent approval required' using errcode='23514'; end if;
 if exists(select 1 from public.agency_quote_lifecycle where quote_id=q.id and archived) then raise exception 'Quote archived' using errcode='40001'; end if;
 select * into b from public.ads_reporting_bindings where id=d.binding_id for share;
 if not found or not b.active or b.organization_id<>d.organization_id then raise exception 'Source access paused or changed' using errcode='40001'; end if;
 if exists(select 1 from public.monthly_client_statements where binding_id=b.id and month=d.month)
 or exists(select 1 from public.monthly_ad_reports where ad_account_id=b.ad_account_id and month=d.month and published_at is not null) then raise exception 'Account month already published' using errcode='23505'; end if;
 select * into s from public.ads_reporting_snapshots where id=d.snapshot_id;
 effective:=public.resolve_ads_month(s.id);
 if coalesce((effective->>'ready')::boolean,false) is not true then raise exception 'Monthly coverage incomplete or not verified' using errcode='23514';end if;
 s.check_status:='matched';s.daily_spend_micros:=(effective->>'amount_micros')::numeric;s.period_spend_micros:=s.daily_spend_micros;
 s.report:=s.report||jsonb_build_object('daily',effective->'daily','missingDates','[]'::jsonb,'endBoundary','exclusive');

 if d.coverage_check_id is distinct from (effective->>'coverage_check_id')::uuid then raise exception 'Coverage proof differs from preparation' using errcode='40001';end if;
 if s.account_id<>b.account_id or s.currency<>'CAD' or s.since<>d.month or s.until<>(s.since+interval '1 month'-interval '1 day')::date
 or s.check_status<>'matched' or s.period_spend_micros is null or s.period_spend_micros<>s.daily_spend_micros
 or s.report->'missingDates' is distinct from '[]'::jsonb or coalesce(s.report->>'endBoundary','') not in ('exclusive','last_day_label_verified')
 or not exists(select 1 from public.ads_source_handoffs where snapshot_id=s.id and binding_id=b.id) then raise exception 'Source is not ready' using errcode='23514'; end if;
 if q.organization_id<>d.organization_id or q.period<>d.month or q.private_snapshot->>'sourceCadMinor' is distinct from d.source_cad_minor::text
 or round(s.period_spend_micros/10000,0)::bigint<>d.source_cad_minor then raise exception 'Settlement source mismatch' using errcode='23514'; end if;
 if coalesce(q.private_snapshot->>'upstreamCnyMinor','') !~ '^[0-9]{1,10}$' or coalesce(q.private_snapshot->>'chinaFeeCnyMinor','') !~ '^[0-9]{1,10}$'
 or coalesce(q.private_snapshot->>'customerCostMinor','') !~ '^[0-9]{1,10}$' or coalesce(q.private_snapshot->>'finalMinor','') !~ '^[0-9]{1,10}$' then raise exception 'Quote totals invalid' using errcode='22023'; end if;
 upstream:=(q.private_snapshot->>'upstreamCnyMinor')::bigint;
 service:=(q.private_snapshot->>'chinaFeeCnyMinor')::bigint+(q.private_snapshot->>'customerCostMinor')::bigint;
 total:=(q.private_snapshot->>'finalMinor')::bigint;
 if total<>d.total_cny_minor or total<>upstream+service or total>9999999999 or service>9999999999 then raise exception 'Settlement totals invalid' using errcode='23514'; end if;
 select coalesce(sum(amount_minor),0) into balance from public.wallet_entries where wallet_id=w.id;
 if balance<total then raise exception 'Insufficient posted balance' using errcode='P0003'; end if;
 if exists(select 1 from jsonb_array_elements(s.report->'daily') v where coalesce(v->>'impressions','') !~ '^[0-9]{1,16}$' or coalesce(v->>'clicks','') !~ '^[0-9]{1,16}$') then raise exception 'Usage metrics invalid' using errcode='23514'; end if;
 -- Only public service-usage metrics are copied, never CAD cost, FX or upstream margins.
 select jsonb_build_object('account_name',s.account_name,'since',s.since,'until',s.until,'timezone',s.timezone,'coverage_kind',effective->>'coverage_kind',
 'impressions',sum((v->>'impressions')::numeric)::text,'clicks',sum((v->>'clicks')::numeric)::text,
 'daily',jsonb_agg(jsonb_build_object('date',v->>'date','impressions',v->>'impressions','clicks',v->>'clicks','origin',v->>'origin') order by v->>'date')) into public_usage
 from jsonb_array_elements(s.report->'daily') v;
 insert into public.monthly_client_statements(draft_id,organization_id,binding_id,wallet_id,month,upstream_cny_minor,service_cny_minor,total_cny_minor,summary_zh,usage,published_by)
 values(d.id,d.organization_id,b.id,w.id,d.month,upstream,service,total,btrim(p_summary),public_usage,auth.uid()) returning id into result;
 if upstream>0 then insert into public.wallet_entries(wallet_id,organization_id,currency,kind,amount_minor,description,source_reference)
 values(w.id,w.organization_id,'CNY','ad_spend',-upstream,'月度广告及执行服务 / Monthly advertising and execution','monthly-statement:'||result::text); end if;
 if service>0 then insert into public.wallet_entries(wallet_id,organization_id,currency,kind,amount_minor,description,source_reference)
 values(w.id,w.organization_id,'CNY','service_fee',-service,'约定运营服务及其他费用 / Agreed operating and other fees','monthly-statement:'||result::text); end if;
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'monthly_client_statement',result,'INSERT',jsonb_build_object('draft_id',d.id,'total_cny_minor',total::text,'atomic_ledger_posting',true));
 return result;
end $$;
create or replace function public.list_ads_source_handoffs(p_org uuid) returns jsonb
language plpgsql stable security definer set search_path='' as $$
begin
 if not public.has_ops_capability('finance.read',p_org) then raise exception 'Forbidden' using errcode='42501'; end if;
 return coalesce((select jsonb_agg(x.record order by x.shared_at desc,x.id desc) from (
 select h.id,h.shared_at,jsonb_build_object('id',h.id,'snapshot_id',s.id,'organization_id',b.organization_id,
 'account_name',s.account_name,'account_id',s.account_id,'currency',s.currency,'timezone',s.timezone,'since',s.since,'until',s.until,
 'source_check',s.check_status,'daily_spend_micros',s.daily_spend_micros::text,'period_spend_micros',s.period_spend_micros::text,
 'settlement_ready',(resolved.value->>'ready')::boolean,'coverage_kind',resolved.value->>'coverage_kind','coverage_reason',resolved.value->>'reason','coverage_valid',(resolved.value->>'valid')::boolean,'effective_amount_micros',resolved.value->>'amount_micros','observed_impressions',resolved.value->>'observed_impressions','observed_clicks',resolved.value->>'observed_clicks','effective_daily',resolved.value->'daily','coverage_check_id',resolved.value->>'coverage_check_id','missing_dates',s.report->'missingDates','end_boundary',s.report->>'endBoundary',
 'daily',coalesce((select jsonb_agg(jsonb_build_object('date',d->>'date','spend_micros',d->>'spendMicros','impressions',d->>'impressions','clicks',d->>'clicks') order by d->>'date') from jsonb_array_elements(s.report->'daily') d),'[]'::jsonb),
 'source_sha256',s.report->>'rawSha256','retrieved_at',s.created_at,'shared_at',h.shared_at,'note',h.note) record
 from public.ads_source_handoffs h join public.ads_reporting_bindings b on b.id=h.binding_id
 join public.ads_reporting_snapshots s on s.id=h.snapshot_id
 cross join lateral(select public.resolve_ads_month(s.id) value offset 0)resolved
 where b.organization_id=p_org and b.active
 order by h.shared_at desc,h.id desc limit 20
 ) x),'[]'::jsonb);
end $$;
notify pgrst,'reload schema';
-- END 026_monthly_activity_coverage.sql

-- START 027_month_close_workbench.sql
-- Read-only, month-scoped internal workflow overview. No source collection or money writes.

create function public.get_month_close_overview(p_org uuid,p_month date) returns jsonb
language plpgsql stable security definer set search_path='' as $$
declare b record;s public.ads_reporting_snapshots%rowtype;latest_source public.ads_reporting_snapshots%rowtype;d public.monthly_settlement_drafts%rowtype;r public.monthly_settlement_reviews%rowtype;posted public.monthly_client_statements%rowtype;
 wallet public.client_wallets%rowtype;resolved jsonb;accounts jsonb:='[]'::jsonb;stage text;balance numeric:=0;pending_count integer;pending_amount numeric;quote_count integer;operational_count integer;month_end date;tz text;owner boolean;coverage_author uuid;coverage_status text;archived boolean;
begin
 if not public.has_ops_capability('finance.read',p_org) then raise exception 'Forbidden' using errcode='42501';end if;
 if p_month is null or extract(day from p_month)<>1 then raise exception 'Month must start on day one' using errcode='22023';end if;
 month_end:=(p_month+interval '1 month'-interval '1 day')::date;owner:=public.has_staff_access(array['admin']::text[]);
 select * into wallet from public.client_wallets where organization_id=p_org and currency='CNY';
 select coalesce(sum(amount_minor),0) into balance from public.wallet_entries where wallet_id=wallet.id;
 select count(*),coalesce(sum(amount_minor),0) into pending_count,pending_amount from public.bank_receipts where wallet_id=wallet.id and status='pending';
 for b in select x.*,coalesce(a.label,x.account_id) account_label from public.ads_reporting_bindings x join public.ad_accounts a on a.id=x.ad_account_id where x.organization_id=p_org order by x.account_id loop
  s:=null;d:=null;r:=null;posted:=null;latest_source:=null;coverage_author:=null;coverage_status:=null;resolved:=null;quote_count:=0;archived:=false;
  select timezone into tz from public.ads_reporting_snapshots where account_id=b.account_id order by created_at desc,id desc limit 1;
  select * into posted from public.monthly_client_statements where binding_id=b.id and month=p_month;
  if posted.id is not null then select * into d from public.monthly_settlement_drafts where id=posted.draft_id;else select * into d from public.monthly_settlement_drafts where binding_id=b.id and month=p_month order by prepared_at desc,id desc limit 1;end if;
  if d.id is not null then
   select * into r from public.monthly_settlement_reviews where draft_id=d.id;
   select coalesce(l.archived,false) into archived from public.agency_quote_snapshots q left join public.agency_quote_lifecycle l on l.quote_id=q.id where q.id=d.quote_id;
   select * into s from public.ads_reporting_snapshots where id=d.snapshot_id;
  else
   select source.* into s from public.ads_reporting_snapshots source join public.ads_source_handoffs h on h.snapshot_id=source.id and h.binding_id=b.id
   where source.account_id=b.account_id and source.since=p_month and source.until=month_end order by source.created_at desc,source.id desc limit 1;
  end if;
  select source.* into latest_source from public.ads_reporting_snapshots source join public.ads_source_handoffs h on h.snapshot_id=source.id and h.binding_id=b.id
  where source.account_id=b.account_id and source.since=p_month and source.until=month_end order by source.created_at desc,source.id desc limit 1;
  select count(*) into operational_count from public.ads_reporting_snapshots source join public.ads_source_handoffs h on h.snapshot_id=source.id and h.binding_id=b.id
  where source.account_id=b.account_id and source.since<=month_end and source.until>=p_month and (source.since<>p_month or source.until<>month_end);
  if s.id is not null then
   resolved:=public.resolve_ads_month(s.id);
   select c.prepared_by,coalesce(v.decision,'pending') into coverage_author,coverage_status from public.ads_monthly_coverage_checks c left join public.ads_monthly_coverage_reviews v on v.check_id=c.id
   where c.snapshot_id=s.id order by c.prepared_at desc,c.id desc limit 1;
  end if;
  if posted.id is not null then stage:='published';
  elsif not b.active then stage:='access_paused';
  elsif tz is null then stage:='account_metadata_needed';
  elsif month_end>=(now() at time zone tz)::date then stage:='month_open';
  elsif s.id is null then
   if exists(select 1 from public.ads_reporting_snapshots source where source.account_id=b.account_id and source.since=p_month and source.until=month_end) then stage:='handoff_needed';elsif p_month<((now() at time zone tz)::date-365) then stage:='source_history_needed';else stage:='source_needed';end if;
  elsif coalesce((resolved->>'ready')::boolean,false) is not true then
   if coalesce((resolved->>'valid')::boolean,false) is not true then stage:='source_invalid';
   elsif coverage_status='pending' then stage:='coverage_review_needed';else stage:='coverage_needed';end if;
  elsif d.id is not null then
   if archived then stage:='quote_archived';
   elsif r.decision='rejected' then stage:='settlement_rejected';
   elsif r.decision is null then stage:='settlement_review_needed';
   elsif wallet.id is null then stage:='wallet_needed';
   elsif balance<d.total_cny_minor then stage:='funding_needed';else stage:='publication_ready';end if;
  else
   select count(*) into quote_count from public.agency_quote_snapshots q left join public.agency_quote_lifecycle l on l.quote_id=q.id
   where q.organization_id=p_org and q.period=p_month and not coalesce(l.archived,false)
   and case when coalesce(q.private_snapshot->>'sourceCadMinor','') ~ '^[0-9]{1,10}$' then (q.private_snapshot->>'sourceCadMinor')::numeric else null end=round((resolved->>'amount_micros')::numeric/10000,0)
   and not exists(select 1 from public.monthly_settlement_drafts used where used.quote_id=q.id);
   if quote_count=0 then stage:='quote_needed';else stage:='preparation_needed';end if;
  end if;
  accounts:=accounts||jsonb_build_array(jsonb_build_object('binding_id',b.id,'account_id',b.account_id,'account_label',b.account_label,'active',b.active,'timezone',tz,'stage',stage,
   'source_id',case when b.active then s.id end,'source_ready',case when b.active then coalesce((resolved->>'ready')::boolean,false) else false end,
   'coverage_reason',case when b.active then resolved->>'reason' end,'coverage_kind',case when b.active then resolved->>'coverage_kind' end,
   'source_cad_minor',case when b.active and coalesce((resolved->>'ready')::boolean,false) then round((resolved->>'amount_micros')::numeric/10000,0)::text end,
   'operational_source_count',case when b.active then operational_count else 0 end,'quote_match_count',quote_count,'coverage_prepared_by_me',coalesce(coverage_author=auth.uid(),false),
   'draft_id',case when b.active or posted.id is not null then d.id end,'draft_status',case when b.active or posted.id is not null then r.decision end,'draft_prepared_by_me',coalesce(d.prepared_by=auth.uid(),false),'draft_total_cny_minor',case when b.active or posted.id is not null then d.total_cny_minor::text end,
   'newer_shared_source',coalesce(d.id is not null and latest_source.id is not null and latest_source.id<>d.snapshot_id and latest_source.created_at>s.created_at,false),
   'statement_id',posted.id,'published_at',posted.published_at,'posted_total_cny_minor',posted.total_cny_minor::text));
 end loop;
 return jsonb_build_object('organization_id',p_org,'month',p_month,'accounts',accounts,'wallet_id',wallet.id,'balance_minor',balance::text,'pending_receipt_count',pending_count,'pending_receipt_minor',pending_amount::text);
end $$;
revoke all on function public.get_month_close_overview(uuid,date) from public,anon;
grant execute on function public.get_month_close_overview(uuid,date) to authenticated;

create function public.list_ads_source_handoffs(p_org uuid,p_month date) returns jsonb
language plpgsql stable security definer set search_path='' as $$
begin
 if p_month is null or extract(day from p_month)<>1 then raise exception 'Month must start on day one' using errcode='22023';end if;
 if not public.has_ops_capability('finance.read',p_org) then raise exception 'Forbidden' using errcode='42501'; end if;
 return coalesce((select jsonb_agg(x.record order by x.shared_at desc,x.id desc) from (
 select h.id,h.shared_at,jsonb_build_object('id',h.id,'snapshot_id',s.id,'organization_id',b.organization_id,
 'account_name',s.account_name,'account_id',s.account_id,'currency',s.currency,'timezone',s.timezone,'since',s.since,'until',s.until,
 'source_check',s.check_status,'daily_spend_micros',s.daily_spend_micros::text,'period_spend_micros',s.period_spend_micros::text,
 'settlement_ready',(resolved.value->>'ready')::boolean,'coverage_kind',resolved.value->>'coverage_kind','coverage_reason',resolved.value->>'reason','coverage_valid',(resolved.value->>'valid')::boolean,'effective_amount_micros',resolved.value->>'amount_micros','observed_impressions',resolved.value->>'observed_impressions','observed_clicks',resolved.value->>'observed_clicks','effective_daily',resolved.value->'daily','coverage_check_id',resolved.value->>'coverage_check_id','missing_dates',s.report->'missingDates','end_boundary',s.report->>'endBoundary',
 'daily',coalesce((select jsonb_agg(jsonb_build_object('date',d->>'date','spend_micros',d->>'spendMicros','impressions',d->>'impressions','clicks',d->>'clicks') order by d->>'date') from jsonb_array_elements(s.report->'daily') d),'[]'::jsonb),
 'source_sha256',s.report->>'rawSha256','retrieved_at',s.created_at,'shared_at',h.shared_at,'note',h.note) record
 from public.ads_source_handoffs h join public.ads_reporting_bindings b on b.id=h.binding_id
 join public.ads_reporting_snapshots s on s.id=h.snapshot_id
 cross join lateral(select public.resolve_ads_month(s.id) value offset 0)resolved
 where b.organization_id=p_org and b.active and s.since=p_month and s.until=(p_month+interval '1 month'-interval '1 day')::date
 order by h.shared_at desc,h.id desc limit 20
 ) x),'[]'::jsonb);
end $$;

create function public.list_ads_month_coverage(p_org uuid,p_month date) returns jsonb language plpgsql stable security definer set search_path='' as $$
begin
 if p_month is null or extract(day from p_month)<>1 then raise exception 'Month must start on day one' using errcode='22023';end if;
 if not public.has_ops_capability('finance.read',p_org) then raise exception 'Forbidden' using errcode='42501';end if;
 return coalesce((select jsonb_agg(x.record order by x.prepared_at desc,x.id desc) from (
 select c.id,c.prepared_at,jsonb_build_object('id',c.id,'snapshot_id',c.snapshot_id,'account_name',s.account_name,'currency',s.currency,'since',s.since,'until',s.until,'timezone',s.timezone,'kind',c.kind,'amount_micros',c.amount_micros::text,'impressions',c.impressions::text,'clicks',c.clicks::text,'evidence_reference',c.evidence_reference,'evidence_sha256',c.evidence_sha256,'active_from',c.active_from,'note',c.note,'prepared_by',c.prepared_by,'status',coalesce(r.decision,'pending'),'review_note',r.note) record
 from public.ads_monthly_coverage_checks c join public.ads_reporting_snapshots s on s.id=c.snapshot_id join public.ads_reporting_bindings b on b.account_id=s.account_id and b.active and b.organization_id=p_org
 left join public.ads_monthly_coverage_reviews r on r.check_id=c.id where s.since=p_month and s.until=(p_month+interval '1 month'-interval '1 day')::date order by c.prepared_at desc,c.id desc limit 50)x),'[]'::jsonb);
end $$;

create function public.list_agency_quotes(p_org uuid,p_include_archived boolean,p_month date) returns jsonb
language plpgsql stable security definer set search_path='' as $$
begin
 if p_month is null or extract(day from p_month)<>1 then raise exception 'Month must start on day one' using errcode='22023';end if;
 if not public.has_ops_capability('finance.read',p_org) then raise exception 'Forbidden' using errcode='42501'; end if;
 return coalesce((select jsonb_agg(x.record order by x.created_at desc,x.id desc) from (
 select s.id,s.created_at,jsonb_build_object('id',s.id,'organization_id',s.organization_id,'period',s.period,'revision',s.revision,
 'status',case when coalesce(l.archived,false) then 'archived' else 'draft' end,'state_revision',coalesce(l.revision,0),
 'parent_id',d.parent_id,'total_cny_minor',s.private_snapshot->>'finalMinor','created_at',s.created_at) record
 from public.agency_quote_snapshots s left join public.agency_quote_lifecycle l on l.quote_id=s.id left join public.agency_quote_derivations d on d.quote_id=s.id
 where s.organization_id=p_org and s.period=p_month and (coalesce(p_include_archived,false) or not coalesce(l.archived,false))
 order by s.created_at desc,s.id desc limit 20
 ) x),'[]'::jsonb);
end $$;

create function public.list_monthly_settlements(p_org uuid,p_month date) returns jsonb language plpgsql stable security definer set search_path='' as $$
begin
 if p_month is null or extract(day from p_month)<>1 then raise exception 'Month must start on day one' using errcode='22023';end if;
 if not public.has_ops_capability('finance.read',p_org) then raise exception 'Forbidden' using errcode='42501'; end if;
 return coalesce((select jsonb_agg(x.record order by x.prepared_at desc,x.id desc) from (
 select d.id,d.prepared_at,jsonb_build_object('id',d.id,'month',d.month,'snapshot_id',d.snapshot_id,'quote_id',d.quote_id,'quote_revision',q.revision,
 'coverage_kind',d.coverage_kind,'coverage_check_id',d.coverage_check_id,'source_cad_minor',d.source_cad_minor::text,'total_cny_minor',d.total_cny_minor::text,'agreement_reference',d.agreement_reference,'note',d.note,'prepared_by',d.prepared_by,'prepared_at',d.prepared_at,
 'status',coalesce(r.decision,'pending'),'review_note',r.note,'reviewed_at',r.reviewed_at,'quote_archived',coalesce(l.archived,false)) record
 from public.monthly_settlement_drafts d join public.ads_reporting_bindings b on b.id=d.binding_id and b.active join public.agency_quote_snapshots q on q.id=d.quote_id
 left join public.monthly_settlement_reviews r on r.draft_id=d.id left join public.agency_quote_lifecycle l on l.quote_id=d.quote_id
 where d.organization_id=p_org and d.month=p_month order by d.prepared_at desc,d.id desc limit 50
 )x),'[]'::jsonb);
end $$;

create function public.list_monthly_statement_receipts(p_org uuid,p_month date) returns jsonb language plpgsql stable security definer set search_path='' as $$
begin
 if p_month is null or extract(day from p_month)<>1 then raise exception 'Month must start on day one' using errcode='22023';end if;
 if not public.has_ops_capability('finance.read',p_org) then raise exception 'Forbidden' using errcode='42501'; end if;
 return coalesce((select jsonb_agg(jsonb_build_object('id',id,'draft_id',draft_id,'month',month,'total_cny_minor',total_cny_minor::text,'published_at',published_at) order by published_at desc)
 from (select * from public.monthly_client_statements where organization_id=p_org and month=p_month order by published_at desc limit 50)s),'[]'::jsonb);
end $$;
revoke all on function public.list_ads_source_handoffs(uuid,date),public.list_ads_month_coverage(uuid,date),public.list_agency_quotes(uuid,boolean,date),public.list_monthly_settlements(uuid,date),public.list_monthly_statement_receipts(uuid,date) from public,anon;
grant execute on function public.list_ads_source_handoffs(uuid,date),public.list_ads_month_coverage(uuid,date),public.list_agency_quotes(uuid,boolean,date),public.list_monthly_settlements(uuid,date),public.list_monthly_statement_receipts(uuid,date) to authenticated;
notify pgrst,'reload schema';
-- END 027_month_close_workbench.sql

-- START 028_upstream_reconciliation.sql
-- Read-only procurement reconciliation from posted statements and pinned quotes.
-- No payable recognition, payment registration or customer wallet mutation.

create function public.get_upstream_reconciliation(p_month date,p_org uuid default null) returns jsonb
language plpgsql stable security definer set search_path='' as $$
declare rows jsonb;totals jsonb;n bigint;
begin
 if not public.has_staff_access(array['admin']::text[]) then raise exception 'Forbidden' using errcode='42501';end if;
 if p_month is null or extract(day from p_month)<>1 then raise exception 'Month must start on day one' using errcode='22023';end if;
 if p_org is not null and not exists(select 1 from public.organizations where id=p_org) then raise exception 'Unknown organization' using errcode='22023';end if;
 -- Never silently omit or treat an invalid historical monetary value as zero.
 if exists(select 1 from public.monthly_client_statements s join public.monthly_settlement_drafts d on d.id=s.draft_id join public.agency_quote_snapshots q on q.id=d.quote_id
 where s.month=p_month and (p_org is null or s.organization_id=p_org) and (
 exists(select 1 from unnest(array['sourceCadMinor','canadaFeeCadMinor','upstreamCadMinor','upstreamCnyMinor','chinaFeeCnyMinor','customerCostMinor','agencyCostMinor','finalMinor']) k where coalesce(q.private_snapshot->>k,'') !~ '^[0-9]{1,20}$')
 )) then raise exception 'Procurement quote invalid' using errcode='23514';end if;
 if exists(select 1 from public.monthly_client_statements s join public.monthly_settlement_drafts d on d.id=s.draft_id join public.agency_quote_snapshots q on q.id=d.quote_id
 where s.month=p_month and (p_org is null or s.organization_id=p_org) and (
 (q.private_snapshot->>'sourceCadMinor')::numeric+(q.private_snapshot->>'canadaFeeCadMinor')::numeric<>(q.private_snapshot->>'upstreamCadMinor')::numeric
 or (q.private_snapshot->>'upstreamCnyMinor')::numeric<>s.upstream_cny_minor
 or (q.private_snapshot->>'chinaFeeCnyMinor')::numeric+(q.private_snapshot->>'customerCostMinor')::numeric<>s.service_cny_minor
 or (q.private_snapshot->>'finalMinor')::numeric<>s.total_cny_minor
 )) then raise exception 'Procurement quote differs from posted statement' using errcode='23514';end if;
 with source as (
 select s.id statement_id,s.organization_id,o.name organization_name,s.month,s.published_at,s.usage->>'account_name' account_name,q.id quote_id,q.revision quote_revision,
 (q.private_snapshot->>'sourceCadMinor')::numeric source_cad_minor,(q.private_snapshot->>'canadaFeeCadMinor')::numeric canada_fee_cad_minor,(q.private_snapshot->>'upstreamCadMinor')::numeric procurement_cad_minor,
 s.upstream_cny_minor procurement_cny_minor,(q.private_snapshot->>'chinaFeeCnyMinor')::numeric china_fee_cny_minor,(q.private_snapshot->>'customerCostMinor')::numeric customer_transfer_cny_minor,(q.private_snapshot->>'agencyCostMinor')::numeric agency_transfer_cny_minor,
 s.total_cny_minor customer_charged_cny_minor
 from public.monthly_client_statements s join public.organizations o on o.id=s.organization_id join public.monthly_settlement_drafts d on d.id=s.draft_id join public.agency_quote_snapshots q on q.id=d.quote_id
 where s.month=p_month and (p_org is null or s.organization_id=p_org)
 ),limited as (select * from source order by published_at desc,statement_id desc limit 200)
 select (select count(*) from source),
 (select jsonb_build_object('source_cad_minor',coalesce(sum(source_cad_minor),0)::text,'canada_fee_cad_minor',coalesce(sum(canada_fee_cad_minor),0)::text,'procurement_cad_minor',coalesce(sum(procurement_cad_minor),0)::text,
 'procurement_cny_minor',coalesce(sum(procurement_cny_minor),0)::text,'china_fee_cny_minor',coalesce(sum(china_fee_cny_minor),0)::text,'customer_transfer_cny_minor',coalesce(sum(customer_transfer_cny_minor),0)::text,'agency_transfer_cny_minor',coalesce(sum(agency_transfer_cny_minor),0)::text,'customer_charged_cny_minor',coalesce(sum(customer_charged_cny_minor),0)::text) from source),
 coalesce((select jsonb_agg(jsonb_build_object('statement_id',statement_id,'organization_id',organization_id,'organization_name',organization_name,'month',month,'published_at',published_at,'account_name',account_name,'quote_id',quote_id,'quote_revision',quote_revision,
 'source_cad_minor',source_cad_minor::text,'canada_fee_cad_minor',canada_fee_cad_minor::text,'procurement_cad_minor',procurement_cad_minor::text,'procurement_cny_minor',procurement_cny_minor::text,'china_fee_cny_minor',china_fee_cny_minor::text,'customer_transfer_cny_minor',customer_transfer_cny_minor::text,'agency_transfer_cny_minor',agency_transfer_cny_minor::text,'customer_charged_cny_minor',customer_charged_cny_minor::text) order by published_at desc,statement_id desc) from limited),'[]'::jsonb)
 into n,totals,rows;
 return jsonb_build_object('month',p_month,'organization_id',p_org,'row_count',n,'truncated',n>200,'totals',totals,'rows',rows,'payment_status','not_tracked');
end $$;
revoke all on function public.get_upstream_reconciliation(date,uuid) from public,anon;
grant execute on function public.get_upstream_reconciliation(date,uuid) to authenticated;
notify pgrst,'reload schema';
-- END 028_upstream_reconciliation.sql

-- START 029_upstream_payment_verification.sql
-- Verify offline CAD receipts and allocate them to posted procurement; never debit wallets.

create table public.upstream_payment_records(
 id uuid primary key default gen_random_uuid(),request_id uuid not null unique,organization_id uuid not null references public.organizations(id),
 revision integer not null check(revision>0),bank_reference text not null check(bank_reference=upper(bank_reference) and bank_reference ~ '^[A-Z0-9][A-Z0-9._:/-]{2,159}$'),
 received_on date not null check(isfinite(received_on)),received_cad_minor bigint not null check(received_cad_minor between 1 and 9999999999),
 evidence_reference text not null check(char_length(btrim(evidence_reference)) between 3 and 1000),evidence_sha256 text not null check(evidence_sha256 ~ '^[a-f0-9]{64}$'),
 note text not null check(char_length(btrim(note)) between 3 and 1000),allocations jsonb not null check(jsonb_typeof(allocations)='array'),
 prepared_by uuid not null references auth.users(id),prepared_at timestamptz not null default now(),unique(bank_reference,revision)
);
create table public.upstream_payment_allocations(
 payment_id uuid not null references public.upstream_payment_records(id),statement_id uuid not null references public.monthly_client_statements(id),
 amount_cad_minor bigint not null check(amount_cad_minor between 1 and 9999999999),primary key(payment_id,statement_id)
);
create index upstream_allocations_statement on public.upstream_payment_allocations(statement_id);
create table public.upstream_payment_reviews(
 payment_id uuid primary key references public.upstream_payment_records(id),decision text not null check(decision in ('approved','rejected')),
 reviewed_by uuid not null references auth.users(id),note text not null check(char_length(btrim(note)) between 3 and 1000),reviewed_at timestamptz not null default now()
);
alter table public.upstream_payment_records enable row level security;
alter table public.upstream_payment_allocations enable row level security;
alter table public.upstream_payment_reviews enable row level security;
revoke all on public.upstream_payment_records,public.upstream_payment_allocations,public.upstream_payment_reviews from public,anon,authenticated;
create trigger immutable_upstream_payment before update or delete on public.upstream_payment_records for each row execute function public.lock_posted_money();
create trigger immutable_upstream_allocation before update or delete on public.upstream_payment_allocations for each row execute function public.lock_posted_money();
create trigger immutable_upstream_review before update or delete on public.upstream_payment_reviews for each row execute function public.lock_posted_money();
create function public.verify_upstream_allocations() returns trigger language plpgsql security definer set search_path='' as $$
declare p uuid;expected bigint;actual numeric;
begin
 if TG_TABLE_NAME='upstream_payment_records' then p:=NEW.id;else p:=NEW.payment_id;end if;
 select received_cad_minor into expected from public.upstream_payment_records where id=p;
 select coalesce(sum(amount_cad_minor),0) into actual from public.upstream_payment_allocations where payment_id=p;
 if exists(select 1 from public.upstream_payment_allocations a join public.upstream_payment_records h on h.id=a.payment_id join public.monthly_client_statements s on s.id=a.statement_id where a.payment_id=p and h.organization_id<>s.organization_id) then raise exception 'Receipt organization mismatch' using errcode='23514';end if;
 if actual<>expected then raise exception 'Receipt allocation incomplete' using errcode='23514';end if;
 return NEW;
end $$;
revoke all on function public.verify_upstream_allocations() from public,anon,authenticated;
create constraint trigger complete_upstream_payment after insert on public.upstream_payment_records deferrable initially deferred for each row execute function public.verify_upstream_allocations();
create constraint trigger complete_upstream_allocation after insert on public.upstream_payment_allocations deferrable initially deferred for each row execute function public.verify_upstream_allocations();
create function public.upstream_statement_amount(p_statement uuid) returns bigint language plpgsql stable security definer set search_path='' as $$
declare v jsonb;
begin
 select q.private_snapshot into v from public.monthly_client_statements s join public.monthly_settlement_drafts d on d.id=s.draft_id join public.agency_quote_snapshots q on q.id=d.quote_id where s.id=p_statement;
 if not found or exists(select 1 from unnest(array['sourceCadMinor','canadaFeeCadMinor','upstreamCadMinor']) k where coalesce(v->>k,'') !~ '^[0-9]{1,20}$') then raise exception 'Procurement quote invalid' using errcode='23514';end if;
 if (v->>'sourceCadMinor')::numeric+(v->>'canadaFeeCadMinor')::numeric<>(v->>'upstreamCadMinor')::numeric then raise exception 'Procurement amount mismatch' using errcode='23514';end if;
 return (v->>'upstreamCadMinor')::bigint;
end $$;
revoke all on function public.upstream_statement_amount(uuid) from public,anon,authenticated;
create function public.submit_upstream_payment(p_request uuid,p_org uuid,p_reference text,p_received_on date,p_received text,p_evidence text,p_hash text,p_note text,p_allocations jsonb) returns uuid
language plpgsql security definer set search_path='' as $$
declare prior public.upstream_payment_records%rowtype;item jsonb;s public.monthly_client_statements%rowtype;result uuid;total numeric:=0;ref text;latest public.upstream_payment_records%rowtype;rev integer:=1;
begin
 if p_org is null or not public.has_ops_capability('finance.prepare',p_org) then raise exception 'Forbidden' using errcode='42501';end if;
 ref:=upper(btrim(p_reference));
 if p_request is null or ref is null or ref !~ '^[A-Z0-9][A-Z0-9._:/-]{2,159}$' or p_received_on is null or not isfinite(p_received_on) or p_received_on>(now() at time zone 'America/Vancouver')::date
 or p_received is null or p_received !~ '^[0-9]{1,10}$' or p_received::numeric not between 1 and 9999999999
 or p_evidence is null or char_length(btrim(p_evidence)) not between 3 and 1000 or p_hash is null or p_hash !~ '^[a-f0-9]{64}$' or p_note is null or char_length(btrim(p_note)) not between 3 and 1000
 or p_allocations is null or jsonb_typeof(p_allocations) is distinct from 'array' then raise exception 'Payment input invalid' using errcode='22023';end if;
 if jsonb_array_length(p_allocations) not between 1 and 20 then raise exception 'Allocation limit' using errcode='22023';end if;
 perform pg_advisory_xact_lock(hashtextextended(p_request::text,290029));
 select * into prior from public.upstream_payment_records where request_id=p_request;
 if found then
 if prior.organization_id<>p_org or prior.bank_reference<>ref or prior.received_on<>p_received_on or prior.received_cad_minor<>p_received::bigint or prior.evidence_reference<>btrim(p_evidence) or prior.evidence_sha256<>p_hash or prior.note<>btrim(p_note) or prior.allocations<>p_allocations or prior.prepared_by<>auth.uid() then raise exception 'Payment request changed' using errcode='40001';end if;
 return prior.id;end if;
 perform pg_advisory_xact_lock(hashtextextended(ref,290030));
 select * into latest from public.upstream_payment_records where bank_reference=ref order by revision desc limit 1;
 if found then
 if latest.organization_id<>p_org or not exists(select 1 from public.upstream_payment_reviews where payment_id=latest.id and decision='rejected') then raise exception 'Bank reference already registered' using errcode='23505';end if;
 rev:=latest.revision+1;end if;
 for item in select value from jsonb_array_elements(p_allocations) loop
 if coalesce(item->>'statementId','') !~ '^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$' or coalesce(item->>'amountMinor','') !~ '^[0-9]{1,10}$' then raise exception 'Allocation invalid' using errcode='22023';end if;
 select * into s from public.monthly_client_statements where id=(item->>'statementId')::uuid;
 if not found or s.organization_id<>p_org then raise exception 'Statement organization mismatch' using errcode='22023';end if;
 if (item->>'amountMinor')::numeric not between 1 and public.upstream_statement_amount(s.id) then raise exception 'Allocation exceeds procurement' using errcode='23514';end if;
 total:=total+(item->>'amountMinor')::numeric;
 end loop;
 if total<>p_received::numeric or (select count(distinct (v->>'statementId')::uuid) from jsonb_array_elements(p_allocations) v)<>jsonb_array_length(p_allocations) then raise exception 'Allocation total or duplicate invalid' using errcode='23514';end if;
 insert into public.upstream_payment_records(request_id,organization_id,revision,bank_reference,received_on,received_cad_minor,evidence_reference,evidence_sha256,note,allocations,prepared_by)
 values(p_request,p_org,rev,ref,p_received_on,p_received::bigint,btrim(p_evidence),p_hash,btrim(p_note),p_allocations,auth.uid()) returning id into result;
 insert into public.upstream_payment_allocations(payment_id,statement_id,amount_cad_minor) select result,(v->>'statementId')::uuid,(v->>'amountMinor')::bigint from jsonb_array_elements(p_allocations) v;
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'upstream_payment',result,'INSERT',jsonb_build_object('organization_id',p_org));
 return result;
end $$;
create function public.review_upstream_payment(p_payment uuid,p_decision text,p_note text) returns void
language plpgsql security definer set search_path='' as $$
declare p public.upstream_payment_records%rowtype;prior public.upstream_payment_reviews%rowtype;a record;paid numeric;
begin
 select * into p from public.upstream_payment_records where id=p_payment for update;
 if not found or not public.has_ops_capability('finance.review',p.organization_id) then raise exception 'Forbidden' using errcode='42501';end if;
 if p.prepared_by=auth.uid() then raise exception 'Independent reviewer required' using errcode='42501';end if;
 if p_decision is null or p_decision not in ('approved','rejected') or p_note is null or char_length(btrim(p_note)) not between 3 and 1000 then raise exception 'Review required' using errcode='22023';end if;
 select * into prior from public.upstream_payment_reviews where payment_id=p.id;
 if found then if prior.decision=p_decision and prior.note=btrim(p_note) and prior.reviewed_by=auth.uid() then return;end if;raise exception 'Review already recorded' using errcode='40001';end if;
 if p_decision='approved' then
 -- Shared statement locks serialize overlapping batches in deterministic order.
 for a in select statement_id,amount_cad_minor from public.upstream_payment_allocations where payment_id=p.id order by statement_id loop
 perform 1 from public.monthly_client_statements where id=a.statement_id for update;
 select coalesce(sum(x.amount_cad_minor),0) into paid from public.upstream_payment_allocations x join public.upstream_payment_reviews r on r.payment_id=x.payment_id and r.decision='approved' where x.statement_id=a.statement_id;
 if paid+a.amount_cad_minor>public.upstream_statement_amount(a.statement_id) then raise exception 'Allocation exceeds unreconciled procurement' using errcode='23514';end if;
 end loop;
 end if;
 insert into public.upstream_payment_reviews(payment_id,decision,reviewed_by,note) values(p.id,p_decision,auth.uid(),btrim(p_note));
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'upstream_payment_review',p.id,'INSERT',jsonb_build_object('decision',p_decision));
end $$;
create function public.get_upstream_payment_workbench(p_org uuid,p_month date) returns jsonb language plpgsql stable security definer set search_path='' as $$
declare statements jsonb;payments jsonb;n integer;pn integer;
begin
 if p_org is null or not public.has_ops_capability('finance.read',p_org) then raise exception 'Forbidden' using errcode='42501';end if;
 if p_month is null or not isfinite(p_month) or extract(day from p_month)<>1 then raise exception 'Month must start on day one' using errcode='22023';end if;
 select count(*) into n from public.monthly_client_statements where organization_id=p_org and month=p_month;
 select coalesce(jsonb_agg(x.row order by x.published_at desc,x.id desc),'[]'::jsonb) into statements from (
 select s.id,s.published_at,jsonb_build_object('id',s.id,'account_name',s.usage->>'account_name','month',s.month,'procurement_cad_minor',public.upstream_statement_amount(s.id)::text,
 'verified_cad_minor',coalesce((select sum(a.amount_cad_minor) from public.upstream_payment_allocations a join public.upstream_payment_reviews r on r.payment_id=a.payment_id and r.decision='approved' where a.statement_id=s.id),0)::text,
 'pending_cad_minor',coalesce((select sum(a.amount_cad_minor) from public.upstream_payment_allocations a left join public.upstream_payment_reviews r on r.payment_id=a.payment_id where a.statement_id=s.id and r.payment_id is null),0)::text) row
 from public.monthly_client_statements s where s.organization_id=p_org and s.month=p_month order by s.published_at desc,s.id desc limit 200)x;
 select count(*) into pn from public.upstream_payment_records p where p.organization_id=p_org and exists(select 1 from public.upstream_payment_allocations a join public.monthly_client_statements s on s.id=a.statement_id where a.payment_id=p.id and s.month=p_month);
 select coalesce(jsonb_agg(x.row order by x.pending desc,x.prepared_at desc,x.id desc),'[]'::jsonb) into payments from (
 select p.id,p.prepared_at,(r.payment_id is null) pending,jsonb_build_object('id',p.id,'revision',p.revision,'bank_reference',p.bank_reference,'received_on',p.received_on,'received_cad_minor',p.received_cad_minor::text,'evidence_reference',p.evidence_reference,'evidence_sha256',p.evidence_sha256,'note',p.note,'prepared_by',p.prepared_by,'prepared_at',p.prepared_at,'status',coalesce(r.decision,'pending'),'review_note',r.note,'reviewed_at',r.reviewed_at,
 'allocations',(select jsonb_agg(jsonb_build_object('statement_id',a.statement_id,'amount_cad_minor',a.amount_cad_minor::text,'month',s.month,'account_name',s.usage->>'account_name') order by a.statement_id) from public.upstream_payment_allocations a join public.monthly_client_statements s on s.id=a.statement_id where a.payment_id=p.id)) row
 from public.upstream_payment_records p left join public.upstream_payment_reviews r on r.payment_id=p.id where p.organization_id=p_org and exists(select 1 from public.upstream_payment_allocations a join public.monthly_client_statements s on s.id=a.statement_id where a.payment_id=p.id and s.month=p_month)
 order by (r.payment_id is null) desc,p.prepared_at desc,p.id desc limit 100)x;
 return jsonb_build_object('statements',statements,'statement_count',n,'payments',payments,'payment_count',pn);
end $$;
revoke all on function public.submit_upstream_payment(uuid,uuid,text,date,text,text,text,text,jsonb),public.review_upstream_payment(uuid,text,text),public.get_upstream_payment_workbench(uuid,date) from public,anon;
grant execute on function public.submit_upstream_payment(uuid,uuid,text,date,text,text,text,text,jsonb),public.review_upstream_payment(uuid,text,text),public.get_upstream_payment_workbench(uuid,date) to authenticated;
notify pgrst,'reload schema';
-- END 029_upstream_payment_verification.sql

-- START 030_upstream_payment_reversals.sql
-- Append-only reversal of receipt allocations, not a bank refund or client-wallet adjustment.

create table public.upstream_payment_reversals(
 id uuid primary key default gen_random_uuid(),request_id uuid not null unique,payment_id uuid not null references public.upstream_payment_records(id),
 revision integer not null check(revision>0),reason text not null check(char_length(btrim(reason)) between 3 and 1000),
 evidence_reference text not null check(char_length(btrim(evidence_reference)) between 3 and 1000),evidence_sha256 text not null check(evidence_sha256 ~ '^[a-f0-9]{64}$'),
 prepared_by uuid not null references auth.users(id),prepared_at timestamptz not null default now(),unique(payment_id,revision),unique(id,payment_id)
);
create table public.upstream_reversal_reviews(
 reversal_id uuid primary key,payment_id uuid not null,decision text not null check(decision in ('approved','rejected')),
 reviewed_by uuid not null references auth.users(id),note text not null check(char_length(btrim(note)) between 3 and 1000),reviewed_at timestamptz not null default now(),
 foreign key(reversal_id,payment_id) references public.upstream_payment_reversals(id,payment_id)
);
create unique index one_approved_upstream_reversal on public.upstream_reversal_reviews(payment_id) where decision='approved';
alter table public.upstream_payment_reversals enable row level security;
alter table public.upstream_reversal_reviews enable row level security;
revoke all on public.upstream_payment_reversals,public.upstream_reversal_reviews from public,anon,authenticated;
create trigger immutable_upstream_reversal before update or delete on public.upstream_payment_reversals for each row execute function public.lock_posted_money();
create trigger immutable_upstream_reversal_review before update or delete on public.upstream_reversal_reviews for each row execute function public.lock_posted_money();
create function public.submit_upstream_reversal(p_payment uuid,p_request uuid,p_reason text,p_evidence text,p_hash text) returns uuid
language plpgsql security definer set search_path='' as $$
declare p public.upstream_payment_records%rowtype;prior public.upstream_payment_reversals%rowtype;latest public.upstream_payment_reversals%rowtype;result uuid;rev integer:=1;
begin
 select * into p from public.upstream_payment_records where id=p_payment for update;
 if not found or not public.has_ops_capability('finance.prepare',p.organization_id) then raise exception 'Forbidden' using errcode='42501';end if;
 if p_request is null or p_reason is null or char_length(btrim(p_reason)) not between 3 and 1000 or p_evidence is null or char_length(btrim(p_evidence)) not between 3 and 1000 or p_hash is null or p_hash !~ '^[a-f0-9]{64}$' then raise exception 'Reversal evidence required' using errcode='22023';end if;
 perform pg_advisory_xact_lock(hashtextextended(p_request::text,300030));
 select * into prior from public.upstream_payment_reversals where request_id=p_request;
 if found then if prior.payment_id=p.id and prior.reason=btrim(p_reason) and prior.evidence_reference=btrim(p_evidence) and prior.evidence_sha256=p_hash and prior.prepared_by=auth.uid() then return prior.id;end if;raise exception 'Reversal request changed' using errcode='40001';end if;
 if not exists(select 1 from public.upstream_payment_reviews where payment_id=p.id and decision='approved') then raise exception 'Approved receipt required' using errcode='23514';end if;
 select * into latest from public.upstream_payment_reversals where payment_id=p.id order by revision desc limit 1;
 if found then
 if not exists(select 1 from public.upstream_reversal_reviews where reversal_id=latest.id and decision='rejected') then raise exception 'Reversal already pending or approved' using errcode='40001';end if;
 rev:=latest.revision+1;end if;
 insert into public.upstream_payment_reversals(request_id,payment_id,revision,reason,evidence_reference,evidence_sha256,prepared_by) values(p_request,p.id,rev,btrim(p_reason),btrim(p_evidence),p_hash,auth.uid()) returning id into result;
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'upstream_reversal',result,'INSERT',jsonb_build_object('payment_id',p.id));
 return result;
end $$;
create function public.review_upstream_reversal(p_reversal uuid,p_decision text,p_note text) returns void
language plpgsql security definer set search_path='' as $$
declare c public.upstream_payment_reversals%rowtype;p public.upstream_payment_records%rowtype;prior public.upstream_reversal_reviews%rowtype;a record;
begin
 select * into c from public.upstream_payment_reversals where id=p_reversal;
 if not found then raise exception 'Forbidden' using errcode='42501';end if;
 select * into p from public.upstream_payment_records where id=c.payment_id for update;
 if not public.has_ops_capability('finance.review',p.organization_id) then raise exception 'Forbidden' using errcode='42501';end if;
 if c.prepared_by=auth.uid() then raise exception 'Independent reviewer required' using errcode='42501';end if;
 if p_decision is null or p_decision not in ('approved','rejected') or p_note is null or char_length(btrim(p_note)) not between 3 and 1000 then raise exception 'Review required' using errcode='22023';end if;
 select * into prior from public.upstream_reversal_reviews where reversal_id=c.id;
 if found then if prior.decision=p_decision and prior.note=btrim(p_note) and prior.reviewed_by=auth.uid() then return;end if;raise exception 'Reversal review already recorded' using errcode='40001';end if;
 if p_decision='approved' then
 if not exists(select 1 from public.upstream_payment_reviews where payment_id=p.id and decision='approved') then raise exception 'Approved receipt required' using errcode='23514';end if;
 if exists(select 1 from public.upstream_reversal_reviews where payment_id=p.id and decision='approved') then raise exception 'Receipt already reversed' using errcode='40001';end if;
 for a in select statement_id from public.upstream_payment_allocations where payment_id=p.id order by statement_id loop
 perform 1 from public.monthly_client_statements where id=a.statement_id for update;
 end loop;
 end if;
 insert into public.upstream_reversal_reviews(reversal_id,payment_id,decision,reviewed_by,note) values(c.id,p.id,p_decision,auth.uid(),btrim(p_note));
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'upstream_reversal_review',c.id,'INSERT',jsonb_build_object('payment_id',p.id,'decision',p_decision));
end $$;
revoke all on function public.submit_upstream_reversal(uuid,uuid,text,text,text),public.review_upstream_reversal(uuid,text,text) from public,anon;
grant execute on function public.submit_upstream_reversal(uuid,uuid,text,text,text),public.review_upstream_reversal(uuid,text,text) to authenticated;


create or replace function public.submit_upstream_payment(p_request uuid,p_org uuid,p_reference text,p_received_on date,p_received text,p_evidence text,p_hash text,p_note text,p_allocations jsonb) returns uuid
language plpgsql security definer set search_path='' as $$
declare prior public.upstream_payment_records%rowtype;item jsonb;s public.monthly_client_statements%rowtype;result uuid;total numeric:=0;ref text;latest public.upstream_payment_records%rowtype;rev integer:=1;
begin
 if p_org is null or not public.has_ops_capability('finance.prepare',p_org) then raise exception 'Forbidden' using errcode='42501';end if;
 ref:=upper(btrim(p_reference));
 if p_request is null or ref is null or ref !~ '^[A-Z0-9][A-Z0-9._:/-]{2,159}$' or p_received_on is null or not isfinite(p_received_on) or p_received_on>(now() at time zone 'America/Vancouver')::date
 or p_received is null or p_received !~ '^[0-9]{1,10}$' or p_received::numeric not between 1 and 9999999999
 or p_evidence is null or char_length(btrim(p_evidence)) not between 3 and 1000 or p_hash is null or p_hash !~ '^[a-f0-9]{64}$' or p_note is null or char_length(btrim(p_note)) not between 3 and 1000
 or p_allocations is null or jsonb_typeof(p_allocations) is distinct from 'array' then raise exception 'Payment input invalid' using errcode='22023';end if;
 if jsonb_array_length(p_allocations) not between 1 and 20 then raise exception 'Allocation limit' using errcode='22023';end if;
 perform pg_advisory_xact_lock(hashtextextended(p_request::text,290029));
 select * into prior from public.upstream_payment_records where request_id=p_request;
 if found then
 if prior.organization_id<>p_org or prior.bank_reference<>ref or prior.received_on<>p_received_on or prior.received_cad_minor<>p_received::bigint or prior.evidence_reference<>btrim(p_evidence) or prior.evidence_sha256<>p_hash or prior.note<>btrim(p_note) or prior.allocations<>p_allocations or prior.prepared_by<>auth.uid() then raise exception 'Payment request changed' using errcode='40001';end if;
 return prior.id;end if;
 perform pg_advisory_xact_lock(hashtextextended(ref,290030));
 select * into latest from public.upstream_payment_records where bank_reference=ref order by revision desc limit 1;
 if found then
 if latest.organization_id<>p_org or not (exists(select 1 from public.upstream_payment_reviews where payment_id=latest.id and decision='rejected') or exists(select 1 from public.upstream_reversal_reviews where payment_id=latest.id and decision='approved')) then raise exception 'Bank reference already registered' using errcode='23505';end if;
 rev:=latest.revision+1;end if;
 for item in select value from jsonb_array_elements(p_allocations) loop
 if coalesce(item->>'statementId','') !~ '^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$' or coalesce(item->>'amountMinor','') !~ '^[0-9]{1,10}$' then raise exception 'Allocation invalid' using errcode='22023';end if;
 select * into s from public.monthly_client_statements where id=(item->>'statementId')::uuid;
 if not found or s.organization_id<>p_org then raise exception 'Statement organization mismatch' using errcode='22023';end if;
 if (item->>'amountMinor')::numeric not between 1 and public.upstream_statement_amount(s.id) then raise exception 'Allocation exceeds procurement' using errcode='23514';end if;
 total:=total+(item->>'amountMinor')::numeric;
 end loop;
 if total<>p_received::numeric or (select count(distinct (v->>'statementId')::uuid) from jsonb_array_elements(p_allocations) v)<>jsonb_array_length(p_allocations) then raise exception 'Allocation total or duplicate invalid' using errcode='23514';end if;
 insert into public.upstream_payment_records(request_id,organization_id,revision,bank_reference,received_on,received_cad_minor,evidence_reference,evidence_sha256,note,allocations,prepared_by)
 values(p_request,p_org,rev,ref,p_received_on,p_received::bigint,btrim(p_evidence),p_hash,btrim(p_note),p_allocations,auth.uid()) returning id into result;
 insert into public.upstream_payment_allocations(payment_id,statement_id,amount_cad_minor) select result,(v->>'statementId')::uuid,(v->>'amountMinor')::bigint from jsonb_array_elements(p_allocations) v;
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'upstream_payment',result,'INSERT',jsonb_build_object('organization_id',p_org));
 return result;
end $$;

create or replace function public.review_upstream_payment(p_payment uuid,p_decision text,p_note text) returns void
language plpgsql security definer set search_path='' as $$
declare p public.upstream_payment_records%rowtype;prior public.upstream_payment_reviews%rowtype;a record;paid numeric;
begin
 select * into p from public.upstream_payment_records where id=p_payment for update;
 if not found or not public.has_ops_capability('finance.review',p.organization_id) then raise exception 'Forbidden' using errcode='42501';end if;
 if p.prepared_by=auth.uid() then raise exception 'Independent reviewer required' using errcode='42501';end if;
 if p_decision is null or p_decision not in ('approved','rejected') or p_note is null or char_length(btrim(p_note)) not between 3 and 1000 then raise exception 'Review required' using errcode='22023';end if;
 select * into prior from public.upstream_payment_reviews where payment_id=p.id;
 if found then if prior.decision=p_decision and prior.note=btrim(p_note) and prior.reviewed_by=auth.uid() then return;end if;raise exception 'Review already recorded' using errcode='40001';end if;
 if p_decision='approved' then
 -- Shared statement locks serialize overlapping batches in deterministic order.
 for a in select statement_id,amount_cad_minor from public.upstream_payment_allocations where payment_id=p.id order by statement_id loop
 perform 1 from public.monthly_client_statements where id=a.statement_id for update;
 select coalesce(sum(x.amount_cad_minor),0) into paid from public.upstream_payment_allocations x join public.upstream_payment_reviews r on r.payment_id=x.payment_id and r.decision='approved' where x.statement_id=a.statement_id and not exists(select 1 from public.upstream_reversal_reviews rr where rr.payment_id=x.payment_id and rr.decision='approved');
 if paid+a.amount_cad_minor>public.upstream_statement_amount(a.statement_id) then raise exception 'Allocation exceeds unreconciled procurement' using errcode='23514';end if;
 end loop;
 end if;
 insert into public.upstream_payment_reviews(payment_id,decision,reviewed_by,note) values(p.id,p_decision,auth.uid(),btrim(p_note));
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'upstream_payment_review',p.id,'INSERT',jsonb_build_object('decision',p_decision));
end $$;

create or replace function public.get_upstream_payment_workbench(p_org uuid,p_month date) returns jsonb language plpgsql stable security definer set search_path='' as $$
declare statements jsonb;payments jsonb;n integer;pn integer;
begin
 if p_org is null or not public.has_ops_capability('finance.read',p_org) then raise exception 'Forbidden' using errcode='42501';end if;
 if p_month is null or not isfinite(p_month) or extract(day from p_month)<>1 then raise exception 'Month must start on day one' using errcode='22023';end if;
 select count(*) into n from public.monthly_client_statements where organization_id=p_org and month=p_month;
 select coalesce(jsonb_agg(x.row order by x.published_at desc,x.id desc),'[]'::jsonb) into statements from (
 select s.id,s.published_at,jsonb_build_object('id',s.id,'account_name',s.usage->>'account_name','month',s.month,'procurement_cad_minor',public.upstream_statement_amount(s.id)::text,
 'verified_cad_minor',coalesce((select sum(a.amount_cad_minor) from public.upstream_payment_allocations a join public.upstream_payment_reviews r on r.payment_id=a.payment_id and r.decision='approved' where a.statement_id=s.id and not exists(select 1 from public.upstream_reversal_reviews rr where rr.payment_id=a.payment_id and rr.decision='approved')),0)::text,
 'pending_cad_minor',coalesce((select sum(a.amount_cad_minor) from public.upstream_payment_allocations a left join public.upstream_payment_reviews r on r.payment_id=a.payment_id where a.statement_id=s.id and r.payment_id is null),0)::text) row
 from public.monthly_client_statements s where s.organization_id=p_org and s.month=p_month order by s.published_at desc,s.id desc limit 200)x;
 select count(*) into pn from public.upstream_payment_records p where p.organization_id=p_org and exists(select 1 from public.upstream_payment_allocations a join public.monthly_client_statements s on s.id=a.statement_id where a.payment_id=p.id and s.month=p_month);
 select coalesce(jsonb_agg(x.row order by x.pending desc,x.prepared_at desc,x.id desc),'[]'::jsonb) into payments from (
 select p.id,p.prepared_at,(r.payment_id is null or exists(select 1 from public.upstream_payment_reversals c left join public.upstream_reversal_reviews rr on rr.reversal_id=c.id where c.payment_id=p.id and rr.reversal_id is null)) pending,jsonb_build_object('id',p.id,'revision',p.revision,'bank_reference',p.bank_reference,'received_on',p.received_on,'received_cad_minor',p.received_cad_minor::text,'evidence_reference',p.evidence_reference,'evidence_sha256',p.evidence_sha256,'note',p.note,'prepared_by',p.prepared_by,'prepared_at',p.prepared_at,'status',coalesce(r.decision,'pending'),'review_note',r.note,'reviewed_at',r.reviewed_at,
 'reversed',exists(select 1 from public.upstream_reversal_reviews rr where rr.payment_id=p.id and rr.decision='approved'),
 'reversal_pending',exists(select 1 from public.upstream_payment_reversals c left join public.upstream_reversal_reviews rr on rr.reversal_id=c.id where c.payment_id=p.id and rr.reversal_id is null),
 'reversal_count',(select count(*) from public.upstream_payment_reversals where payment_id=p.id),
 'reversals',coalesce((select jsonb_agg(h.row order by h.revision desc) from (select c.revision,jsonb_build_object('id',c.id,'revision',c.revision,'reason',c.reason,'evidence_reference',c.evidence_reference,'evidence_sha256',c.evidence_sha256,'prepared_by',c.prepared_by,'prepared_at',c.prepared_at,'status',coalesce(rr.decision,'pending'),'review_note',rr.note,'reviewed_at',rr.reviewed_at) row from public.upstream_payment_reversals c left join public.upstream_reversal_reviews rr on rr.reversal_id=c.id where c.payment_id=p.id order by c.revision desc limit 10)h),'[]'::jsonb),
 'allocations',(select jsonb_agg(jsonb_build_object('statement_id',a.statement_id,'amount_cad_minor',a.amount_cad_minor::text,'month',s.month,'account_name',s.usage->>'account_name') order by a.statement_id) from public.upstream_payment_allocations a join public.monthly_client_statements s on s.id=a.statement_id where a.payment_id=p.id)) row
 from public.upstream_payment_records p left join public.upstream_payment_reviews r on r.payment_id=p.id where p.organization_id=p_org and exists(select 1 from public.upstream_payment_allocations a join public.monthly_client_statements s on s.id=a.statement_id where a.payment_id=p.id and s.month=p_month)
 order by (r.payment_id is null or exists(select 1 from public.upstream_payment_reversals c left join public.upstream_reversal_reviews rr on rr.reversal_id=c.id where c.payment_id=p.id and rr.reversal_id is null)) desc,p.prepared_at desc,p.id desc limit 100)x;
 return jsonb_build_object('reversal_enabled',true,'statements',statements,'statement_count',n,'payments',payments,'payment_count',pn);
end $$;
notify pgrst,'reload schema';
-- END 030_upstream_payment_reversals.sql

-- START 031_client_statement_read_receipts.sql
-- Client-declared reading acknowledgement only; never accepts pricing or posts money.

create table public.client_statement_read_receipts(
 statement_id uuid not null references public.monthly_client_statements(id),user_id uuid not null references auth.users(id),
 confirmed_at timestamptz not null default now(),primary key(statement_id,user_id)
);
alter table public.client_statement_read_receipts enable row level security;
revoke all on public.client_statement_read_receipts from public,anon,authenticated;
create trigger immutable_client_statement_read before update or delete on public.client_statement_read_receipts for each row execute function public.lock_posted_money();
create function public.confirm_client_statement_read(p_statement uuid) returns jsonb language plpgsql security definer set search_path='' as $$
declare result timestamptz;org uuid;
begin
 if auth.uid() is null or exists(select 1 from public.staff_members where user_id=auth.uid()) then raise exception 'Client account required' using errcode='42501';end if;
 select organization_id into org from public.monthly_client_statements where id=p_statement;
 if not found or not public.has_finance_access(org) then raise exception 'Forbidden' using errcode='42501';end if;
 insert into public.client_statement_read_receipts(statement_id,user_id) values(p_statement,auth.uid()) on conflict do nothing returning confirmed_at into result;
 if found then
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'client_statement_read',p_statement,'INSERT',jsonb_build_object('statement_id',p_statement));
 else select confirmed_at into result from public.client_statement_read_receipts where statement_id=p_statement and user_id=auth.uid();end if;
 return jsonb_build_object('statement_id',p_statement,'confirmed_at',result);
end $$;
create function public.get_client_statement_read_receipts(p_ids uuid[]) returns jsonb language plpgsql stable security definer set search_path='' as $$
begin
 if auth.uid() is null or exists(select 1 from public.staff_members where user_id=auth.uid()) then raise exception 'Client account required' using errcode='42501';end if;
 if p_ids is null or cardinality(p_ids)>100 then raise exception 'Statement limit' using errcode='22023';end if;
 return coalesce((select jsonb_agg(jsonb_build_object('statement_id',r.statement_id,'confirmed_at',r.confirmed_at) order by r.confirmed_at desc)
 from public.client_statement_read_receipts r join public.monthly_client_statements s on s.id=r.statement_id where r.user_id=auth.uid() and r.statement_id=any(p_ids) and public.has_finance_access(s.organization_id)),'[]'::jsonb);
end $$;
create function public.get_statement_read_status(p_org uuid,p_month date) returns jsonb language plpgsql stable security definer set search_path='' as $$
declare n integer;rows jsonb;
begin
 if p_org is null or not public.has_ops_capability('finance.read',p_org) then raise exception 'Forbidden' using errcode='42501';end if;
 if p_month is null or not isfinite(p_month) or extract(day from p_month)<>1 then raise exception 'Month must start on day one' using errcode='22023';end if;
 select count(*) into n from public.monthly_client_statements where organization_id=p_org and month=p_month;
 select coalesce(jsonb_agg(jsonb_build_object('statement_id',s.id,'confirmation_count',(select count(*) from public.client_statement_read_receipts r where r.statement_id=s.id),'last_confirmed_at',(select max(confirmed_at) from public.client_statement_read_receipts r where r.statement_id=s.id)) order by s.published_at desc,s.id desc),'[]'::jsonb) into rows
 from (select id,published_at from public.monthly_client_statements where organization_id=p_org and month=p_month order by published_at desc,id desc limit 200)s;
 return jsonb_build_object('statement_count',n,'statements',rows);
end $$;
revoke all on function public.confirm_client_statement_read(uuid),public.get_client_statement_read_receipts(uuid[]),public.get_statement_read_status(uuid,date) from public,anon;
grant execute on function public.confirm_client_statement_read(uuid),public.get_client_statement_read_receipts(uuid[]),public.get_statement_read_status(uuid,date) to authenticated;
notify pgrst,'reload schema';
-- END 031_client_statement_read_receipts.sql

-- START 032_client_statement_navigation.sql
-- Read-only statement navigation and complete latest-month totals per authorized wallet.

create function public.get_client_monthly_statements(p_wallet uuid,p_month date,p_statement uuid) returns jsonb language plpgsql stable security definer set search_path='' as $$
begin
 if p_month is not null and (not isfinite(p_month) or extract(day from p_month)<>1) then raise exception 'Month must start on day one' using errcode='22023';end if;
 return coalesce((select jsonb_agg(jsonb_build_object('id',s.id,'wallet_id',s.wallet_id,'organization_id',s.organization_id,'organization_name',o.name,'month',s.month,'currency',s.currency,
 'advertising_service_minor',s.upstream_cny_minor::text,'operating_other_minor',s.service_cny_minor::text,'total_minor',s.total_cny_minor::text,'summary_zh',s.summary_zh,'usage',s.usage,'published_at',s.published_at) order by s.month desc,s.published_at desc,s.id desc)
 from (select * from public.monthly_client_statements where public.has_finance_access(organization_id) and (p_wallet is null or wallet_id=p_wallet) and (p_month is null or month=p_month) and (p_statement is null or id=p_statement) order by month desc,published_at desc,id desc limit 100)s join public.organizations o on o.id=s.organization_id),'[]'::jsonb);
end $$;
create or replace function public.get_client_monthly_statements() returns jsonb language sql stable security definer set search_path='' as $$
 select public.get_client_monthly_statements(null::uuid,null::date,null::uuid);
$$;
create function public.get_client_statement_summaries() returns jsonb language sql stable security definer set search_path='' as $$
 select coalesce(jsonb_agg(x.row order by x.wallet_id),'[]'::jsonb) from (
 select w.id wallet_id,jsonb_build_object('wallet_id',w.id,'month',latest.month,'statement_count',count(*),'advertising_service_minor',sum(s.upstream_cny_minor)::text,'operating_other_minor',sum(s.service_cny_minor)::text,'total_minor',sum(s.total_cny_minor)::text) row
 from public.client_wallets w join lateral (select month from public.monthly_client_statements where wallet_id=w.id order by month desc limit 1)latest on true
 join public.monthly_client_statements s on s.wallet_id=w.id and s.month=latest.month
 where w.currency='CNY' and public.has_finance_access(w.organization_id) group by w.id,latest.month
 )x;
$$;
revoke all on function public.get_client_monthly_statements(uuid,date,uuid),public.get_client_statement_summaries() from public,anon;
grant execute on function public.get_client_monthly_statements(uuid,date,uuid),public.get_client_statement_summaries() to authenticated;
notify pgrst,'reload schema';
-- END 032_client_statement_navigation.sql

-- START 033_client_monthly_funds.sql
-- Read-only monthly posted-funds reconciliation; no balance changes.

create function public.get_client_monthly_funds(p_wallet uuid,p_month date) returns jsonb
language plpgsql stable security definer set search_path='' as $$
declare w public.client_wallets%rowtype; a timestamptz; b timestamptz; result jsonb;
begin
 if p_month is null or not isfinite(p_month) or extract(day from p_month)<>1 or p_month<date '2000-01-01' or p_month>=date_trunc('month',now() at time zone 'America/Vancouver')::date then
 raise exception 'Select an ended calendar month' using errcode='22023';end if;
 select * into w from public.client_wallets where id=p_wallet and public.has_finance_access(organization_id);
 if not found then raise exception 'Forbidden' using errcode='42501';end if;
 a:=p_month::timestamp at time zone 'America/Vancouver';
 b:=(p_month+interval '1 month')::timestamp at time zone 'America/Vancouver';
 select jsonb_build_object('wallet_id',w.id,'organization_name',(select name from public.organizations where id=w.organization_id),'currency',w.currency,'month',p_month,'timezone','America/Vancouver','generated_at',now(),
 'opening_minor',coalesce(sum(e.amount_minor) filter(where e.posted_at<a),0)::text,
 'credits_minor',coalesce(sum(e.amount_minor) filter(where e.posted_at>=a and e.amount_minor>0),0)::text,
 'debits_minor',(-coalesce(sum(e.amount_minor) filter(where e.posted_at>=a and e.amount_minor<0),0))::text,
 'closing_minor',coalesce(sum(e.amount_minor),0)::text,
 'entry_count',count(*) filter(where e.posted_at>=a),
 'complete',count(*) filter(where e.posted_at>=a)<=1000,
 'entries',coalesce((select jsonb_agg(jsonb_build_object('id',x.id,'kind',x.kind,'amount_minor',x.amount_minor::text,'description',x.description,'posted_at',x.posted_at,
 'statement_id',(select s.id from public.monthly_client_statements s where s.wallet_id=w.id and x.source_reference='monthly-statement:'||s.id::text and x.kind in ('ad_spend','service_fee') and x.amount_minor<0)) order by x.posted_at,x.id)
 from (select * from public.wallet_entries where wallet_id=w.id and posted_at>=a and posted_at<b order by posted_at,id limit 1000)x),'[]'::jsonb)) into result
 from public.wallet_entries e where e.wallet_id=w.id and e.posted_at<b;
 return result;
end $$;
revoke all on function public.get_client_monthly_funds(uuid,date) from public,anon;
grant execute on function public.get_client_monthly_funds(uuid,date) to authenticated;
notify pgrst,'reload schema';
-- END 033_client_monthly_funds.sql

-- START 034_ops_monthly_funds.sql
-- Same read-only funds calculation for client and scoped staff; no new money writes.

create function public.build_monthly_funds_report(p_wallet uuid,p_month date) returns jsonb
language plpgsql stable security definer set search_path='' as $$
declare w public.client_wallets%rowtype; a timestamptz; b timestamptz; result jsonb;
begin
 if p_month is null or not isfinite(p_month) or extract(day from p_month)<>1 or p_month<date '2000-01-01' or p_month>=date_trunc('month',now() at time zone 'America/Vancouver')::date then
 raise exception 'Select an ended calendar month' using errcode='22023';end if;
 select * into w from public.client_wallets where id=p_wallet;
 if not found then raise exception 'Forbidden' using errcode='42501';end if;
 a:=p_month::timestamp at time zone 'America/Vancouver';
 b:=(p_month+interval '1 month')::timestamp at time zone 'America/Vancouver';
 select jsonb_build_object('wallet_id',w.id,'organization_name',(select name from public.organizations where id=w.organization_id),'currency',w.currency,'month',p_month,'timezone','America/Vancouver','generated_at',now(),
 'opening_minor',coalesce(sum(e.amount_minor) filter(where e.posted_at<a),0)::text,
 'credits_minor',coalesce(sum(e.amount_minor) filter(where e.posted_at>=a and e.amount_minor>0),0)::text,
 'debits_minor',(-coalesce(sum(e.amount_minor) filter(where e.posted_at>=a and e.amount_minor<0),0))::text,
 'closing_minor',coalesce(sum(e.amount_minor),0)::text,
 'entry_count',count(*) filter(where e.posted_at>=a),
 'complete',count(*) filter(where e.posted_at>=a)<=1000,
 'entries',coalesce((select jsonb_agg(jsonb_build_object('id',x.id,'kind',x.kind,'amount_minor',x.amount_minor::text,'description',x.description,'posted_at',x.posted_at,
 'statement_id',(select s.id from public.monthly_client_statements s where s.wallet_id=w.id and x.source_reference='monthly-statement:'||s.id::text and x.kind in ('ad_spend','service_fee') and x.amount_minor<0),'statement_month',(select s.month from public.monthly_client_statements s where s.wallet_id=w.id and x.source_reference='monthly-statement:'||s.id::text and x.kind in ('ad_spend','service_fee') and x.amount_minor<0)) order by x.posted_at,x.id)
 from (select * from public.wallet_entries where wallet_id=w.id and posted_at>=a and posted_at<b order by posted_at,id limit 1000)x),'[]'::jsonb)) into result
 from public.wallet_entries e where e.wallet_id=w.id and e.posted_at<b;
 return result;
end $$;
-- Only checked SECURITY DEFINER entry points may call the shared builder.
revoke all on function public.build_monthly_funds_report(uuid,date) from public,anon,authenticated,service_role;
create or replace function public.get_client_monthly_funds(p_wallet uuid,p_month date) returns jsonb
language plpgsql stable security definer set search_path='' as $$
begin
 if not exists(select 1 from public.client_wallets where id=p_wallet and public.has_finance_access(organization_id)) then raise exception 'Forbidden' using errcode='42501';end if;
 return public.build_monthly_funds_report(p_wallet,p_month);
end $$;
create function public.get_ops_monthly_funds(p_org uuid,p_month date) returns jsonb
language plpgsql stable security definer set search_path='' as $$
declare wallet uuid;
begin
 if p_org is null or not public.has_ops_capability('finance.read',p_org) then raise exception 'Forbidden' using errcode='42501';end if;
 if p_month is null or not isfinite(p_month) or extract(day from p_month)<>1 or p_month<date '2000-01-01' or p_month>=date_trunc('month',now() at time zone 'America/Vancouver')::date then raise exception 'Select an ended calendar month' using errcode='22023';end if;
 if not exists(select 1 from public.organizations where id=p_org) then raise exception 'Unknown organization' using errcode='22023';end if;
 select id into wallet from public.client_wallets where organization_id=p_org and currency='CNY';
 if wallet is null then return null;end if;
 return public.build_monthly_funds_report(wallet,p_month);
end $$;
revoke all on function public.get_ops_monthly_funds(uuid,date) from public,anon;
grant execute on function public.get_ops_monthly_funds(uuid,date) to authenticated;
notify pgrst,'reload schema';
-- END 034_ops_monthly_funds.sql

-- START 035_statement_service_questions.sql
-- Connect client billing questions to immutable posted statements, reusing service threads.

alter table public.service_requests add column statement_id uuid references public.monthly_client_statements(id),add column statement_month date,add column statement_request_key uuid,add column statement_input_sha256 text;
alter table public.service_requests add constraint statement_question_fields check(
 (statement_id is null and statement_month is null and statement_request_key is null and statement_input_sha256 is null)
 or (statement_id is not null and statement_month is not null and extract(day from statement_month)=1 and statement_request_key is not null and statement_input_sha256 is not null and statement_input_sha256 ~ '^[0-9a-f]{64}$' and category='billing'));
create unique index service_statement_request_key on public.service_requests(created_by,statement_request_key) where statement_request_key is not null;
create index service_statement_questions on public.service_requests(statement_id,updated_at desc) where statement_id is not null;
create function public.guard_statement_question() returns trigger language plpgsql security definer set search_path='' as $$
begin
 if TG_OP='UPDATE' and (NEW.statement_id,NEW.statement_month,NEW.statement_request_key,NEW.statement_input_sha256) is distinct from (OLD.statement_id,OLD.statement_month,OLD.statement_request_key,OLD.statement_input_sha256) then raise exception 'Statement association is immutable' using errcode='23514';end if;
 if NEW.statement_id is not null and not exists(select 1 from public.monthly_client_statements s where s.id=NEW.statement_id and s.organization_id=NEW.organization_id and s.month=NEW.statement_month) then raise exception 'Statement organization or month mismatch' using errcode='23514';end if;
 return NEW;
end $$;
revoke all on function public.guard_statement_question() from public,anon,authenticated;
create trigger statement_question_guard before insert or update on public.service_requests for each row execute function public.guard_statement_question();
grant select(statement_id,statement_month) on public.service_requests to authenticated;
create function public.create_statement_question(p_statement uuid,p_request uuid,p_subject text,p_body text) returns uuid
language plpgsql security definer set search_path='' as $$
declare s public.monthly_client_statements%rowtype;r public.service_requests%rowtype;fingerprint text;result uuid;
begin
 select * into s from public.monthly_client_statements where id=p_statement;
 if not found or auth.uid() is null or exists(select 1 from public.staff_members where user_id=auth.uid()) or not public.has_finance_access(s.organization_id) then raise exception 'Forbidden' using errcode='42501';end if;
 if p_request is null or p_subject is null or char_length(btrim(p_subject)) not between 3 and 160 or p_body is null or char_length(btrim(p_body)) not between 3 and 1500 then raise exception 'Invalid billing question' using errcode='22023';end if;
 fingerprint:=encode(sha256(convert_to(jsonb_build_array(btrim(p_subject),btrim(p_body))::text,'UTF8')),'hex');
 perform 1 from public.organizations where id=s.organization_id for update;
 select * into r from public.service_requests where created_by=auth.uid() and statement_request_key=p_request;
 if found then
 if r.statement_id<>s.id or r.statement_input_sha256<>fingerprint then raise exception 'Request key conflict' using errcode='22023';end if;
 return r.id;
 end if;
 if (select count(*) from public.service_requests where organization_id=s.organization_id and status<>'resolved')>=20 then raise exception 'Open request limit' using errcode='54000';end if;
 insert into public.service_requests(organization_id,category,subject,created_by,statement_id,statement_month,statement_request_key,statement_input_sha256)
 values(s.organization_id,'billing',btrim(p_subject),auth.uid(),s.id,s.month,p_request,fingerprint) returning id into result;
 insert into public.service_request_messages(request_id,body,author_id,author_role) values(result,btrim(p_body),auth.uid(),'client');
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'service_request',result,'INSERT',jsonb_build_object('organization_id',s.organization_id,'category','billing','statement_id',s.id));
 return result;
end $$;
revoke all on function public.create_statement_question(uuid,uuid,text,text) from public,anon;
grant execute on function public.create_statement_question(uuid,uuid,text,text) to authenticated;
notify pgrst,'reload schema';
-- END 035_statement_service_questions.sql

-- START 036_statement_question_workbench.sql
-- Read-only monthly billing-question queue. Existing reply/status workflow is unchanged.

create function public.get_statement_question_workbench(p_org uuid,p_month date) returns jsonb
language plpgsql stable security definer set search_path='' as $$
declare result jsonb;
begin
 if p_org is null or not public.has_ops_capability('finance.read',p_org) then raise exception 'Forbidden' using errcode='42501';end if;
 if p_month is null or not isfinite(p_month) or extract(day from p_month)<>1 or p_month<date '2000-01-01' then raise exception 'Month must start on day one' using errcode='22023';end if;
 if not exists(select 1 from public.organizations where id=p_org) then raise exception 'Unknown organization' using errcode='22023';end if;
 with scoped as (
 select r.id,r.organization_id,r.category,r.subject,r.status,r.created_at,r.updated_at,r.statement_id,r.statement_month
 from public.service_requests r join public.monthly_client_statements s on s.id=r.statement_id and s.organization_id=r.organization_id and s.month=r.statement_month
 where r.organization_id=p_org and r.statement_month=p_month and r.category='billing'
 ), limited as (select * from scoped order by (status='resolved'),updated_at desc,id desc limit 100)
 select jsonb_build_object('organization_id',p_org,'month',p_month,'total_count',count(*),'open_count',count(*) filter(where status='open'),'in_progress_count',count(*) filter(where status='in_progress'),'resolved_count',count(*) filter(where status='resolved'),'truncated',count(*)>100,
 'rows',coalesce((select jsonb_agg(to_jsonb(l) order by (l.status='resolved'),l.updated_at desc,l.id desc) from limited l),'[]'::jsonb)) into result from scoped;
 return result;
end $$;
revoke all on function public.get_statement_question_workbench(uuid,date) from public,anon;
grant execute on function public.get_statement_question_workbench(uuid,date) to authenticated;
notify pgrst,'reload schema';
-- END 036_statement_question_workbench.sql

-- START 037_service_reply_receipts.sql
-- Reply receipts protect retries; they do not change billing or money.

alter table public.service_request_messages
 add column reply_request_key uuid,
 add column reply_input_sha256 text,
 add column reply_result_status text;
alter table public.service_request_messages add constraint service_reply_receipt_fields check(
 (reply_request_key is null and reply_input_sha256 is null and reply_result_status is null)
 or (reply_request_key is not null and reply_input_sha256 is not null and reply_input_sha256 ~ '^[0-9a-f]{64}$'
 and reply_result_status is not null and reply_result_status in ('open','in_progress','resolved')));
create unique index service_reply_actor_key on public.service_request_messages(author_id,reply_request_key) where reply_request_key is not null;
-- Existing authenticated column grants deliberately exclude the key, digest and receipt status.
create function public.guard_service_reply_receipt() returns trigger language plpgsql set search_path='' as $$
begin raise exception 'Confirmed service replies are immutable' using errcode='23514';end $$;
revoke all on function public.guard_service_reply_receipt() from public,anon,authenticated;
create trigger immutable_service_reply before update or delete on public.service_request_messages
 for each row when (OLD.reply_request_key is not null) execute function public.guard_service_reply_receipt();
create function public.reply_service_request_once(p_id uuid,p_request uuid,p_body text,p_status text) returns jsonb
language plpgsql security definer set search_path='' as $$
declare r public.service_requests%rowtype;m public.service_request_messages%rowtype;staff boolean;fingerprint text;next_status text;
begin
 if auth.uid() is null then raise exception 'Forbidden' using errcode='42501';end if;
 if p_request is null or p_body is null or char_length(btrim(p_body)) not between 3 and 1500 then raise exception 'Invalid reply' using errcode='22023';end if;
 -- Serialize reuse of an actor's key, including attempts to reuse it on another thread.
 perform pg_advisory_xact_lock(hashtextextended(auth.uid()::text||':'||p_request::text,370037));
 select * into r from public.service_requests where id=p_id for update;
 if not found or not public.can_read_service_request(r.organization_id,r.category) then raise exception 'Forbidden' using errcode='42501';end if;
 staff:=exists(select 1 from public.staff_members where user_id=auth.uid());
 if staff and (p_status is null or p_status not in ('open','in_progress','resolved')) then raise exception 'Invalid status' using errcode='22023';end if;
 fingerprint:=encode(sha256(convert_to(jsonb_build_array(btrim(p_body),case when staff then p_status else null end)::text,'UTF8')),'hex');
 select * into m from public.service_request_messages where author_id=auth.uid() and reply_request_key=p_request;
 if found then
  if m.request_id<>p_id or m.reply_input_sha256<>fingerprint then raise exception 'Reply key conflict' using errcode='40001';end if;
  return jsonb_build_object('message_id',m.id,'request_id',m.request_id,'status',m.reply_result_status,'created_at',m.created_at,'replayed',true);
 end if;
 if (select count(*) from public.service_request_messages where request_id=p_id)>=200 then raise exception 'Message limit' using errcode='54000';end if;
 next_status:=case when staff then p_status when r.status='resolved' then 'open' else r.status end;
 insert into public.service_request_messages(request_id,body,author_id,author_role,reply_request_key,reply_input_sha256,reply_result_status)
 values(p_id,btrim(p_body),auth.uid(),case when staff then 'staff' else 'client' end,p_request,fingerprint,next_status) returning * into m;
 update public.service_requests set status=next_status,updated_at=now() where id=p_id;
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'service_request',p_id,'UPDATE',jsonb_build_object('status',case when staff then next_status else 'client_reply' end,'message_id',m.id,'idempotent_reply',true));
 return jsonb_build_object('message_id',m.id,'request_id',m.request_id,'status',m.reply_result_status,'created_at',m.created_at,'replayed',false);
end $$;
revoke all on function public.reply_service_request_once(uuid,uuid,text,text) from public,anon;
grant execute on function public.reply_service_request_once(uuid,uuid,text,text) to authenticated;
notify pgrst,'reload schema';
-- END 037_service_reply_receipts.sql

-- START 038_scoped_live_accounts.sql
-- Real authenticated, organization-scoped accounts. No users, grants or money are seeded.

create table public.live_access_accounts(
 user_id uuid primary key references auth.users(id),organization_id uuid not null references public.organizations(id),
 role text not null check(role in ('investor','client','sales')),label text not null check(char_length(label) between 3 and 80),
 expected_email text not null check(char_length(expected_email) between 3 and 254),active boolean not null default false,
 revision integer not null default 1 check(revision>0),session_after timestamptz not null default clock_timestamp(),
 changed_by uuid not null references auth.users(id),changed_at timestamptz not null default now(),note text not null check(char_length(btrim(note)) between 3 and 1000)
);
create table public.live_sales_updates(
 id uuid primary key default gen_random_uuid(),user_id uuid not null references public.live_access_accounts(user_id),organization_id uuid not null references public.organizations(id),request_id uuid not null,
 input_hash text not null,note text not null check(char_length(btrim(note)) between 3 and 1000),created_at timestamptz not null default now(),unique(user_id,request_id)
);
alter table public.live_access_accounts enable row level security;
alter table public.live_sales_updates enable row level security;
revoke all on public.live_access_accounts,public.live_sales_updates from public,anon,authenticated;
grant select on public.live_access_accounts to authenticated;
create policy admin_live_accounts on public.live_access_accounts for select to authenticated using(public.has_staff_access(array['admin']::text[]));
-- Keep these dedicated identities out of legacy broad employee/member grants.
create function public.guard_live_account_grants() returns trigger language plpgsql security definer set search_path='' as $$
begin if exists(select 1 from public.live_access_accounts where user_id=NEW.user_id) then raise exception 'Scoped account cannot receive legacy grants' using errcode='42501';end if;return NEW;end $$;
revoke all on function public.guard_live_account_grants() from public,anon,authenticated;
create trigger live_no_staff before insert or update on public.staff_members for each row execute function public.guard_live_account_grants();
create trigger live_no_membership before insert or update on public.memberships for each row execute function public.guard_live_account_grants();
create function public.set_live_account_access(p_user uuid,p_org uuid,p_role text,p_label text,p_email text,p_active boolean,p_revision integer,p_note text) returns integer language plpgsql security definer set search_path='' as $$
declare prior public.live_access_accounts%rowtype;u jsonb;r integer;
begin
 if not public.has_staff_access(array['admin']::text[]) or p_user=auth.uid() then raise exception 'Forbidden' using errcode='42501';end if;
 if p_role is null or p_role not in ('investor','client','sales') or p_label is null or char_length(btrim(p_label)) not between 3 and 80 or p_email is null or p_active is null or p_note is null or char_length(btrim(p_note)) not between 3 and 1000 then raise exception 'Invalid account' using errcode='22023';end if;
 perform pg_advisory_xact_lock(hashtextextended('live-access:'||p_user::text,0));
 select to_jsonb(a) into u from auth.users a where a.id=p_user;
 if u is null or lower(u->>'email') is distinct from lower(btrim(p_email)) or nullif(u->>'email_confirmed_at','') is null or nullif(u->>'deleted_at','') is not null then raise exception 'Verified email user required' using errcode='22023';end if;
 if not exists(select 1 from public.organizations where id=p_org) or exists(select 1 from public.staff_members where user_id=p_user) or exists(select 1 from public.memberships where user_id=p_user) then raise exception 'Dedicated scoped identity required' using errcode='22023';end if;
 select * into prior from public.live_access_accounts where user_id=p_user for update;
 if found then
  if prior.organization_id<>p_org or prior.role<>p_role or prior.expected_email<>lower(btrim(p_email)) then raise exception 'Account scope is immutable' using errcode='22023';end if;
  if p_revision is distinct from prior.revision then raise exception 'Stale account revision' using errcode='40001';end if;
  update public.live_access_accounts set active=p_active,label=btrim(p_label),note=btrim(p_note),revision=revision+1,session_after=clock_timestamp(),changed_by=auth.uid(),changed_at=now() where user_id=p_user returning revision into r;
 else
  if p_revision is distinct from 0 then raise exception 'Stale account revision' using errcode='40001';end if;
  insert into public.live_access_accounts(user_id,organization_id,role,label,expected_email,active,changed_by,note) values(p_user,p_org,p_role,btrim(p_label),lower(btrim(p_email)),p_active,auth.uid(),btrim(p_note)) returning revision into r;
 end if;
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'live_account_access',p_user,'UPDATE',jsonb_build_object('organization_id',p_org,'role',p_role,'active',p_active,'revision',r));return r;
end $$;
revoke all on function public.set_live_account_access(uuid,uuid,text,text,text,boolean,integer,text) from public,anon;
grant execute on function public.set_live_account_access(uuid,uuid,text,text,text,boolean,integer,text) to authenticated;
create function public.require_live_account(p_mfa boolean default true) returns public.live_access_accounts language plpgsql security definer set search_path='' as $$
declare a public.live_access_accounts%rowtype;u jsonb;sid uuid;started timestamptz;
begin
 select * into a from public.live_access_accounts where user_id=auth.uid();
 if not found or not a.active or (p_mfa and coalesce(auth.jwt()->>'aal','')<>'aal2') then raise exception 'Account unavailable or verification required' using errcode='42501';end if;
 select to_jsonb(v) into u from auth.users v where v.id=a.user_id;
 if lower(u->>'email') is distinct from a.expected_email or nullif(u->>'email_confirmed_at','') is null or nullif(u->>'deleted_at','') is not null or coalesce(nullif(u->>'banned_until','')::timestamptz,'-infinity')>now() then raise exception 'Account unavailable' using errcode='42501';end if;
 if exists(select 1 from public.staff_members where user_id=a.user_id) or exists(select 1 from public.memberships where user_id=a.user_id) then raise exception 'Conflicting account grants' using errcode='42501';end if;
 begin sid:=(auth.jwt()->>'session_id')::uuid;exception when others then raise exception 'Fresh sign-in required' using errcode='42501';end;
 select s.created_at into started from auth.sessions s where s.id=sid and s.user_id=a.user_id;
 if started is null or started<a.session_after then raise exception 'Fresh sign-in required' using errcode='42501';end if;
 return a;
end $$;
revoke all on function public.require_live_account(boolean) from public,anon,authenticated;
create function public.get_live_account_context(p_mfa boolean default true) returns jsonb language plpgsql security definer set search_path='' as $$
declare a public.live_access_accounts%rowtype;begin a:=public.require_live_account(p_mfa);return jsonb_build_object('user_id',a.user_id,'organization_id',a.organization_id,'organization_name',(select name from public.organizations where id=a.organization_id),'role',a.role,'label',a.label,'revision',a.revision);end $$;
revoke all on function public.get_live_account_context(boolean) from public,anon;
grant execute on function public.get_live_account_context(boolean) to authenticated;
create function public.has_live_client_access(p_org uuid) returns boolean language plpgsql security definer set search_path='' as $$
declare a public.live_access_accounts%rowtype;begin a:=public.require_live_account(true);return a.role='client' and a.organization_id=p_org;exception when others then return false;end $$;
revoke all on function public.has_live_client_access(uuid) from public,anon;
grant execute on function public.has_live_client_access(uuid) to authenticated;
create or replace function public.has_finance_access(p_org uuid,p_write boolean default false) returns boolean language sql stable security definer set search_path='' as $$
 select case when exists(select 1 from public.live_access_accounts where user_id=auth.uid()) then public.has_live_client_access(p_org) else exists(select 1 from public.finance_access f join public.memberships m using(organization_id,user_id) where f.organization_id=p_org and f.user_id=auth.uid() and (not p_write or f.role='manager')) end;
$$;
-- Client questions/replies use the original audited service workflow; investor/sales cannot use it.
create or replace function public.can_read_service_request(p_org uuid,p_category text) returns boolean language sql stable security definer set search_path='' as $$
 select public.has_ops_capability(case when p_category='billing' then 'finance.read' else 'support.handle' end,p_org)
 or (not exists(select 1 from public.staff_members where user_id=auth.uid()) and ((exists(select 1 from public.memberships where organization_id=p_org and user_id=auth.uid()) and (p_category<>'billing' or public.has_finance_access(p_org))) or public.has_live_client_access(p_org)));
$$;
create function public.get_live_workspace() returns jsonb language plpgsql security definer set search_path='' as $$
declare a public.live_access_accounts%rowtype;wallets jsonb;statements jsonb;sources jsonb;profile jsonb;tickets jsonb;
begin
 a:=public.require_live_account(true);
 select jsonb_build_object('industry',industry,'country',country,'website',website,'status',status,'revision',revision,'notes',case when a.role='sales' then internal_notes else null end) into profile from public.client_profiles where organization_id=a.organization_id;
 if a.role<>'sales' then
 select coalesce(jsonb_agg(v),'[]') into wallets from (select w.id,w.currency,coalesce(sum(e.amount_minor),0)::text balance_minor from public.client_wallets w left join public.wallet_entries e on e.wallet_id=w.id where w.organization_id=a.organization_id group by w.id) v;
 select coalesce(jsonb_agg(v),'[]') into statements from (select id,wallet_id,month,total_cny_minor::text,upstream_cny_minor::text,service_cny_minor::text,summary_zh,usage,published_at from public.monthly_client_statements where organization_id=a.organization_id order by month desc,published_at desc limit 20) v;
 end if;
 if a.role='investor' then
 select coalesce(jsonb_agg(v),'[]') into sources from (select s.id,s.account_name,s.currency,s.since,s.until,s.check_status,s.period_spend_micros::text from public.ads_source_handoffs h join public.ads_reporting_bindings b on b.id=h.binding_id join public.ads_reporting_snapshots s on s.id=h.snapshot_id where b.organization_id=a.organization_id and b.active order by h.shared_at desc limit 10) v;
 end if;
 if a.role='sales' then select coalesce(jsonb_agg(v),'[]') into tickets from (select r.id,r.subject,r.status,r.category,r.updated_at,(select coalesce(jsonb_agg(m),'[]') from (select body,author_role,created_at from public.service_request_messages where request_id=r.id order by created_at desc limit 10)m) messages from public.service_requests r where r.organization_id=a.organization_id and r.category<>'billing' order by r.updated_at desc limit 20)v;end if;
 return jsonb_build_object('context',public.get_live_account_context(),'profile',profile,'wallets',coalesce(wallets,'[]'),'statements',coalesce(statements,'[]'),'sources',coalesce(sources,'[]'),'tickets',coalesce(tickets,'[]'));
end $$;
revoke all on function public.get_live_workspace() from public,anon;
grant execute on function public.get_live_workspace() to authenticated;
create function public.save_live_sales_followup(p_request uuid,p_revision integer,p_status text,p_note text) returns uuid language plpgsql security definer set search_path='' as $$
declare a public.live_access_accounts%rowtype;prior public.live_sales_updates%rowtype;digest text;result uuid;
begin
 perform 1 from public.live_access_accounts where user_id=auth.uid() for share;a:=public.require_live_account(true);
 if a.role<>'sales' then raise exception 'Forbidden' using errcode='42501';end if;
 if p_request is null or p_note is null or char_length(btrim(p_note)) not between 3 and 1000 or p_status is null or p_status not in ('prospect','onboarding','active','paused','closed') then raise exception 'Invalid follow-up' using errcode='22023';end if;
 digest:=encode(sha256(convert_to(jsonb_build_array(p_revision,p_status,btrim(p_note))::text,'UTF8')),'hex');
 perform pg_advisory_xact_lock(hashtextextended(auth.uid()::text||p_request::text,0));select * into prior from public.live_sales_updates where user_id=auth.uid() and request_id=p_request;
 if found then if prior.input_hash<>digest then raise exception 'Request conflict' using errcode='40001';end if;return prior.id;end if;
 update public.client_profiles set status=p_status,internal_notes=case when internal_notes='' then btrim(p_note) else internal_notes||E'\n'||btrim(p_note) end,revision=revision+1,updated_at=now() where organization_id=a.organization_id and revision=p_revision;
 if not found then raise exception 'Stale client revision or missing profile' using errcode='40001';end if;
 insert into public.live_sales_updates(user_id,organization_id,request_id,input_hash,note) values(a.user_id,a.organization_id,p_request,digest,btrim(p_note)) returning id into result;
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'live_sales_followup',result,'INSERT',jsonb_build_object('organization_id',a.organization_id,'status',p_status));return result;
end $$;
revoke all on function public.save_live_sales_followup(uuid,integer,text,text) from public,anon;
grant execute on function public.save_live_sales_followup(uuid,integer,text,text) to authenticated;
create function public.reply_live_customer_service(p_ticket uuid,p_request uuid,p_status text,p_body text) returns uuid language plpgsql security definer set search_path='' as $$
declare a public.live_access_accounts%rowtype;r public.service_requests%rowtype;prior public.service_request_messages%rowtype;digest text;result uuid;
begin
 perform 1 from public.live_access_accounts where user_id=auth.uid() for share;a:=public.require_live_account(true);
 if a.role<>'sales' then raise exception 'Forbidden' using errcode='42501';end if;
 if p_request is null or p_body is null or char_length(btrim(p_body)) not between 3 and 1500 or p_status is null or p_status not in ('open','in_progress','resolved') then raise exception 'Invalid reply' using errcode='22023';end if;
 select * into r from public.service_requests where id=p_ticket and organization_id=a.organization_id and category<>'billing' for update;
 if not found then raise exception 'Forbidden' using errcode='42501';end if;
 digest:=encode(sha256(convert_to(jsonb_build_array(btrim(p_body),p_status)::text,'UTF8')),'hex');
 select * into prior from public.service_request_messages where author_id=auth.uid() and reply_request_key=p_request;
 if found then if prior.request_id<>p_ticket or prior.reply_input_sha256<>digest then raise exception 'Request conflict' using errcode='40001';end if;return prior.id;end if;
 if (select count(*) from public.service_request_messages where request_id=p_ticket)>=100 then raise exception 'Reply limit' using errcode='54000';end if;
 update public.service_requests set status=p_status,updated_at=now() where id=p_ticket;
 insert into public.service_request_messages(request_id,body,author_id,author_role,reply_request_key,reply_input_sha256,reply_result_status) values(p_ticket,btrim(p_body),auth.uid(),'staff',p_request,digest,p_status) returning id into result;
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'live_service_reply',result,'INSERT',jsonb_build_object('organization_id',a.organization_id,'request_id',p_ticket,'status',p_status));return result;
end $$;
revoke all on function public.reply_live_customer_service(uuid,uuid,text,text) from public,anon;
grant execute on function public.reply_live_customer_service(uuid,uuid,text,text) to authenticated;
notify pgrst,'reload schema';
-- END 038_scoped_live_accounts.sql

-- START 039_investor_business_readonly.sql
-- Global investor business read access. No staff grants or direct table access.

create function public.read_investor_business(p_section text,p_offset integer default 0,p_limit integer default 25) returns jsonb
language plpgsql security definer set search_path='' as $$
declare a public.live_access_accounts%rowtype;relation_name text;query_text text;records jsonb;total bigint;
begin
 a:=public.require_live_account(true);
 if a.role<>'investor' then raise exception 'Investor read access required' using errcode='42501';end if;
 if p_offset is null or p_offset<0 or p_offset>2147483600 or p_limit is null or p_limit<1 or p_limit>50 then raise exception 'Invalid page' using errcode='22023';end if;
 case p_section
when 'organizations' then relation_name:='organizations'; query_text:='select jsonb_build_object(''id'',t."id"::text,''name'',t."name"::text,''created_at'',t."created_at"::text) as record from public."organizations" t order by t."id",t."name" limit $1 offset $2';
when 'client_profiles' then relation_name:='client_profiles'; query_text:='select jsonb_build_object(''organization_id'',t."organization_id"::text,''legal_name'',t."legal_name"::text,''registration_number'',t."registration_number"::text,''country'',t."country"::text,''website'',t."website"::text,''industry'',t."industry"::text,''status'',t."status"::text,''internal_notes'',t."internal_notes"::text,''revision'',t."revision"::text,''created_at'',t."created_at"::text,''updated_at'',t."updated_at"::text) as record from public."client_profiles" t order by t."organization_id",t."legal_name" limit $1 offset $2';
when 'crm_contacts' then relation_name:='crm_contacts'; query_text:='select jsonb_build_object(''id'',t."id"::text,''inquiry_id'',t."inquiry_id"::text,''organization_id'',t."organization_id"::text,''name'',t."name"::text,''email'',t."email"::text,''notes'',t."notes"::text,''created_at'',t."created_at"::text,''phone_e164'',t."phone_e164"::text,''title'',t."title"::text,''contact_kind'',t."contact_kind"::text,''archived'',t."archived"::text) as record from public."crm_contacts" t order by t."id",t."inquiry_id" limit $1 offset $2';
when 'crm_opportunities' then relation_name:='crm_opportunities'; query_text:='select jsonb_build_object(''id'',t."id"::text,''contact_id'',t."contact_id"::text,''stage'',t."stage"::text,''estimated_value'',t."estimated_value"::text,''currency'',t."currency"::text,''created_at'',t."created_at"::text) as record from public."crm_opportunities" t order by t."id",t."contact_id" limit $1 offset $2';
when 'inquiries' then relation_name:='inquiries'; query_text:='select jsonb_build_object(''id'',t."id"::text,''company'',t."company"::text,''email'',t."email"::text,''message'',t."message"::text,''locale'',t."locale"::text,''status'',t."status"::text,''consent_at'',t."consent_at"::text,''consent_version'',t."consent_version"::text,''created_at'',t."created_at"::text,''phone_e164'',t."phone_e164"::text,''target_market'',t."target_market"::text,''converted_organization_id'',t."converted_organization_id"::text) as record from public."inquiries" t order by t."id",t."company" limit $1 offset $2';
when 'inquiry_notes' then relation_name:='inquiry_notes'; query_text:='select jsonb_build_object(''id'',t."id"::text,''inquiry_id'',t."inquiry_id"::text,''author_id'',t."author_id"::text,''body'',t."body"::text,''created_at'',t."created_at"::text) as record from public."inquiry_notes" t order by t."id",t."inquiry_id" limit $1 offset $2';
when 'customer_applications' then relation_name:='customer_applications'; query_text:='select jsonb_build_object(''id'',t."id"::text,''applicant_id'',t."applicant_id"::text,''legal_name'',t."legal_name"::text,''contact_name'',t."contact_name"::text,''phone_e164'',t."phone_e164"::text,''email'',t."email"::text,''website'',t."website"::text,''industry'',t."industry"::text,''target_market'',t."target_market"::text,''goals'',t."goals"::text,''locale'',t."locale"::text,''consent_at'',t."consent_at"::text,''consent_version'',t."consent_version"::text,''status'',t."status"::text,''revision'',t."revision"::text,''feedback'',t."feedback"::text,''organization_id'',t."organization_id"::text,''reviewed_by'',t."reviewed_by"::text,''reviewed_at'',t."reviewed_at"::text,''created_at'',t."created_at"::text,''updated_at'',t."updated_at"::text) as record from public."customer_applications" t order by t."id",t."applicant_id" limit $1 offset $2';
when 'customer_application_history' then relation_name:='customer_application_history'; query_text:='select jsonb_build_object(''id'',t."id"::text,''application_id'',t."application_id"::text,''revision'',t."revision"::text,''event'',t."event"::text,''actor_id'',t."actor_id"::text,''created_at'',t."created_at"::text) as record from public."customer_application_history" t order by t."id",t."application_id" limit $1 offset $2';
when 'client_contracts' then relation_name:='client_contracts'; query_text:='select jsonb_build_object(''id'',t."id"::text,''organization_id'',t."organization_id"::text,''template_version'',t."template_version"::text,''template_body'',t."template_body"::text,''title'',t."title"::text,''client_legal_name'',t."client_legal_name"::text,''provider_legal_name'',t."provider_legal_name"::text,''service_scope'',t."service_scope"::text,''pricing_terms'',t."pricing_terms"::text,''refund_terms'',t."refund_terms"::text,''starts_on'',t."starts_on"::text,''ends_on'',t."ends_on"::text,''status'',t."status"::text,''client_visible'',t."client_visible"::text,''signature_reference'',t."signature_reference"::text,''signed_on'',t."signed_on"::text,''created_by'',t."created_by"::text,''created_at'',t."created_at"::text,''updated_at'',t."updated_at"::text) as record from public."client_contracts" t order by t."id",t."organization_id" limit $1 offset $2';
when 'projects' then relation_name:='projects'; query_text:='select jsonb_build_object(''id'',t."id"::text,''organization_id'',t."organization_id"::text,''ad_account_id'',t."ad_account_id"::text,''name'',t."name"::text,''target_market'',t."target_market"::text,''status'',t."status"::text,''budget_amount'',t."budget_amount"::text,''currency'',t."currency"::text,''created_by'',t."created_by"::text,''created_at'',t."created_at"::text,''updated_at'',t."updated_at"::text) as record from public."projects" t order by t."id",t."organization_id" limit $1 offset $2';
when 'project_submissions' then relation_name:='project_submissions'; query_text:='select jsonb_build_object(''id'',t."id"::text,''project_id'',t."project_id"::text,''kind'',t."kind"::text,''version'',t."version"::text,''title'',t."title"::text,''body'',t."body"::text,''reference_url'',t."reference_url"::text,''author_id'',t."author_id"::text,''author_role'',t."author_role"::text,''created_at'',t."created_at"::text) as record from public."project_submissions" t order by t."id",t."project_id" limit $1 offset $2';
when 'project_reviews' then relation_name:='project_reviews'; query_text:='select jsonb_build_object(''id'',t."id"::text,''submission_id'',t."submission_id"::text,''decision'',t."decision"::text,''feedback'',t."feedback"::text,''reviewer_id'',t."reviewer_id"::text,''reviewer_role'',t."reviewer_role"::text,''created_at'',t."created_at"::text) as record from public."project_reviews" t order by t."id",t."submission_id" limit $1 offset $2';
when 'project_activity' then relation_name:='project_activity'; query_text:='select jsonb_build_object(''id'',t."id"::text,''project_id'',t."project_id"::text,''event_type'',t."event_type"::text,''detail'',t."detail"::text,''actor_id'',t."actor_id"::text,''actor_role'',t."actor_role"::text,''created_at'',t."created_at"::text) as record from public."project_activity" t order by t."id",t."project_id" limit $1 offset $2';
when 'ad_accounts' then relation_name:='ad_accounts'; query_text:='select jsonb_build_object(''id'',t."id"::text,''organization_id'',t."organization_id"::text,''platform'',t."platform"::text,''external_id'',t."external_id"::text,''label'',t."label"::text,''connection_status'',t."connection_status"::text,''source_type'',t."source_type"::text,''last_synced_at'',t."last_synced_at"::text) as record from public."ad_accounts" t order by t."id",t."organization_id" limit $1 offset $2';
when 'campaigns' then relation_name:='campaigns'; query_text:='select jsonb_build_object(''id'',t."id"::text,''organization_id'',t."organization_id"::text,''ad_account_id'',t."ad_account_id"::text,''external_id'',t."external_id"::text,''name'',t."name"::text) as record from public."campaigns" t order by t."id",t."organization_id" limit $1 offset $2';
when 'campaign_metrics_daily' then relation_name:='campaign_metrics_daily'; query_text:='select jsonb_build_object(''organization_id'',t."organization_id"::text,''campaign_id'',t."campaign_id"::text,''day'',t."day"::text,''currency'',t."currency"::text,''impressions'',t."impressions"::text,''clicks'',t."clicks"::text,''spend'',t."spend"::text,''conversions'',t."conversions"::text) as record from public."campaign_metrics_daily" t order by t."organization_id",t."campaign_id",t."day" limit $1 offset $2';
when 'ad_sync_runs' then relation_name:='ad_sync_runs'; query_text:='select jsonb_build_object(''id'',t."id"::text,''ad_account_id'',t."ad_account_id"::text,''source_type'',t."source_type"::text,''status'',t."status"::text,''started_at'',t."started_at"::text,''finished_at'',t."finished_at"::text,''imported_records'',t."imported_records"::text,''error_code'',t."error_code"::text) as record from public."ad_sync_runs" t order by t."id",t."ad_account_id" limit $1 offset $2';
when 'ads_reporting_snapshots' then relation_name:='ads_reporting_snapshots'; query_text:='select jsonb_build_object(''id'',t."id"::text,''account_id'',t."account_id"::text,''account_name'',t."account_name"::text,''currency'',t."currency"::text,''timezone'',t."timezone"::text,''since'',t."since"::text,''until'',t."until"::text,''check_status'',t."check_status"::text,''daily_spend_micros'',t."daily_spend_micros"::text,''period_spend_micros'',t."period_spend_micros"::text,''created_by'',t."created_by"::text,''created_at'',t."created_at"::text,''daily_ad_data'',(select jsonb_agg(jsonb_build_object(''date'',d->>''date'',''spendMicros'',d->>''spendMicros'',''impressions'',d->>''impressions'',''clicks'',d->>''clicks''))::text from jsonb_array_elements(coalesce(t.report->''daily'',''[]''::jsonb))d)) as record from public."ads_reporting_snapshots" t order by t."id",t."account_id" limit $1 offset $2';
when 'ads_reporting_bindings' then relation_name:='ads_reporting_bindings'; query_text:='select jsonb_build_object(''id'',t."id"::text,''account_id'',t."account_id"::text,''ad_account_id'',t."ad_account_id"::text,''organization_id'',t."organization_id"::text,''ownership_reference'',t."ownership_reference"::text,''active'',t."active"::text,''revision'',t."revision"::text,''created_by'',t."created_by"::text,''created_at'',t."created_at"::text,''updated_by'',t."updated_by"::text,''updated_at'',t."updated_at"::text) as record from public."ads_reporting_bindings" t order by t."id",t."account_id" limit $1 offset $2';
when 'ads_source_handoffs' then relation_name:='ads_source_handoffs'; query_text:='select jsonb_build_object(''id'',t."id"::text,''snapshot_id'',t."snapshot_id"::text,''binding_id'',t."binding_id"::text,''note'',t."note"::text,''shared_by'',t."shared_by"::text,''shared_at'',t."shared_at"::text) as record from public."ads_source_handoffs" t order by t."id",t."snapshot_id" limit $1 offset $2';
when 'ads_monthly_coverage_checks' then relation_name:='ads_monthly_coverage_checks'; query_text:='select jsonb_build_object(''id'',t."id"::text,''snapshot_id'',t."snapshot_id"::text,''prepared_by'',t."prepared_by"::text,''prepared_at'',t."prepared_at"::text,''kind'',t."kind"::text,''amount_micros'',t."amount_micros"::text,''impressions'',t."impressions"::text,''clicks'',t."clicks"::text,''evidence_reference'',t."evidence_reference"::text,''active_from'',t."active_from"::text,''note'',t."note"::text) as record from public."ads_monthly_coverage_checks" t order by t."id",t."snapshot_id" limit $1 offset $2';
when 'ads_monthly_coverage_reviews' then relation_name:='ads_monthly_coverage_reviews'; query_text:='select jsonb_build_object(''check_id'',t."check_id"::text,''snapshot_id'',t."snapshot_id"::text,''decision'',t."decision"::text,''reviewed_by'',t."reviewed_by"::text,''reviewed_at'',t."reviewed_at"::text,''note'',t."note"::text) as record from public."ads_monthly_coverage_reviews" t order by t."check_id",t."snapshot_id" limit $1 offset $2';
when 'agency_fee_rule_drafts' then relation_name:='agency_fee_rule_drafts'; query_text:='select jsonb_build_object(''id'',t."id"::text,''organization_id'',t."organization_id"::text,''unit_code'',t."unit_code"::text,''currency'',t."currency"::text,''revision'',t."revision"::text,''effective_month'',t."effective_month"::text,''mode'',t."mode"::text,''basis'',t."basis"::text,''basis_points'',t."basis_points"::text,''fixed_minor'',t."fixed_minor"::text,''minimum_minor'',t."minimum_minor"::text,''waive_when_zero'',t."waive_when_zero"::text,''note'',t."note"::text,''created_by'',t."created_by"::text,''created_at'',t."created_at"::text) as record from public."agency_fee_rule_drafts" t order by t."id",t."organization_id" limit $1 offset $2';
when 'agency_quote_snapshots' then relation_name:='agency_quote_snapshots'; query_text:='select jsonb_build_object(''id'',t."id"::text,''organization_id'',t."organization_id"::text,''period'',t."period"::text,''revision'',t."revision"::text,''created_by'',t."created_by"::text,''created_at'',t."created_at"::text,''sourceCadMinor'',t.private_snapshot->>''sourceCadMinor'',''rate'',t.private_snapshot->>''rate'',''upstreamCnyMinor'',t.private_snapshot->>''upstreamCnyMinor'',''totalCnyMinor'',t.private_snapshot->>''totalCnyMinor'',''finalMinor'',t.private_snapshot->>''finalMinor'',''customerCostMinor'',t.private_snapshot->>''customerCostMinor'',''costUnit'',t.private_snapshot->>''costUnit'',''note'',t.private_snapshot->>''note'') as record from public."agency_quote_snapshots" t order by t."id",t."organization_id" limit $1 offset $2';
when 'agency_quote_lifecycle' then relation_name:='agency_quote_lifecycle'; query_text:='select jsonb_build_object(''quote_id'',t."quote_id"::text,''archived'',t."archived"::text,''revision'',t."revision"::text,''updated_by'',t."updated_by"::text,''updated_at'',t."updated_at"::text) as record from public."agency_quote_lifecycle" t order by t."quote_id",t."archived" limit $1 offset $2';
when 'agency_quote_derivations' then relation_name:='agency_quote_derivations'; query_text:='select jsonb_build_object(''quote_id'',t."quote_id"::text,''parent_id'',t."parent_id"::text) as record from public."agency_quote_derivations" t order by t."quote_id",t."parent_id" limit $1 offset $2';
when 'billing_fx_quotes' then relation_name:='billing_fx_quotes'; query_text:='select jsonb_build_object(''id'',t."id"::text,''cad_cny_rate'',t."cad_cny_rate"::text,''value_date'',t."value_date"::text,''quoted_at'',t."quoted_at"::text,''source_name'',t."source_name"::text,''is_demo'',t."is_demo"::text) as record from public."billing_fx_quotes" t order by t."id",t."cad_cny_rate" limit $1 offset $2';
when 'client_wallets' then relation_name:='client_wallets'; query_text:='select jsonb_build_object(''id'',t."id"::text,''organization_id'',t."organization_id"::text,''currency'',t."currency"::text,''created_at'',t."created_at"::text) as record from public."client_wallets" t order by t."id",t."organization_id" limit $1 offset $2';
when 'wallet_entries' then relation_name:='wallet_entries'; query_text:='select jsonb_build_object(''id'',t."id"::text,''wallet_id'',t."wallet_id"::text,''organization_id'',t."organization_id"::text,''currency'',t."currency"::text,''kind'',t."kind"::text,''amount_minor'',t."amount_minor"::text,''description'',t."description"::text,''source_reference'',t."source_reference"::text,''posted_at'',t."posted_at"::text) as record from public."wallet_entries" t order by t."id",t."wallet_id" limit $1 offset $2';
when 'client_topups' then relation_name:='client_topups'; query_text:='select jsonb_build_object(''id'',t."id"::text,''wallet_id'',t."wallet_id"::text,''organization_id'',t."organization_id"::text,''currency'',t."currency"::text,''amount_minor'',t."amount_minor"::text,''reference'',t."reference"::text,''status'',t."status"::text,''requested_by'',t."requested_by"::text,''created_at'',t."created_at"::text) as record from public."client_topups" t order by t."id",t."wallet_id" limit $1 offset $2';
when 'bank_receipts' then relation_name:='bank_receipts'; query_text:='select jsonb_build_object(''id'',t."id"::text,''wallet_id'',t."wallet_id"::text,''organization_id'',t."organization_id"::text,''currency'',t."currency"::text,''collection_account_id'',t."collection_account_id"::text,''topup_id'',t."topup_id"::text,''amount_minor'',t."amount_minor"::text,''payer_name'',t."payer_name"::text,''bank_reference'',t."bank_reference"::text,''booked_date'',t."booked_date"::text,''evidence_reference'',t."evidence_reference"::text,''status'',t."status"::text,''prepared_by'',t."prepared_by"::text,''prepared_at'',t."prepared_at"::text,''reviewed_by'',t."reviewed_by"::text,''reviewed_at'',t."reviewed_at"::text,''review_note'',t."review_note"::text) as record from public."bank_receipts" t order by t."id",t."wallet_id" limit $1 offset $2';
when 'monthly_ad_reports' then relation_name:='monthly_ad_reports'; query_text:='select jsonb_build_object(''id'',t."id"::text,''wallet_id'',t."wallet_id"::text,''organization_id'',t."organization_id"::text,''currency'',t."currency"::text,''ad_account_id'',t."ad_account_id"::text,''source_account_name'',t."source_account_name"::text,''month'',t."month"::text,''version'',t."version"::text,''ad_spend_minor'',t."ad_spend_minor"::text,''service_fee_minor'',t."service_fee_minor"::text,''source_language'',t."source_language"::text,''translation_status'',t."translation_status"::text,''source_filename'',t."source_filename"::text,''source_timezone'',t."source_timezone"::text,''summary_zh'',t."summary_zh"::text,''summary_en'',t."summary_en"::text,''reviewed_by'',t."reviewed_by"::text,''published_at'',t."published_at"::text,''source_currency'',t."source_currency"::text,''source_ad_spend_minor'',t."source_ad_spend_minor"::text,''fx_quote_id'',t."fx_quote_id"::text,''settlement_date'',t."settlement_date"::text,''fee_basis_points'',t."fee_basis_points"::text,''fee_agreement_reference'',t."fee_agreement_reference"::text) as record from public."monthly_ad_reports" t order by t."id",t."wallet_id" limit $1 offset $2';
when 'monthly_ad_report_lines' then relation_name:='monthly_ad_report_lines'; query_text:='select jsonb_build_object(''id'',t."id"::text,''report_id'',t."report_id"::text,''campaign'',t."campaign"::text,''market'',t."market"::text,''impressions'',t."impressions"::text,''clicks'',t."clicks"::text,''spend_minor'',t."spend_minor"::text,''source_cad_minor'',t."source_cad_minor"::text) as record from public."monthly_ad_report_lines" t order by t."id",t."report_id" limit $1 offset $2';
when 'monthly_settlement_drafts' then relation_name:='monthly_settlement_drafts'; query_text:='select jsonb_build_object(''id'',t."id"::text,''organization_id'',t."organization_id"::text,''binding_id'',t."binding_id"::text,''snapshot_id'',t."snapshot_id"::text,''quote_id'',t."quote_id"::text,''month'',t."month"::text,''source_cad_minor'',t."source_cad_minor"::text,''total_cny_minor'',t."total_cny_minor"::text,''agreement_reference'',t."agreement_reference"::text,''note'',t."note"::text,''prepared_by'',t."prepared_by"::text,''prepared_at'',t."prepared_at"::text,''coverage_kind'',t."coverage_kind"::text,''coverage_check_id'',t."coverage_check_id"::text) as record from public."monthly_settlement_drafts" t order by t."id",t."organization_id" limit $1 offset $2';
when 'monthly_settlement_reviews' then relation_name:='monthly_settlement_reviews'; query_text:='select jsonb_build_object(''draft_id'',t."draft_id"::text,''decision'',t."decision"::text,''note'',t."note"::text,''reviewed_by'',t."reviewed_by"::text,''reviewed_at'',t."reviewed_at"::text) as record from public."monthly_settlement_reviews" t order by t."draft_id",t."decision" limit $1 offset $2';
when 'monthly_client_statements' then relation_name:='monthly_client_statements'; query_text:='select jsonb_build_object(''id'',t."id"::text,''draft_id'',t."draft_id"::text,''organization_id'',t."organization_id"::text,''binding_id'',t."binding_id"::text,''wallet_id'',t."wallet_id"::text,''month'',t."month"::text,''currency'',t."currency"::text,''upstream_cny_minor'',t."upstream_cny_minor"::text,''service_cny_minor'',t."service_cny_minor"::text,''total_cny_minor'',t."total_cny_minor"::text,''summary_zh'',t."summary_zh"::text,''published_by'',t."published_by"::text,''published_at'',t."published_at"::text) as record from public."monthly_client_statements" t order by t."id",t."draft_id" limit $1 offset $2';
when 'client_statement_read_receipts' then relation_name:='client_statement_read_receipts'; query_text:='select jsonb_build_object(''statement_id'',t."statement_id"::text,''user_id'',t."user_id"::text,''confirmed_at'',t."confirmed_at"::text) as record from public."client_statement_read_receipts" t order by t."statement_id",t."user_id" limit $1 offset $2';
when 'ops_source_packets' then relation_name:='ops_source_packets'; query_text:='select jsonb_build_object(''id'',t."id"::text,''organization_id'',t."organization_id"::text,''ad_account_id'',t."ad_account_id"::text,''period'',t."period"::text,''version'',t."version"::text,''source_currency'',t."source_currency"::text,''source_timezone'',t."source_timezone"::text,''source_language'',t."source_language"::text,''source_amount_minor'',t."source_amount_minor"::text,''source_reference'',t."source_reference"::text,''status'',t."status"::text,''source_feedback'',t."source_feedback"::text,''submitted_by'',t."submitted_by"::text,''submitted_at'',t."submitted_at"::text) as record from public."ops_source_packets" t order by t."id",t."organization_id" limit $1 offset $2';
when 'ops_reconciliations' then relation_name:='ops_reconciliations'; query_text:='select jsonb_build_object(''id'',t."id"::text,''packet_id'',t."packet_id"::text,''revision'',t."revision"::text,''fx_quote_id'',t."fx_quote_id"::text,''settlement_date'',t."settlement_date"::text,''ad_spend_cny_minor'',t."ad_spend_cny_minor"::text,''fee_minor'',t."fee_minor"::text,''fee_basis_points'',t."fee_basis_points"::text,''fee_agreement_reference'',t."fee_agreement_reference"::text,''status'',t."status"::text,''prepared_by'',t."prepared_by"::text,''prepared_at'',t."prepared_at"::text,''reviewed_by'',t."reviewed_by"::text,''reviewed_at'',t."reviewed_at"::text,''review_note'',t."review_note"::text) as record from public."ops_reconciliations" t order by t."id",t."packet_id" limit $1 offset $2';
when 'upstream_payment_records' then relation_name:='upstream_payment_records'; query_text:='select jsonb_build_object(''id'',t."id"::text,''organization_id'',t."organization_id"::text,''revision'',t."revision"::text,''bank_reference'',t."bank_reference"::text,''received_on'',t."received_on"::text,''received_cad_minor'',t."received_cad_minor"::text,''evidence_reference'',t."evidence_reference"::text,''note'',t."note"::text,''prepared_by'',t."prepared_by"::text,''prepared_at'',t."prepared_at"::text) as record from public."upstream_payment_records" t order by t."id",t."organization_id" limit $1 offset $2';
when 'upstream_payment_allocations' then relation_name:='upstream_payment_allocations'; query_text:='select jsonb_build_object(''payment_id'',t."payment_id"::text,''statement_id'',t."statement_id"::text,''amount_cad_minor'',t."amount_cad_minor"::text) as record from public."upstream_payment_allocations" t order by t."payment_id",t."statement_id" limit $1 offset $2';
when 'upstream_payment_reviews' then relation_name:='upstream_payment_reviews'; query_text:='select jsonb_build_object(''payment_id'',t."payment_id"::text,''decision'',t."decision"::text,''reviewed_by'',t."reviewed_by"::text,''note'',t."note"::text,''reviewed_at'',t."reviewed_at"::text) as record from public."upstream_payment_reviews" t order by t."payment_id",t."decision" limit $1 offset $2';
when 'upstream_payment_reversals' then relation_name:='upstream_payment_reversals'; query_text:='select jsonb_build_object(''id'',t."id"::text,''payment_id'',t."payment_id"::text,''revision'',t."revision"::text,''reason'',t."reason"::text,''evidence_reference'',t."evidence_reference"::text,''prepared_by'',t."prepared_by"::text,''prepared_at'',t."prepared_at"::text) as record from public."upstream_payment_reversals" t order by t."id",t."payment_id" limit $1 offset $2';
when 'upstream_reversal_reviews' then relation_name:='upstream_reversal_reviews'; query_text:='select jsonb_build_object(''reversal_id'',t."reversal_id"::text,''payment_id'',t."payment_id"::text,''decision'',t."decision"::text,''reviewed_by'',t."reviewed_by"::text,''note'',t."note"::text,''reviewed_at'',t."reviewed_at"::text) as record from public."upstream_reversal_reviews" t order by t."reversal_id",t."payment_id" limit $1 offset $2';
when 'service_requests' then relation_name:='service_requests'; query_text:='select jsonb_build_object(''id'',t."id"::text,''organization_id'',t."organization_id"::text,''category'',t."category"::text,''subject'',t."subject"::text,''status'',t."status"::text,''created_by'',t."created_by"::text,''created_at'',t."created_at"::text,''updated_at'',t."updated_at"::text,''statement_id'',t."statement_id"::text,''statement_month'',t."statement_month"::text) as record from public."service_requests" t order by t."id",t."organization_id" limit $1 offset $2';
when 'service_request_messages' then relation_name:='service_request_messages'; query_text:='select jsonb_build_object(''id'',t."id"::text,''body'',t."body"::text,''author_id'',t."author_id"::text,''author_role'',t."author_role"::text,''created_at'',t."created_at"::text,''reply_result_status'',t."reply_result_status"::text) as record from public."service_request_messages" t order by t."id",t."body" limit $1 offset $2';
when 'live_sales_updates' then relation_name:='live_sales_updates'; query_text:='select jsonb_build_object(''id'',t."id"::text,''user_id'',t."user_id"::text,''organization_id'',t."organization_id"::text,''note'',t."note"::text,''created_at'',t."created_at"::text) as record from public."live_sales_updates" t order by t."id",t."user_id" limit $1 offset $2';
when 'operating_units' then relation_name:='operating_units'; query_text:='select jsonb_build_object(''code'',t."code"::text,''label'',t."label"::text,''country'',t."country"::text,''kind'',t."kind"::text,''active'',t."active"::text) as record from public."operating_units" t order by t."code",t."label" limit $1 offset $2';
when 'client_operating_links' then relation_name:='client_operating_links'; query_text:='select jsonb_build_object(''organization_id'',t."organization_id"::text,''fulfilment_unit'',t."fulfilment_unit"::text,''market_unit'',t."market_unit"::text) as record from public."client_operating_links" t order by t."organization_id",t."fulfilment_unit" limit $1 offset $2';
 else raise exception 'Business section unavailable' using errcode='22023';end case;
 execute format('select count(*) from public.%I',relation_name) into total;
 execute 'select coalesce(jsonb_agg(record),''[]''::jsonb) from ('||query_text||') page' into records using p_limit,p_offset;
 return jsonb_build_object('section',p_section,'offset',p_offset,'limit',p_limit,'total',total,'rows',records);
end $$;
revoke all on function public.read_investor_business(text,integer,integer) from public,anon;
grant execute on function public.read_investor_business(text,integer,integer) to authenticated;
notify pgrst,'reload schema';
-- END 039_investor_business_readonly.sql

-- START 040_business_analytics.sql
-- Read-only analytics. Publication and financial workflows are unchanged.

create function public.get_business_analytics(p_from date,p_until date,p_org uuid default null) returns jsonb
language plpgsql security definer set search_path='' as $$
declare a public.live_access_accounts%rowtype;scope_id uuid;companies jsonb;daily jsonb;statements jsonb;cash jsonb;balances jsonb;pipeline jsonb;projects jsonb;service jsonb;followups jsonb;result jsonb;
begin
 a:=public.require_live_account(true);
 if p_from is null or p_until is null or p_until<p_from or p_until-p_from>365 then raise exception 'Invalid analytics range' using errcode='22023';end if;
 if a.role<>'investor' and p_org is not null and p_org<>a.organization_id then raise exception 'Forbidden company' using errcode='42501';end if;
 scope_id:=case when a.role='investor' then p_org else a.organization_id end;
 if scope_id is not null and not exists(select 1 from public.organizations where id=scope_id) then raise exception 'Unknown company' using errcode='22023';end if;
 select coalesce(jsonb_agg(jsonb_build_object('id',o.id,'name',o.name,'createdAt',o.created_at) order by o.name,o.id),'[]') into companies from public.organizations o where a.role='investor' or o.id=scope_id;
 if a.role='investor' then
  with rows as (
   select distinct on(s.account_id,d->>'date') s.account_id,s.account_name,s.currency,s.timezone,b.organization_id,d,s.id,s.created_at,s.check_status,coalesce(s.report->>'coverageKind','pending') coverage
   from public.ads_reporting_snapshots s left join public.ads_reporting_bindings b on b.account_id=s.account_id
   cross join lateral jsonb_array_elements(s.report->'daily') d
   where (scope_id is null or b.organization_id=scope_id) and s.since<=p_until and s.until>=p_from
    and d->>'date' between p_from::text and p_until::text
    and d->>'impressions' ~ '^[0-9]{1,20}$' and d->>'clicks' ~ '^[0-9]{1,20}$' and d->>'spendMicros' ~ '^[0-9]{1,20}$'
   order by s.account_id,d->>'date',s.created_at desc,s.id desc
  ) select coalesce(jsonb_agg(jsonb_build_object('date',d->>'date','accountId',account_id,'accountName',account_name,'companyId',organization_id,'currency',currency,'timezone',timezone,'impressions',d->>'impressions','clicks',d->>'clicks','spendMicros',d->>'spendMicros','sourceId',id,'sourceAt',created_at,'status',case when check_status='matched' and coverage in ('complete_rows','aggregate_verified') then 'matched' else 'pending' end) order by account_id,d->>'date'),'[]') into daily from rows;
 elsif a.role='client' then
  -- Client performance uses published customer metrics only. Internal source spend/FX is never projected.
  with rows as (
   select distinct on(s.binding_id,d->>'date') b.account_id,s.usage->>'account_name' account_name,s.usage->>'timezone' timezone,d,s.id,s.published_at
   from public.monthly_client_statements s join public.ads_reporting_bindings b on b.id=s.binding_id and b.organization_id=s.organization_id
   cross join lateral jsonb_array_elements(s.usage->'daily') d
   where s.organization_id=scope_id and d->>'date' between p_from::text and p_until::text
    and d->>'impressions' ~ '^[0-9]{1,20}$' and d->>'clicks' ~ '^[0-9]{1,20}$'
   order by s.binding_id,d->>'date',s.published_at desc,s.id desc
  ) select coalesce(jsonb_agg(jsonb_build_object('date',d->>'date','accountId',account_id,'accountName',account_name,'companyId',scope_id,'currency',null,'timezone',timezone,'impressions',d->>'impressions','clicks',d->>'clicks','spendMicros',null,'sourceId',id,'sourceAt',published_at,'status','published') order by account_id,d->>'date'),'[]') into daily from rows;
 end if;
 if a.role in ('investor','client') then
  select coalesce(jsonb_agg(jsonb_build_object('id',s.id,'walletId',s.wallet_id,'companyId',s.organization_id,'month',s.month,'advertisingMinor',s.upstream_cny_minor::text,'otherMinor',s.service_cny_minor::text,'totalMinor',s.total_cny_minor::text,'publishedAt',s.published_at) order by s.month,s.id),'[]') into statements from public.monthly_client_statements s where (scope_id is null or s.organization_id=scope_id) and s.month<=p_until and (s.month+interval '1 month'-interval '1 day')::date>=p_from;
  select coalesce(jsonb_agg(jsonb_build_object('date',day_key,'currency',currency,'creditedMinor',credit::text) order by day_key,currency),'[]') into cash from (
   select (e.posted_at at time zone 'UTC')::date day_key,e.currency,sum(e.amount_minor) credit from public.wallet_entries e where (scope_id is null or e.organization_id=scope_id) and e.kind='topup' and (e.posted_at at time zone 'UTC')::date between p_from and p_until group by 1,2
  ) v;
  select coalesce(jsonb_agg(jsonb_build_object('companyId',organization_id,'currency',currency,'balanceMinor',balance::text) order by organization_id,currency),'[]') into balances from (
   select w.organization_id,w.currency,coalesce(sum(e.amount_minor),0) balance from public.client_wallets w left join public.wallet_entries e on e.wallet_id=w.id where scope_id is null or w.organization_id=scope_id group by w.organization_id,w.currency
  ) v;
 end if;
 if a.role in ('investor','sales') then
  select coalesce(jsonb_agg(jsonb_build_object('stage',stage,'count',n) order by stage),'[]') into pipeline from (
   select o.stage,count(*) n from public.crm_opportunities o join public.crm_contacts c on c.id=o.contact_id where (scope_id is null or c.organization_id=scope_id) and (o.created_at at time zone 'UTC')::date between p_from and p_until group by o.stage
  ) v;
  select coalesce(jsonb_agg(jsonb_build_object('stage',status,'count',n) order by status),'[]') into projects from (
   select status,count(*) n from public.projects where (scope_id is null or organization_id=scope_id) and (created_at at time zone 'UTC')::date between p_from and p_until group by status
  ) v;
  select coalesce(jsonb_agg(jsonb_build_object('stage',status,'count',n) order by status),'[]') into service from (
   select status,count(*) n from public.service_requests where (scope_id is null or organization_id=scope_id) and (a.role='investor' or category<>'billing') and (created_at at time zone 'UTC')::date between p_from and p_until group by status
  ) v;
  select coalesce(jsonb_agg(jsonb_build_object('date',day_key,'count',n) order by day_key),'[]') into followups from (
   select (created_at at time zone 'UTC')::date day_key,count(*) n from public.live_sales_updates where (scope_id is null or organization_id=scope_id) and (created_at at time zone 'UTC')::date between p_from and p_until group by 1
  ) v;
 end if;
 result:=jsonb_build_object('version','business-analytics-v1','role',a.role,'userId',a.user_id,'scopeId',scope_id,'from',p_from,'until',p_until,'asOf',clock_timestamp(),'companies',companies,'daily',coalesce(daily,'[]'),'statements',coalesce(statements,'[]'),'cash',coalesce(cash,'[]'),'balances',coalesce(balances,'[]'),'pipeline',coalesce(pipeline,'[]'),'projects',coalesce(projects,'[]'),'service',coalesce(service,'[]'),'followups',coalesce(followups,'[]'));
 if jsonb_array_length(result->'daily')>20000 or octet_length(result::text)>8388608 then raise exception 'Analytics range too large' using errcode='54000';end if;
 return result;
end $$;
revoke all on function public.get_business_analytics(date,date,uuid) from public,anon;
grant execute on function public.get_business_analytics(date,date,uuid) to authenticated;
notify pgrst,'reload schema';
-- END 040_business_analytics.sql

-- START 041_agents_refunds.sql
-- External referral agents and customer balance refunds. No accounts, fees or money seeded.

do $$begin if not exists(select 1 from pg_proc where pronamespace='public'::regnamespace and proname='get_business_analytics') then raise exception 'Apply existing migrations through 040 before 041';end if;end $$;
create table public.partner_agents (
 id uuid primary key default gen_random_uuid(),user_id uuid not null unique references auth.users(id),
 label text not null check(char_length(label) between 3 and 80),expected_email text not null,
 active boolean not null default false,revision integer not null default 1,session_after timestamptz not null default clock_timestamp(),
 agreement text not null check(char_length(btrim(agreement)) between 3 and 1000),created_by uuid not null references auth.users(id),created_at timestamptz not null default now()
);
create table public.partner_assignments (
 id uuid primary key default gen_random_uuid(),agent_id uuid not null references public.partner_agents(id),organization_id uuid not null references public.organizations(id),
 valid_from date not null,valid_until date,rate_bps integer not null check(rate_bps between 0 and 10000),basis text not null check(basis in ('service','total')),
 wait_days integer not null default 30 check(wait_days between 0 and 365),evidence text not null check(char_length(btrim(evidence)) between 3 and 1000),
 created_by uuid not null references auth.users(id),created_at timestamptz not null default now(),check(extract(day from valid_from)=1 and (valid_until is null or (valid_until>valid_from and extract(day from valid_until)=1)))
);
create index partner_assignment_org on public.partner_assignments(organization_id,valid_from);
create table public.partner_leads (
 id uuid primary key default gen_random_uuid(),agent_id uuid not null references public.partner_agents(id),company text not null check(char_length(company) between 2 and 180),
 note text not null check(char_length(note) between 3 and 1000),status text not null default 'pending' check(status in ('pending','confirmed','rejected')),organization_id uuid references public.organizations(id),review_note text,created_at timestamptz not null default now()
);
create table public.refund_policies (
 id uuid primary key default gen_random_uuid(),wallet_id uuid not null references public.client_wallets(id),mode text not null check(mode in ('fixed','percent')),
 value integer not null check(value>0 and value<=99999999),agreement text not null check(char_length(btrim(agreement)) between 3 and 1000),
 active boolean not null default true,created_by uuid not null references auth.users(id),created_at timestamptz not null default now(),check(mode<>'percent' or value<=10000)
);
create unique index one_active_refund_policy on public.refund_policies(wallet_id) where active;
create table public.balance_refunds (
 id uuid primary key default gen_random_uuid(),wallet_id uuid not null,organization_id uuid not null,currency text not null default 'CNY' check(currency='CNY'),
 policy_id uuid not null references public.refund_policies(id),gross_minor bigint not null check(gross_minor>0 and gross_minor<=9999999999),
 fee_minor bigint not null check(fee_minor>=0),net_minor bigint not null check(net_minor>0),policy_snapshot jsonb not null,reason text not null check(char_length(reason) between 3 and 1000),
 status text not null default 'requested' check(status in ('requested','prepared','reviewed','approved','payment_pending','paid','rejected','cancelled')),
 requested_by uuid not null references auth.users(id),prepared_by uuid references auth.users(id),reviewed_by uuid references auth.users(id),approved_by uuid references auth.users(id),
 assessment text,review_note text,created_at timestamptz not null default now(),paid_at timestamptz,
 foreign key(wallet_id,organization_id,currency) references public.client_wallets(id,organization_id,currency),check(gross_minor=fee_minor+net_minor)
);
create index refund_wallet_holds on public.balance_refunds(wallet_id,status);
create table public.partner_commissions (
 id uuid primary key default gen_random_uuid(),agent_id uuid not null references public.partner_agents(id),assignment_id uuid not null references public.partner_assignments(id),
 organization_id uuid not null references public.organizations(id),statement_id uuid not null references public.monthly_client_statements(id),
 parent_id uuid references public.partner_commissions(id),period date not null,kind text not null check(kind in ('earned','adjustment')),
 base_minor bigint not null check(base_minor>=0),rate_bps integer not null check(rate_bps between 0 and 10000),amount_minor bigint not null check(amount_minor<>0 and abs(amount_minor)<=9999999999),
 basis text not null,available_on date not null,evidence text not null check(char_length(evidence) between 3 and 1000),
 status text not null default 'pending' check(status in ('pending','approved','rejected')),prepared_by uuid not null references auth.users(id),reviewed_by uuid references auth.users(id),review_note text,
 settlement_id uuid,created_at timestamptz not null default now()
);
create unique index one_earned_commission_per_statement on public.partner_commissions(statement_id) where kind='earned' and status<>'rejected';
create table public.partner_settlements (
 id uuid primary key default gen_random_uuid(),agent_id uuid not null references public.partner_agents(id),period date not null,total_minor bigint not null check(total_minor>0),
 status text not null default 'prepared' check(status in ('prepared','reviewed','approved','payment_pending','paid','rejected')),prepared_by uuid not null references auth.users(id),reviewed_by uuid references auth.users(id),approved_by uuid references auth.users(id),
 review_note text,created_at timestamptz not null default now(),paid_at timestamptz
);
alter table public.partner_commissions add foreign key(settlement_id) references public.partner_settlements(id);
create table public.partner_settlement_items (
 settlement_id uuid not null references public.partner_settlements(id),commission_id uuid not null references public.partner_commissions(id),amount_minor bigint not null,
 primary key(settlement_id,commission_id)
);
create table public.partner_payments (
 id uuid primary key default gen_random_uuid(),kind text not null check(kind in ('refund','commission')),target_id uuid not null,
 bank_reference text not null check(char_length(btrim(bank_reference)) between 3 and 160),payee_reference text not null check(char_length(btrim(payee_reference)) between 3 and 300),
 evidence text not null check(char_length(btrim(evidence)) between 3 and 1000),amount_minor bigint not null check(amount_minor>0),paid_on date not null,
 status text not null default 'pending' check(status in ('pending','verified','rejected')),prepared_by uuid not null references auth.users(id),verified_by uuid references auth.users(id),review_note text,created_at timestamptz not null default now()
);
create unique index partner_payment_bank_reference on public.partner_payments(upper(regexp_replace(bank_reference,'[[:space:]]','','g'))) where status<>'rejected';
create unique index partner_payment_target on public.partner_payments(kind,target_id) where status<>'rejected';
create table public.partner_files (
 id uuid primary key,agent_id uuid not null references public.partner_agents(id),lead_id uuid references public.partner_leads(id),assignment_id uuid references public.partner_assignments(id),
 kind text not null check(kind in ('agreement','referral')),name text not null check(char_length(name) between 1 and 180),object_path text not null unique,
 mime text not null check(mime in ('application/pdf','image/png','image/jpeg')),size_bytes integer not null check(size_bytes between 1 and 4194304),sha256 text not null check(sha256 ~ '^[a-f0-9]{64}$'),
 uploaded_by uuid not null references auth.users(id),created_at timestamptz not null default now()
);
create table public.partner_actions (
 actor_id uuid not null references auth.users(id),request_id uuid not null,input jsonb not null,result jsonb not null,created_at timestamptz not null default now(),primary key(actor_id,request_id)
);
do $$declare t text;begin foreach t in array array['partner_agents','partner_assignments','partner_leads','refund_policies','balance_refunds','partner_commissions','partner_settlements','partner_settlement_items','partner_payments','partner_files','partner_actions'] loop
 execute format('alter table public.%I enable row level security',t);execute format('revoke all on public.%I from public,anon,authenticated',t);
end loop;end $$;
create function public.guard_partner_record_history() returns trigger language plpgsql security definer set search_path='' as $$
begin
 if TG_OP='DELETE' then raise exception 'Financial history is immutable' using errcode='42501';end if;
 if TG_TABLE_NAME='balance_refunds' and (to_jsonb(NEW)-array['status','prepared_by','reviewed_by','approved_by','assessment','review_note','paid_at']) is distinct from (to_jsonb(OLD)-array['status','prepared_by','reviewed_by','approved_by','assessment','review_note','paid_at']) then raise exception 'Refund snapshot is immutable' using errcode='42501';end if;
 if TG_TABLE_NAME='partner_commissions' and (to_jsonb(NEW)-array['status','reviewed_by','review_note','settlement_id']) is distinct from (to_jsonb(OLD)-array['status','reviewed_by','review_note','settlement_id']) then raise exception 'Commission snapshot is immutable' using errcode='42501';end if;
 if TG_TABLE_NAME='partner_settlements' and (to_jsonb(NEW)-array['status','reviewed_by','approved_by','review_note','paid_at']) is distinct from (to_jsonb(OLD)-array['status','reviewed_by','approved_by','review_note','paid_at']) then raise exception 'Settlement snapshot is immutable' using errcode='42501';end if;
 if TG_TABLE_NAME='partner_assignments' and ((to_jsonb(NEW)-'valid_until') is distinct from (to_jsonb(OLD)-'valid_until') or (to_jsonb(OLD)->>'valid_until') is not null) then raise exception 'Assignment history is immutable' using errcode='42501';end if;
 if TG_TABLE_NAME='refund_policies' and (to_jsonb(NEW)-'active') is distinct from (to_jsonb(OLD)-'active') then raise exception 'Fee agreement is immutable' using errcode='42501';end if;
 return NEW;
end $$;
create trigger refund_snapshot_history before update or delete on public.balance_refunds for each row execute function public.guard_partner_record_history();
create trigger commission_snapshot_history before update or delete on public.partner_commissions for each row execute function public.guard_partner_record_history();
create trigger settlement_snapshot_history before update or delete on public.partner_settlements for each row execute function public.guard_partner_record_history();
create trigger assignment_snapshot_history before update or delete on public.partner_assignments for each row execute function public.guard_partner_record_history();
create trigger refund_policy_history before update or delete on public.refund_policies for each row execute function public.guard_partner_record_history();
create trigger immutable_partner_file before update or delete on public.partner_files for each row execute function public.lock_posted_money();
create trigger immutable_settlement_items before update or delete on public.partner_settlement_items for each row execute function public.lock_posted_money();
create function public.require_partner_agent(p_mfa boolean default true) returns public.partner_agents language plpgsql security definer set search_path='' as $$
declare a public.partner_agents%rowtype;u jsonb;started timestamptz;begin
 select * into a from public.partner_agents where user_id=auth.uid();
 if not found or not a.active or (p_mfa and coalesce(auth.jwt()->>'aal','')<>'aal2') then raise exception 'Agent unavailable or verification required' using errcode='42501';end if;
 select to_jsonb(x) into u from auth.users x where x.id=a.user_id;
 if lower(u->>'email') is distinct from a.expected_email or nullif(u->>'email_confirmed_at','') is null or nullif(u->>'deleted_at','') is not null or coalesce(nullif(u->>'banned_until','')::timestamptz,'-infinity')>now() then raise exception 'Agent unavailable' using errcode='42501';end if;
 if exists(select 1 from public.live_access_accounts where user_id=a.user_id) or exists(select 1 from public.staff_members where user_id=a.user_id) or exists(select 1 from public.memberships where user_id=a.user_id) then raise exception 'Conflicting agent identity' using errcode='42501';end if;
 select created_at into started from auth.sessions where id=(auth.jwt()->>'session_id')::uuid and user_id=a.user_id;
 if started is null or started<a.session_after then raise exception 'Fresh sign-in required' using errcode='42501';end if;return a;
end $$;
create or replace function public.guard_live_account_grants() returns trigger language plpgsql security definer set search_path='' as $$
begin if exists(select 1 from public.live_access_accounts where user_id=NEW.user_id) or exists(select 1 from public.partner_agents where user_id=NEW.user_id) then raise exception 'Scoped account cannot receive legacy grants' using errcode='42501';end if;return NEW;end $$;
-- Keep dedicated agent identities out of the existing single-company roles.
create function public.guard_agent_live() returns trigger language plpgsql security definer set search_path='' as $$begin if exists(select 1 from public.partner_agents where user_id=NEW.user_id) then raise exception 'Agent cannot receive client or sales access' using errcode='42501';end if;return NEW;end $$;
create trigger no_agent_live before insert or update on public.live_access_accounts for each row execute function public.guard_agent_live();
create or replace function public.get_live_account_context(p_mfa boolean default true) returns jsonb language plpgsql security definer set search_path='' as $$
declare a public.live_access_accounts%rowtype;g public.partner_agents%rowtype;begin
 if exists(select 1 from public.partner_agents where user_id=auth.uid()) then g:=public.require_partner_agent(p_mfa);return jsonb_build_object('user_id',g.user_id,'organization_id',g.id,'organization_name','代理门户','role','agent','label',g.label,'revision',g.revision);end if;
 a:=public.require_live_account(p_mfa);return jsonb_build_object('user_id',a.user_id,'organization_id',a.organization_id,'organization_name',(select name from public.organizations where id=a.organization_id),'role',a.role,'label',a.label,'revision',a.revision);
end $$;
create function public.refund_holds(p_wallet uuid) returns bigint language sql stable security definer set search_path='' as $$select coalesce(sum(gross_minor),0)::bigint from public.balance_refunds where wallet_id=p_wallet and status not in ('paid','rejected','cancelled')$$;
create function public.refund_committed(p_wallet uuid) returns bigint language sql stable security definer set search_path='' as $$
 select coalesce(sum(d.total_cny_minor),0)::bigint from public.monthly_settlement_drafts d join public.client_wallets w on w.organization_id=d.organization_id and w.id=p_wallet
 where exists(select 1 from public.monthly_settlement_reviews mr where mr.draft_id=d.id and mr.decision='approved')
 and not exists(select 1 from public.agency_quote_lifecycle q where q.quote_id=d.quote_id and q.archived)
 and not exists(select 1 from public.monthly_client_statements s where s.binding_id=d.binding_id and s.month=d.month)
$$;
create function public.refund_available(p_wallet uuid) returns bigint language sql stable security definer set search_path='' as $$
 select greatest(0,coalesce((select sum(amount_minor) from public.wallet_entries where wallet_id=p_wallet),0)-public.refund_holds(p_wallet)-public.refund_committed(p_wallet))::bigint
$$;
-- Lock the same wallet as publication/receipt posting. No debit can spend funds reserved for a refund.
create function public.guard_refund_reserved_balance() returns trigger language plpgsql security definer set search_path='' as $$declare balance bigint;begin
 perform 1 from public.client_wallets where id=NEW.wallet_id for update;
 if NEW.amount_minor<0 then select coalesce(sum(amount_minor),0) into balance from public.wallet_entries where wallet_id=NEW.wallet_id;
 if public.refund_holds(NEW.wallet_id)>0 and balance+NEW.amount_minor<public.refund_holds(NEW.wallet_id) then raise exception 'Funds reserved for refund; available balance insufficient' using errcode='22023';end if;end if;return NEW;
end $$;
create trigger protect_refund_reserve before insert on public.wallet_entries for each row execute function public.guard_refund_reserved_balance();
create function public.partner_org_refund_hold(p_org uuid) returns boolean language sql stable security definer set search_path='' as $$select exists(select 1 from public.balance_refunds where organization_id=p_org and status not in ('paid','rejected','cancelled'))$$;
-- A single audited command boundary: all permission, amount, state, replay and independent-review checks live in the database.
create function public.partner_finance_action(p_action text,p_request uuid,p_data jsonb) returns jsonb language plpgsql security definer set search_path='' as $$
declare actor uuid:=auth.uid();owner boolean:=public.has_staff_access(array['admin']::text[]);aid uuid;org uuid;target uuid;result_id uuid;prior public.partner_actions%rowtype;
 a public.partner_agents%rowtype;r public.balance_refunds%rowtype;pol public.refund_policies%rowtype;w public.client_wallets%rowtype;c public.partner_commissions%rowtype;b public.partner_settlements%rowtype;pay public.partner_payments%rowtype;
 st public.monthly_client_statements%rowtype;assignment public.partner_assignments%rowtype;u jsonb;amount bigint;fee bigint;base bigint;total bigint;v_period date;note text:=btrim(p_data->>'note');decision text:=p_data->>'decision';canprepare boolean;canreview boolean;output jsonb;
begin
 if actor is null or coalesce(auth.jwt()->>'aal','')<>'aal2' then raise exception 'Verification required' using errcode='42501';end if;
 if p_request is null or jsonb_typeof(p_data)<>'object' then raise exception 'Invalid command' using errcode='22023';end if;
 -- Refresh authorization even on an idempotent retry.
 if exists(select 1 from public.partner_agents where user_id=actor) then a:=public.require_partner_agent(true);
 elsif exists(select 1 from public.live_access_accounts where user_id=actor) then perform public.require_live_account(true);
 elsif not public.has_ops_capability('finance.read') and not exists(select 1 from public.finance_access f join public.memberships m using(organization_id,user_id) where f.user_id=actor and f.role='manager') then raise exception 'Forbidden' using errcode='42501';end if;
 perform pg_advisory_xact_lock(hashtextextended('partner-action:'||actor::text||p_request::text,0));
 select * into prior from public.partner_actions where actor_id=actor and request_id=p_request;
 if found then if prior.input<>jsonb_build_object('action',p_action,'data',p_data) then raise exception 'Request conflict' using errcode='40001';end if;return prior.result;end if;
 if note is null or char_length(note) not between 3 and 1000 then raise exception 'Explanation required' using errcode='22023';end if;
 target:=nullif(p_data->>'id','')::uuid;
 if p_action='agent_save' then
  if not owner then raise exception 'Forbidden' using errcode='42501';end if;
  aid:=(p_data->>'userId')::uuid;perform pg_advisory_xact_lock(hashtextextended('live-access:'||aid::text,0));
  select to_jsonb(x) into u from auth.users x where x.id=aid;
  if aid=actor or lower(u->>'email') is distinct from lower(btrim(p_data->>'email')) or nullif(u->>'email_confirmed_at','') is null or nullif(u->>'deleted_at','') is not null or exists(select 1 from public.staff_members where user_id=aid) or exists(select 1 from public.memberships where user_id=aid) or exists(select 1 from public.live_access_accounts where user_id=aid) then raise exception 'Verified dedicated agent identity required' using errcode='22023';end if;
  if char_length(btrim(p_data->>'label')) not between 3 and 80 then raise exception 'Agent name required' using errcode='22023';end if;
  select * into a from public.partner_agents where user_id=aid for update;
  if found then
   if a.revision is distinct from (p_data->>'revision')::int or a.expected_email<>lower(btrim(p_data->>'email')) then raise exception 'Stale agent revision' using errcode='40001';end if;
   update public.partner_agents set label=btrim(p_data->>'label'),active=(p_data->>'active')::boolean,agreement=note,revision=revision+1,session_after=clock_timestamp() where id=a.id returning id into result_id;
  else
   if (p_data->>'revision')::int is distinct from 0 then raise exception 'Stale agent revision' using errcode='40001';end if;
   insert into public.partner_agents(user_id,label,expected_email,agreement,created_by) values(aid,btrim(p_data->>'label'),lower(btrim(p_data->>'email')),note,actor) returning id into result_id;
  end if;
 elsif p_action='lead_submit' then
  a:=public.require_partner_agent(true);perform 1 from public.partner_agents where id=a.id for update;if (select count(*) from public.partner_leads where agent_id=a.id and status='pending')>=50 then raise exception 'Pending lead limit reached' using errcode='54000';end if;insert into public.partner_leads(agent_id,company,note) values(a.id,btrim(p_data->>'company'),note) returning id into result_id;
 elsif p_action='lead_review' then
  if not owner or decision not in ('confirmed','rejected') then raise exception 'Forbidden' using errcode='42501';end if;
  update public.partner_leads set status=decision,review_note=note,organization_id=case when decision='confirmed' then (p_data->>'organizationId')::uuid else null end where id=target and status='pending' returning id into result_id;
  if result_id is null then raise exception 'Lead state changed' using errcode='40001';end if;
 elsif p_action='assignment_save' then
  if not owner then raise exception 'Forbidden' using errcode='42501';end if;
  org:=(p_data->>'organizationId')::uuid;aid:=(p_data->>'agentId')::uuid;v_period:=(p_data->>'from')::date;
  perform pg_advisory_xact_lock(hashtextextended('agent-assignment:'||org::text,0));
  if exists(select 1 from public.partner_assignments where organization_id=org and daterange(valid_from,valid_until,'[)') && daterange(v_period,nullif(p_data->>'until','')::date,'[)')) then raise exception 'Customer already assigned for this period' using errcode='23505';end if;
  insert into public.partner_assignments(agent_id,organization_id,valid_from,valid_until,rate_bps,basis,wait_days,evidence,created_by) values(aid,org,v_period,nullif(p_data->>'until','')::date,(p_data->>'rateBps')::int,p_data->>'basis',(p_data->>'waitDays')::int,note,actor) returning id into result_id;
 elsif p_action='assignment_end' then
  if not owner then raise exception 'Forbidden' using errcode='42501';end if;
  select * into assignment from public.partner_assignments where id=target for update;
  if not found or assignment.valid_until is not null or (p_data->>'until')::date<=greatest(assignment.valid_from,(now() at time zone 'Asia/Shanghai')::date) then raise exception 'Assignment closure must be a future date' using errcode='22023';end if;
  perform pg_advisory_xact_lock(hashtextextended('agent-assignment:'||assignment.organization_id::text,0));
  update public.partner_assignments set valid_until=(p_data->>'until')::date where id=target;result_id:=target;
 elsif p_action='refund_policy' then
  if not owner then raise exception 'Forbidden' using errcode='42501';end if;
  perform 1 from public.client_wallets where id=(p_data->>'walletId')::uuid and currency='CNY' for update;if not found then raise exception 'CNY wallet required' using errcode='22023';end if;
  update public.refund_policies set active=false where wallet_id=(p_data->>'walletId')::uuid and active;
  insert into public.refund_policies(wallet_id,mode,value,agreement,created_by) values((p_data->>'walletId')::uuid,p_data->>'mode',(p_data->>'value')::int,note,actor) returning id into result_id;
 elsif p_action='refund_request' then
  select * into w from public.client_wallets where id=(p_data->>'walletId')::uuid and currency='CNY' for update;
  if not found or not public.has_finance_access(w.organization_id,true) or exists(select 1 from public.staff_members where user_id=actor) then raise exception 'Client refund access required' using errcode='42501';end if;
  select * into pol from public.refund_policies where id=(p_data->>'policyId')::uuid and wallet_id=w.id and active;
  if not found then raise exception 'Refund agreement changed' using errcode='40001';end if;
  if (select count(*) from public.balance_refunds where wallet_id=w.id and status not in ('paid','rejected','cancelled'))>=10 then raise exception 'Too many pending refunds' using errcode='54000';end if;
  amount:=(p_data->>'amountMinor')::bigint;
  if amount is null or amount<=0 or amount>public.refund_available(w.id) or p_data->>'accepted' is distinct from 'true' then raise exception 'Insufficient refundable balance or consent missing' using errcode='22023';end if;
  fee:=case when pol.mode='fixed' then pol.value else floor((amount::numeric*pol.value+5000)/10000)::bigint end;
  if fee>=amount then raise exception 'Refund net amount must be positive' using errcode='22023';end if;
  insert into public.balance_refunds(wallet_id,organization_id,policy_id,gross_minor,fee_minor,net_minor,policy_snapshot,reason,requested_by) values(w.id,w.organization_id,pol.id,amount,fee,amount-fee,jsonb_build_object('mode',pol.mode,'value',pol.value,'agreement',pol.agreement),note,actor) returning id into result_id;
 elsif p_action like 'refund_%' then
  select * into r from public.balance_refunds where id=target;
  if not found then raise exception 'Refund unavailable' using errcode='42501';end if;
  perform 1 from public.client_wallets where id=r.wallet_id for update;
  select * into r from public.balance_refunds where id=target for update;
  canprepare:=public.has_ops_capability('finance.prepare',r.organization_id);canreview:=public.has_ops_capability('finance.review',r.organization_id);
  if p_action='refund_cancel' then
   if r.requested_by<>actor or not public.has_finance_access(r.organization_id,true) or r.status<>'requested' then raise exception 'Cannot cancel refund' using errcode='42501';end if;
   update public.balance_refunds set status='cancelled',review_note=note where id=target;
  elsif p_action='refund_prepare' then
   if not canprepare or r.status<>'requested' then raise exception 'Preparation unavailable' using errcode='42501';end if;
   if (select coalesce(sum(amount_minor),0) from public.wallet_entries where wallet_id=r.wallet_id)<public.refund_holds(r.wallet_id)+public.refund_committed(r.wallet_id) then raise exception 'Unsettled costs or funds unavailable' using errcode='22023';end if;
   update public.balance_refunds set status='prepared',prepared_by=actor,assessment=note where id=target;
  elsif p_action='refund_review' then
   if not canreview or r.prepared_by=actor or r.status<>'prepared' or decision is null or decision not in ('approve','reject') then raise exception 'Independent review required' using errcode='42501';end if;
   update public.balance_refunds set status=case when decision='approve' then 'reviewed' else 'rejected' end,reviewed_by=actor,review_note=note where id=target;
  elsif p_action='refund_approve' then
   if not owner or r.status<>'reviewed' then raise exception 'Administrator approval required' using errcode='42501';end if;
   update public.balance_refunds set status='approved',approved_by=actor where id=target;
  elsif p_action='refund_withdraw' then
   if not owner or r.status not in ('prepared','reviewed','approved') or exists(select 1 from public.partner_payments where kind='refund' and target_id=target and status<>'rejected') then raise exception 'Only unpaid refund can be withdrawn by administrator' using errcode='42501';end if;
   update public.balance_refunds set status='cancelled',review_note=note where id=target;
  elsif p_action='refund_reject' then
   if not canprepare or r.status<>'requested' then raise exception 'Rejection unavailable' using errcode='42501';end if;
   update public.balance_refunds set status='rejected',review_note=note where id=target;
  else raise exception 'Unknown refund action' using errcode='22023';end if;result_id:=target;
 elsif p_action='commission_prepare' then
  select * into st from public.monthly_client_statements where id=(p_data->>'statementId')::uuid;
  if not found or not public.has_ops_capability('finance.prepare',st.organization_id) then raise exception 'Forbidden' using errcode='42501';end if;
  perform 1 from public.client_wallets where id=st.wallet_id for update;
  select * into assignment from public.partner_assignments where organization_id=st.organization_id and st.month>=valid_from and (valid_until is null or st.month<valid_until);
  if not found or not exists(select 1 from public.bank_receipts where wallet_id=st.wallet_id and status='credited') then raise exception 'Confirmed assignment and actual receipt required' using errcode='22023';end if;
  if coalesce((select sum(amount_minor) from public.bank_receipts where wallet_id=st.wallet_id and status='credited'),0)-coalesce((select sum(gross_minor) from public.balance_refunds where wallet_id=st.wallet_id and status='paid'),0)<(select coalesce(sum(total_cny_minor),0) from public.monthly_client_statements where wallet_id=st.wallet_id and published_at<=st.published_at) then raise exception 'Published business is not backed by confirmed actual receipts' using errcode='22023';end if;
  if public.partner_org_refund_hold(st.organization_id) then raise exception 'Refund under review; commission paused' using errcode='22023';end if;
  base:=case when assignment.basis='service' then st.service_cny_minor else st.total_cny_minor end;
  amount:=floor((base::numeric*assignment.rate_bps+5000)/10000)::bigint;
  if amount<=0 then raise exception 'No earned commission' using errcode='22023';end if;
  insert into public.partner_commissions(agent_id,assignment_id,organization_id,statement_id,period,kind,base_minor,rate_bps,amount_minor,basis,available_on,evidence,prepared_by) values(assignment.agent_id,assignment.id,st.organization_id,st.id,st.month,'earned',base,assignment.rate_bps,amount,assignment.basis,greatest((st.published_at at time zone 'Asia/Shanghai')::date,st.month)+assignment.wait_days,note,actor) returning id into result_id;
 elsif p_action='commission_adjust' then
  select * into c from public.partner_commissions where id=target;
  if not found or c.kind<>'earned' or c.status<>'approved' or not public.has_ops_capability('finance.prepare',c.organization_id) then raise exception 'Approved commission and preparation access required' using errcode='42501';end if;
  perform pg_advisory_xact_lock(hashtextextended('commission-adjust:'||target::text,0));amount:=(p_data->>'amountMinor')::bigint;
  if amount is null or amount>=0 or -amount>c.amount_minor+coalesce((select sum(amount_minor) from public.partner_commissions where parent_id=c.id and status<>'rejected'),0) then raise exception 'Adjustment exceeds original commission' using errcode='22023';end if;
  insert into public.partner_commissions(agent_id,assignment_id,organization_id,statement_id,parent_id,period,kind,base_minor,rate_bps,amount_minor,basis,available_on,evidence,prepared_by) values(c.agent_id,c.assignment_id,c.organization_id,c.statement_id,c.id,date_trunc('month',now() at time zone 'Asia/Shanghai')::date,'adjustment',0,c.rate_bps,amount,c.basis,(now() at time zone 'Asia/Shanghai')::date,note,actor) returning id into result_id;
 elsif p_action='commission_review' then
  select * into c from public.partner_commissions where id=target for update;
  if not found or not public.has_ops_capability('finance.review',c.organization_id) or c.prepared_by=actor or c.status<>'pending' or decision is null or decision not in ('approve','reject') then raise exception 'Independent review required' using errcode='42501';end if;
  update public.partner_commissions set status=case when decision='approve' then 'approved' else 'rejected' end,reviewed_by=actor,review_note=note where id=target;result_id:=target;
 elsif p_action='settlement_prepare' then
  aid:=(p_data->>'agentId')::uuid;v_period:=(p_data->>'period')::date;
  if not public.has_ops_capability('finance.prepare') or v_period is null or v_period<>date_trunc('month',v_period)::date or v_period>=date_trunc('month',now() at time zone 'Asia/Shanghai')::date then raise exception 'Closed Beijing calendar month required' using errcode='22023';end if;
  perform pg_advisory_xact_lock(hashtextextended('agent-settlement:'||aid::text,0));
  perform 1 from public.partner_commissions where agent_id=aid and status='approved' and settlement_id is null for update;
  if exists(select 1 from public.partner_commissions where agent_id=aid and kind='adjustment' and status='pending') then raise exception 'Pending adjustment must be reviewed first' using errcode='22023';end if;
  select coalesce(sum(x.amount_minor),0) into total from public.partner_commissions x where x.agent_id=aid and x.status='approved' and x.settlement_id is null and x.available_on<=(now() at time zone 'Asia/Shanghai')::date and (x.kind='adjustment' or (x.period<=(p_data->>'period')::date and not public.partner_org_refund_hold(x.organization_id)));
  if total<=0 then raise exception 'No positive eligible settlement; deductions carry forward' using errcode='22023';end if;
  insert into public.partner_settlements(agent_id,period,total_minor,prepared_by) values(aid,v_period,total,actor) returning id into result_id;
  insert into public.partner_settlement_items select result_id,x.id,x.amount_minor from public.partner_commissions x where x.agent_id=aid and x.status='approved' and x.settlement_id is null and x.available_on<=(now() at time zone 'Asia/Shanghai')::date and (x.kind='adjustment' or (x.period<=(p_data->>'period')::date and not public.partner_org_refund_hold(x.organization_id)));
  update public.partner_commissions set settlement_id=result_id where id in(select commission_id from public.partner_settlement_items where settlement_id=result_id);
 elsif p_action='settlement_cancel' then
  select * into b from public.partner_settlements where id=target for update;
  if not found or not owner or b.status not in ('prepared','reviewed','approved') or exists(select 1 from public.partner_payments where kind='commission' and target_id=target and status<>'rejected') then raise exception 'Only unpaid settlement can be withdrawn by administrator' using errcode='42501';end if;
  update public.partner_settlements set status='rejected',review_note=note where id=target;update public.partner_commissions set settlement_id=null where settlement_id=target;result_id:=target;
 elsif p_action in ('settlement_review','settlement_approve') then
  select * into b from public.partner_settlements where id=target for update;
  if not found then raise exception 'Settlement unavailable' using errcode='42501';end if;
  if exists(select 1 from public.partner_settlement_items i join public.partner_commissions x on x.id=i.commission_id where i.settlement_id=b.id and x.kind='earned' and public.partner_org_refund_hold(x.organization_id)) or exists(select 1 from public.partner_commissions x where x.agent_id=b.agent_id and x.kind='adjustment' and x.status<>'rejected' and x.settlement_id is null) then raise exception 'Refund or deduction under review; settlement paused' using errcode='22023';end if;
  if p_action='settlement_review' then
   if not public.has_ops_capability('finance.review') or b.prepared_by=actor or b.status<>'prepared' or decision is null or decision not in ('approve','reject') then raise exception 'Independent review required' using errcode='42501';end if;
   update public.partner_settlements set status=case when decision='approve' then 'reviewed' else 'rejected' end,reviewed_by=actor,review_note=note where id=target;
   if decision='reject' then update public.partner_commissions set settlement_id=null where settlement_id=target;end if;
  else
   if not owner or b.status<>'reviewed' then raise exception 'Administrator approval required' using errcode='42501';end if;
   update public.partner_settlements set status='approved',approved_by=actor where id=target;
  end if;result_id:=target;
 elsif p_action='payment_record' then
  if not public.has_ops_capability('finance.prepare') then raise exception 'Forbidden' using errcode='42501';end if;
  if p_data->>'kind'='refund' then
   select * into r from public.balance_refunds where id=target;perform 1 from public.client_wallets where id=r.wallet_id for update;select * into r from public.balance_refunds where id=target for update;
   if r.id is null or r.status<>'approved' then raise exception 'Approved refund required' using errcode='22023';end if;amount:=r.net_minor;
   update public.balance_refunds set status='payment_pending' where id=target;
  elsif p_data->>'kind'='commission' then
   select * into b from public.partner_settlements where id=target for update;
   if not found or b.status<>'approved' or exists(select 1 from public.partner_settlement_items i join public.partner_commissions x on x.id=i.commission_id where i.settlement_id=b.id and ((x.kind='earned' and public.partner_org_refund_hold(x.organization_id)) or exists(select 1 from public.partner_commissions adj where adj.agent_id=b.agent_id and adj.kind='adjustment' and adj.settlement_id is null and adj.status<>'rejected'))) then raise exception 'Approved unobstructed settlement required' using errcode='22023';end if;
   amount:=b.total_minor;update public.partner_settlements set status='payment_pending' where id=target;
  else raise exception 'Invalid payment kind' using errcode='22023';end if;
  if (p_data->>'amountMinor')::bigint is distinct from amount or (p_data->>'paidOn')::date>(now() at time zone 'Asia/Shanghai')::date then raise exception 'Payment amount/date mismatch' using errcode='22023';end if;
  insert into public.partner_payments(kind,target_id,bank_reference,payee_reference,evidence,amount_minor,paid_on,prepared_by) values(p_data->>'kind',target,btrim(p_data->>'bankReference'),btrim(p_data->>'payeeReference'),note,amount,(p_data->>'paidOn')::date,actor) returning id into result_id;
 elsif p_action='payment_verify' then
  select * into pay from public.partner_payments where id=target;
  if pay.kind='refund' then select * into r from public.balance_refunds where id=pay.target_id;perform 1 from public.client_wallets where id=r.wallet_id for update;end if;
  select * into pay from public.partner_payments where id=target for update;
  if not found or not public.has_ops_capability('finance.review') or pay.prepared_by=actor or pay.status<>'pending' or decision is null or decision not in ('approve','reject') then raise exception 'Independent payment verification required' using errcode='42501';end if;
  if pay.kind='commission' then
   perform 1 from public.partner_settlements where id=pay.target_id for update;
   update public.partner_settlements set status=case when decision='approve' then 'paid' else 'approved' end,paid_at=case when decision='approve' then now() end where id=pay.target_id and status='payment_pending';
  else
   select * into r from public.balance_refunds where id=pay.target_id for update;
   if r.status<>'payment_pending' then raise exception 'Refund state changed' using errcode='40001';end if;
   update public.balance_refunds set status=case when decision='approve' then 'paid' else 'approved' end,paid_at=case when decision='approve' then now() end where id=r.id;
   if decision='approve' then
    insert into public.wallet_entries(wallet_id,organization_id,currency,kind,amount_minor,description,source_reference) values(r.wallet_id,r.organization_id,'CNY','refund',-r.net_minor,'客户余额退款','balance-refund:'||r.id::text);
    if r.fee_minor>0 then insert into public.wallet_entries(wallet_id,organization_id,currency,kind,amount_minor,description,source_reference) values(r.wallet_id,r.organization_id,'CNY','service_fee',-r.fee_minor,'约定退款手续费','balance-refund:'||r.id::text);end if;
   end if;
  end if;
  update public.partner_payments set status=case when decision='approve' then 'verified' else 'rejected' end,verified_by=actor,review_note=note where id=target;result_id:=target;
 else raise exception 'Unknown action' using errcode='22023';end if;
 output:=jsonb_build_object('id',result_id,'action',p_action);
 insert into public.partner_actions values(actor,p_request,jsonb_build_object('action',p_action,'data',p_data),output,now());
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(actor,'partner_finance',result_id,'INSERT',jsonb_build_object('action',p_action,'request_id',p_request));return output;
end $$;
create function public.read_partner_workspace(p_view text default 'overview') returns jsonb language plpgsql security definer set search_path='' as $$
declare a public.partner_agents%rowtype;staff boolean:=public.has_ops_capability('finance.read');owner boolean:=public.has_staff_access(array['admin']::text[]);result jsonb;begin
 if not staff then a:=public.require_partner_agent(true);end if;
 if p_view not in ('overview','clients','commissions','settlements','files','settings') or (p_view='settings' and not owner) then raise exception 'Forbidden' using errcode='42501';end if;
 select jsonb_build_object('agentId',a.id,'label',a.label,'staff',staff,'owner',owner,
 'agents',case when staff then (select coalesce(jsonb_agg(t),'[]') from (select id,user_id,label,active,revision,case when owner then expected_email end email,case when owner then agreement end agreement from public.partner_agents order by created_at desc limit 200)t) else '[]'::jsonb end,
 'clients',(select coalesce(jsonb_agg(t),'[]') from (select x.id,x.agent_id,x.organization_id,o.name,x.valid_from,x.valid_until,x.rate_bps,x.basis,x.wait_days from public.partner_assignments x join public.organizations o on o.id=x.organization_id where staff or x.agent_id=a.id order by x.created_at desc limit 200)t),
 'leads',(select coalesce(jsonb_agg(t),'[]') from (select id,agent_id,company,note,status,review_note,created_at from public.partner_leads where staff or agent_id=a.id order by created_at desc limit 200)t),
 'commissions',(select coalesce(jsonb_agg(t),'[]') from (select x.id,x.agent_id,o.name company,x.organization_id,x.statement_id,x.parent_id,x.period,x.kind,x.base_minor::text,x.rate_bps,x.amount_minor::text,x.basis,x.available_on,x.status,x.settlement_id,x.prepared_by=auth.uid() prepared_by_me,public.partner_org_refund_hold(x.organization_id) refund_hold,case when staff then x.evidence end evidence,x.review_note from public.partner_commissions x join public.organizations o on o.id=x.organization_id where staff or x.agent_id=a.id order by x.created_at desc limit 200)t),
 'settlements',(select coalesce(jsonb_agg(t),'[]') from (select x.id,x.agent_id,x.period,x.total_minor::text,x.status,x.paid_at,x.prepared_by=auth.uid() prepared_by_me,x.review_note,(select coalesce(jsonb_agg(jsonb_build_object('commissionId',i.commission_id,'amountMinor',i.amount_minor::text)),'[]') from public.partner_settlement_items i where i.settlement_id=x.id) items from public.partner_settlements x where staff or x.agent_id=a.id order by x.created_at desc limit 200)t),
 'payments',(select coalesce(jsonb_agg(t),'[]') from (select x.id,x.kind,x.target_id,x.amount_minor::text,x.paid_on,x.status,x.prepared_by=auth.uid() prepared_by_me,case when staff then x.bank_reference end bank_reference,case when staff then x.payee_reference end payee_reference,case when staff then x.evidence end evidence from public.partner_payments x where (staff and x.kind='commission') or (x.kind='commission' and exists(select 1 from public.partner_settlements s where s.id=x.target_id and s.agent_id=a.id)) order by x.created_at desc limit 200)t),
 'files',(select coalesce(jsonb_agg(t),'[]') from (select id,agent_id,lead_id,assignment_id,kind,name,mime,size_bytes,sha256,created_at from public.partner_files where (owner or agent_id=a.id) order by created_at desc limit 200)t),
 'organizations',case when staff then (select coalesce(jsonb_agg(t),'[]') from (select id,name from public.organizations order by name limit 500)t) else '[]'::jsonb end,
 'statements',case when staff then (select coalesce(jsonb_agg(t),'[]') from (select s.id,s.organization_id,o.name,s.month,s.total_cny_minor::text from public.monthly_client_statements s join public.organizations o on o.id=s.organization_id order by s.published_at desc limit 200)t) else '[]'::jsonb end,
 'balances',(select coalesce(jsonb_agg(t),'[]') from (select x.agent_id,sum(x.amount_minor)::text amount_minor from public.partner_commissions x where x.status='approved' and x.settlement_id is null and (staff or x.agent_id=a.id) group by x.agent_id)t)
 ) into result;return result;
end $$;
create function public.read_refund_workspace() returns jsonb language plpgsql security definer set search_path='' as $$
declare staff boolean:=public.has_ops_capability('finance.read');owner boolean:=public.has_staff_access(array['admin']::text[]);begin
 if coalesce(auth.jwt()->>'aal','')<>'aal2' then raise exception 'Verification required' using errcode='42501';end if;
 if not staff and not exists(select 1 from public.client_wallets where public.has_finance_access(organization_id)) then raise exception 'Client financial access required' using errcode='42501';end if;
 return jsonb_build_object('staff',staff,'owner',owner,
 'wallets',(select coalesce(jsonb_agg(t),'[]') from (select w.id,w.organization_id,o.name,w.currency,public.has_finance_access(w.organization_id,true) can_request,coalesce((select sum(amount_minor)::text from public.wallet_entries where wallet_id=w.id),'0') balance_minor,public.refund_holds(w.id)::text held_minor,public.refund_available(w.id)::text available_minor,(select jsonb_build_object('id',p.id,'mode',p.mode,'value',p.value,'agreement',p.agreement) from public.refund_policies p where p.wallet_id=w.id and p.active) policy from public.client_wallets w join public.organizations o on o.id=w.organization_id where w.currency='CNY' and (staff or public.has_finance_access(w.organization_id)) order by o.name limit 500)t),
 'refunds',(select coalesce(jsonb_agg(t),'[]') from (select r.id,r.wallet_id,r.organization_id,o.name company,r.gross_minor::text,r.fee_minor::text,r.net_minor::text,r.policy_snapshot,r.reason,r.status,r.review_note,case when staff then r.assessment end assessment,r.prepared_by=auth.uid() prepared_by_me,r.requested_by=auth.uid() requested_by_me,r.created_at,r.paid_at from public.balance_refunds r join public.organizations o on o.id=r.organization_id where staff or public.has_finance_access(r.organization_id) order by r.created_at desc limit 200)t),
 'payments',(select coalesce(jsonb_agg(t),'[]') from (select x.id,x.kind,x.target_id,x.amount_minor::text,x.paid_on,x.status,x.prepared_by=auth.uid() prepared_by_me,case when staff then x.bank_reference end bank_reference,case when staff then x.payee_reference end payee_reference,case when staff then x.evidence end evidence from public.partner_payments x join public.balance_refunds r on r.id=x.target_id and x.kind='refund' where staff or public.has_finance_access(r.organization_id) order by x.created_at desc limit 200)t));
end $$;
create function public.can_partner_file_path(p_path text,p_write boolean default false) returns boolean language plpgsql security definer set search_path='' as $$
declare a public.partner_agents%rowtype;aid uuid;object_count integer;object_present boolean;begin
 if p_path !~ '^[a-f0-9-]{36}/[a-f0-9-]{36}/document\.(pdf|png|jpg)$' then return false;end if;aid:=split_part(p_path,'/',1)::uuid;
 if not public.has_staff_access(array['admin']::text[]) then a:=public.require_partner_agent(true);if aid<>a.id then return false;end if;end if;
 if p_write then
  perform 1 from public.partner_agents where id=aid for update;
  if not found or to_regclass('storage.objects') is null then return false;end if;
  execute 'select count(*),coalesce(bool_or(name=$2),false) from storage.objects where bucket_id=''partner-documents'' and name like $1' into object_count,object_present using aid::text||'/%',p_path;
  return (object_count<200 or (object_count=200 and object_present)) and not exists(select 1 from public.partner_files where object_path=p_path);
 end if;
 return exists(select 1 from public.partner_files where object_path=p_path);
 exception when others then return false;
end $$;
create function public.register_partner_file(p_id uuid,p_agent uuid,p_lead uuid,p_kind text,p_name text,p_path text,p_mime text,p_size integer,p_hash text,p_assignment uuid default null) returns uuid language plpgsql security definer set search_path='' as $$
declare a public.partner_agents%rowtype;present boolean;begin
 if not public.has_staff_access(array['admin']::text[]) then a:=public.require_partner_agent(true);if p_agent<>a.id then raise exception 'Forbidden' using errcode='42501';end if;end if;
 if not public.can_partner_file_path(p_path,true) or split_part(p_path,'/',1)<>p_agent::text or split_part(p_path,'/',2)<>p_id::text or (p_assignment is not null and not exists(select 1 from public.partner_assignments where id=p_assignment and agent_id=p_agent)) or (p_kind='referral' and p_lead is null and p_assignment is null) or (p_lead is not null and not exists(select 1 from public.partner_leads where id=p_lead and agent_id=p_agent)) then raise exception 'File scope invalid' using errcode='42501';end if;
 if to_regclass('storage.objects') is null then raise exception 'Private storage not configured' using errcode='55000';end if;
 execute 'select exists(select 1 from storage.objects where bucket_id=''partner-documents'' and name=$1)' into present using p_path;
 if not present then raise exception 'Uploaded object missing' using errcode='22023';end if;
 insert into public.partner_files(id,agent_id,lead_id,assignment_id,kind,name,object_path,mime,size_bytes,sha256,uploaded_by) values(p_id,p_agent,p_lead,p_assignment,p_kind,p_name,p_path,p_mime,p_size,p_hash,auth.uid());return p_id;
end $$;
create function public.read_partner_file(p_id uuid) returns jsonb language plpgsql security definer set search_path='' as $$declare f public.partner_files%rowtype;begin select * into f from public.partner_files where id=p_id;if not found or not public.can_partner_file_path(f.object_path) then raise exception 'Forbidden' using errcode='42501';end if;return jsonb_build_object('path',f.object_path,'name',f.name);end $$;
-- Storage is present on hosted Supabase. A missing storage schema leaves uploads unavailable, never public.
do $$begin if to_regclass('storage.buckets') is not null and to_regclass('storage.objects') is not null then
 insert into storage.buckets(id,name,public,file_size_limit,allowed_mime_types) values('partner-documents','partner-documents',false,4194304,array['application/pdf','image/png','image/jpeg']);
 execute 'create policy partner_document_insert on storage.objects for insert to authenticated with check(bucket_id=''partner-documents'' and public.can_partner_file_path(name,true))';
 execute 'create policy partner_document_read on storage.objects for select to authenticated using(bucket_id=''partner-documents'' and public.can_partner_file_path(name,false))';
 end if;end $$;
-- All helper functions are private; only the explicit command/read/upload boundaries are executable.
do $$declare f record;begin for f in select oid::regprocedure signature from pg_proc where pronamespace='public'::regnamespace and proname in ('guard_partner_record_history','require_partner_agent','refund_holds','refund_committed','refund_available','guard_refund_reserved_balance','partner_org_refund_hold','partner_finance_action','read_partner_workspace','read_refund_workspace','can_partner_file_path','register_partner_file','read_partner_file','guard_agent_live') loop
 execute format('revoke all on function %s from public,anon,authenticated',f.signature);
 end loop;end $$;
grant execute on function public.partner_finance_action(text,uuid,jsonb),public.read_partner_workspace(text),public.read_refund_workspace(),public.can_partner_file_path(text,boolean),public.register_partner_file(uuid,uuid,uuid,text,text,text,text,integer,text,uuid),public.read_partner_file(uuid) to authenticated;
notify pgrst,'reload schema';
-- END 041_agents_refunds.sql

-- START 042_agent_password_login.sql
-- Agent-only password login. Financial actions and other roles retain MFA.
-- Keep p_mfa for existing RPC callers; agent identity/session checks remain mandatory.

create or replace function public.require_partner_agent(p_mfa boolean default true) returns public.partner_agents language plpgsql security definer set search_path='' as $$
declare a public.partner_agents%rowtype;u jsonb;started timestamptz;begin
 select * into a from public.partner_agents where user_id=auth.uid();
 if not found or not a.active then raise exception 'Agent unavailable or verification required' using errcode='42501';end if;
 select to_jsonb(x) into u from auth.users x where x.id=a.user_id;
 if lower(u->>'email') is distinct from a.expected_email or nullif(u->>'email_confirmed_at','') is null or nullif(u->>'deleted_at','') is not null or coalesce(nullif(u->>'banned_until','')::timestamptz,'-infinity')>now() then raise exception 'Agent unavailable' using errcode='42501';end if;
 if exists(select 1 from public.live_access_accounts where user_id=a.user_id) or exists(select 1 from public.staff_members where user_id=a.user_id) or exists(select 1 from public.memberships where user_id=a.user_id) then raise exception 'Conflicting agent identity' using errcode='42501';end if;
 select created_at into started from auth.sessions where id=(auth.jwt()->>'session_id')::uuid and user_id=a.user_id;
 if started is null or started<a.session_after then raise exception 'Fresh sign-in required' using errcode='42501';end if;return a;
end $$;

create or replace function public.partner_finance_action(p_action text,p_request uuid,p_data jsonb) returns jsonb language plpgsql security definer set search_path='' as $$
declare actor uuid:=auth.uid();owner boolean:=public.has_staff_access(array['admin']::text[]);aid uuid;org uuid;target uuid;result_id uuid;prior public.partner_actions%rowtype;
 a public.partner_agents%rowtype;r public.balance_refunds%rowtype;pol public.refund_policies%rowtype;w public.client_wallets%rowtype;c public.partner_commissions%rowtype;b public.partner_settlements%rowtype;pay public.partner_payments%rowtype;
 st public.monthly_client_statements%rowtype;assignment public.partner_assignments%rowtype;u jsonb;amount bigint;fee bigint;base bigint;total bigint;v_period date;note text:=btrim(p_data->>'note');decision text:=p_data->>'decision';canprepare boolean;canreview boolean;output jsonb;
begin
 if actor is null or (coalesce(auth.jwt()->>'aal','')<>'aal2' and not (p_action='lead_submit' and exists(select 1 from public.partner_agents where user_id=actor))) then raise exception 'Verification required' using errcode='42501';end if;
 if p_request is null or jsonb_typeof(p_data)<>'object' then raise exception 'Invalid command' using errcode='22023';end if;
 -- Refresh authorization even on an idempotent retry.
 if exists(select 1 from public.partner_agents where user_id=actor) then a:=public.require_partner_agent(true);
 elsif exists(select 1 from public.live_access_accounts where user_id=actor) then perform public.require_live_account(true);
 elsif not public.has_ops_capability('finance.read') and not exists(select 1 from public.finance_access f join public.memberships m using(organization_id,user_id) where f.user_id=actor and f.role='manager') then raise exception 'Forbidden' using errcode='42501';end if;
 perform pg_advisory_xact_lock(hashtextextended('partner-action:'||actor::text||p_request::text,0));
 select * into prior from public.partner_actions where actor_id=actor and request_id=p_request;
 if found then if prior.input<>jsonb_build_object('action',p_action,'data',p_data) then raise exception 'Request conflict' using errcode='40001';end if;return prior.result;end if;
 if note is null or char_length(note) not between 3 and 1000 then raise exception 'Explanation required' using errcode='22023';end if;
 target:=nullif(p_data->>'id','')::uuid;
 if p_action='agent_save' then
  if not owner then raise exception 'Forbidden' using errcode='42501';end if;
  aid:=(p_data->>'userId')::uuid;perform pg_advisory_xact_lock(hashtextextended('live-access:'||aid::text,0));
  select to_jsonb(x) into u from auth.users x where x.id=aid;
  if aid=actor or lower(u->>'email') is distinct from lower(btrim(p_data->>'email')) or nullif(u->>'email_confirmed_at','') is null or nullif(u->>'deleted_at','') is not null or exists(select 1 from public.staff_members where user_id=aid) or exists(select 1 from public.memberships where user_id=aid) or exists(select 1 from public.live_access_accounts where user_id=aid) then raise exception 'Verified dedicated agent identity required' using errcode='22023';end if;
  if char_length(btrim(p_data->>'label')) not between 3 and 80 then raise exception 'Agent name required' using errcode='22023';end if;
  select * into a from public.partner_agents where user_id=aid for update;
  if found then
   if a.revision is distinct from (p_data->>'revision')::int or a.expected_email<>lower(btrim(p_data->>'email')) then raise exception 'Stale agent revision' using errcode='40001';end if;
   update public.partner_agents set label=btrim(p_data->>'label'),active=(p_data->>'active')::boolean,agreement=note,revision=revision+1,session_after=clock_timestamp() where id=a.id returning id into result_id;
  else
   if (p_data->>'revision')::int is distinct from 0 then raise exception 'Stale agent revision' using errcode='40001';end if;
   insert into public.partner_agents(user_id,label,expected_email,agreement,created_by) values(aid,btrim(p_data->>'label'),lower(btrim(p_data->>'email')),note,actor) returning id into result_id;
  end if;
 elsif p_action='lead_submit' then
  a:=public.require_partner_agent(true);perform 1 from public.partner_agents where id=a.id for update;if (select count(*) from public.partner_leads where agent_id=a.id and status='pending')>=50 then raise exception 'Pending lead limit reached' using errcode='54000';end if;insert into public.partner_leads(agent_id,company,note) values(a.id,btrim(p_data->>'company'),note) returning id into result_id;
 elsif p_action='lead_review' then
  if not owner or decision not in ('confirmed','rejected') then raise exception 'Forbidden' using errcode='42501';end if;
  update public.partner_leads set status=decision,review_note=note,organization_id=case when decision='confirmed' then (p_data->>'organizationId')::uuid else null end where id=target and status='pending' returning id into result_id;
  if result_id is null then raise exception 'Lead state changed' using errcode='40001';end if;
 elsif p_action='assignment_save' then
  if not owner then raise exception 'Forbidden' using errcode='42501';end if;
  org:=(p_data->>'organizationId')::uuid;aid:=(p_data->>'agentId')::uuid;v_period:=(p_data->>'from')::date;
  perform pg_advisory_xact_lock(hashtextextended('agent-assignment:'||org::text,0));
  if exists(select 1 from public.partner_assignments where organization_id=org and daterange(valid_from,valid_until,'[)') && daterange(v_period,nullif(p_data->>'until','')::date,'[)')) then raise exception 'Customer already assigned for this period' using errcode='23505';end if;
  insert into public.partner_assignments(agent_id,organization_id,valid_from,valid_until,rate_bps,basis,wait_days,evidence,created_by) values(aid,org,v_period,nullif(p_data->>'until','')::date,(p_data->>'rateBps')::int,p_data->>'basis',(p_data->>'waitDays')::int,note,actor) returning id into result_id;
 elsif p_action='assignment_end' then
  if not owner then raise exception 'Forbidden' using errcode='42501';end if;
  select * into assignment from public.partner_assignments where id=target for update;
  if not found or assignment.valid_until is not null or (p_data->>'until')::date<=greatest(assignment.valid_from,(now() at time zone 'Asia/Shanghai')::date) then raise exception 'Assignment closure must be a future date' using errcode='22023';end if;
  perform pg_advisory_xact_lock(hashtextextended('agent-assignment:'||assignment.organization_id::text,0));
  update public.partner_assignments set valid_until=(p_data->>'until')::date where id=target;result_id:=target;
 elsif p_action='refund_policy' then
  if not owner then raise exception 'Forbidden' using errcode='42501';end if;
  perform 1 from public.client_wallets where id=(p_data->>'walletId')::uuid and currency='CNY' for update;if not found then raise exception 'CNY wallet required' using errcode='22023';end if;
  update public.refund_policies set active=false where wallet_id=(p_data->>'walletId')::uuid and active;
  insert into public.refund_policies(wallet_id,mode,value,agreement,created_by) values((p_data->>'walletId')::uuid,p_data->>'mode',(p_data->>'value')::int,note,actor) returning id into result_id;
 elsif p_action='refund_request' then
  select * into w from public.client_wallets where id=(p_data->>'walletId')::uuid and currency='CNY' for update;
  if not found or not public.has_finance_access(w.organization_id,true) or exists(select 1 from public.staff_members where user_id=actor) then raise exception 'Client refund access required' using errcode='42501';end if;
  select * into pol from public.refund_policies where id=(p_data->>'policyId')::uuid and wallet_id=w.id and active;
  if not found then raise exception 'Refund agreement changed' using errcode='40001';end if;
  if (select count(*) from public.balance_refunds where wallet_id=w.id and status not in ('paid','rejected','cancelled'))>=10 then raise exception 'Too many pending refunds' using errcode='54000';end if;
  amount:=(p_data->>'amountMinor')::bigint;
  if amount is null or amount<=0 or amount>public.refund_available(w.id) or p_data->>'accepted' is distinct from 'true' then raise exception 'Insufficient refundable balance or consent missing' using errcode='22023';end if;
  fee:=case when pol.mode='fixed' then pol.value else floor((amount::numeric*pol.value+5000)/10000)::bigint end;
  if fee>=amount then raise exception 'Refund net amount must be positive' using errcode='22023';end if;
  insert into public.balance_refunds(wallet_id,organization_id,policy_id,gross_minor,fee_minor,net_minor,policy_snapshot,reason,requested_by) values(w.id,w.organization_id,pol.id,amount,fee,amount-fee,jsonb_build_object('mode',pol.mode,'value',pol.value,'agreement',pol.agreement),note,actor) returning id into result_id;
 elsif p_action like 'refund_%' then
  select * into r from public.balance_refunds where id=target;
  if not found then raise exception 'Refund unavailable' using errcode='42501';end if;
  perform 1 from public.client_wallets where id=r.wallet_id for update;
  select * into r from public.balance_refunds where id=target for update;
  canprepare:=public.has_ops_capability('finance.prepare',r.organization_id);canreview:=public.has_ops_capability('finance.review',r.organization_id);
  if p_action='refund_cancel' then
   if r.requested_by<>actor or not public.has_finance_access(r.organization_id,true) or r.status<>'requested' then raise exception 'Cannot cancel refund' using errcode='42501';end if;
   update public.balance_refunds set status='cancelled',review_note=note where id=target;
  elsif p_action='refund_prepare' then
   if not canprepare or r.status<>'requested' then raise exception 'Preparation unavailable' using errcode='42501';end if;
   if (select coalesce(sum(amount_minor),0) from public.wallet_entries where wallet_id=r.wallet_id)<public.refund_holds(r.wallet_id)+public.refund_committed(r.wallet_id) then raise exception 'Unsettled costs or funds unavailable' using errcode='22023';end if;
   update public.balance_refunds set status='prepared',prepared_by=actor,assessment=note where id=target;
  elsif p_action='refund_review' then
   if not canreview or r.prepared_by=actor or r.status<>'prepared' or decision is null or decision not in ('approve','reject') then raise exception 'Independent review required' using errcode='42501';end if;
   update public.balance_refunds set status=case when decision='approve' then 'reviewed' else 'rejected' end,reviewed_by=actor,review_note=note where id=target;
  elsif p_action='refund_approve' then
   if not owner or r.status<>'reviewed' then raise exception 'Administrator approval required' using errcode='42501';end if;
   update public.balance_refunds set status='approved',approved_by=actor where id=target;
  elsif p_action='refund_withdraw' then
   if not owner or r.status not in ('prepared','reviewed','approved') or exists(select 1 from public.partner_payments where kind='refund' and target_id=target and status<>'rejected') then raise exception 'Only unpaid refund can be withdrawn by administrator' using errcode='42501';end if;
   update public.balance_refunds set status='cancelled',review_note=note where id=target;
  elsif p_action='refund_reject' then
   if not canprepare or r.status<>'requested' then raise exception 'Rejection unavailable' using errcode='42501';end if;
   update public.balance_refunds set status='rejected',review_note=note where id=target;
  else raise exception 'Unknown refund action' using errcode='22023';end if;result_id:=target;
 elsif p_action='commission_prepare' then
  select * into st from public.monthly_client_statements where id=(p_data->>'statementId')::uuid;
  if not found or not public.has_ops_capability('finance.prepare',st.organization_id) then raise exception 'Forbidden' using errcode='42501';end if;
  perform 1 from public.client_wallets where id=st.wallet_id for update;
  select * into assignment from public.partner_assignments where organization_id=st.organization_id and st.month>=valid_from and (valid_until is null or st.month<valid_until);
  if not found or not exists(select 1 from public.bank_receipts where wallet_id=st.wallet_id and status='credited') then raise exception 'Confirmed assignment and actual receipt required' using errcode='22023';end if;
  if coalesce((select sum(amount_minor) from public.bank_receipts where wallet_id=st.wallet_id and status='credited'),0)-coalesce((select sum(gross_minor) from public.balance_refunds where wallet_id=st.wallet_id and status='paid'),0)<(select coalesce(sum(total_cny_minor),0) from public.monthly_client_statements where wallet_id=st.wallet_id and published_at<=st.published_at) then raise exception 'Published business is not backed by confirmed actual receipts' using errcode='22023';end if;
  if public.partner_org_refund_hold(st.organization_id) then raise exception 'Refund under review; commission paused' using errcode='22023';end if;
  base:=case when assignment.basis='service' then st.service_cny_minor else st.total_cny_minor end;
  amount:=floor((base::numeric*assignment.rate_bps+5000)/10000)::bigint;
  if amount<=0 then raise exception 'No earned commission' using errcode='22023';end if;
  insert into public.partner_commissions(agent_id,assignment_id,organization_id,statement_id,period,kind,base_minor,rate_bps,amount_minor,basis,available_on,evidence,prepared_by) values(assignment.agent_id,assignment.id,st.organization_id,st.id,st.month,'earned',base,assignment.rate_bps,amount,assignment.basis,greatest((st.published_at at time zone 'Asia/Shanghai')::date,st.month)+assignment.wait_days,note,actor) returning id into result_id;
 elsif p_action='commission_adjust' then
  select * into c from public.partner_commissions where id=target;
  if not found or c.kind<>'earned' or c.status<>'approved' or not public.has_ops_capability('finance.prepare',c.organization_id) then raise exception 'Approved commission and preparation access required' using errcode='42501';end if;
  perform pg_advisory_xact_lock(hashtextextended('commission-adjust:'||target::text,0));amount:=(p_data->>'amountMinor')::bigint;
  if amount is null or amount>=0 or -amount>c.amount_minor+coalesce((select sum(amount_minor) from public.partner_commissions where parent_id=c.id and status<>'rejected'),0) then raise exception 'Adjustment exceeds original commission' using errcode='22023';end if;
  insert into public.partner_commissions(agent_id,assignment_id,organization_id,statement_id,parent_id,period,kind,base_minor,rate_bps,amount_minor,basis,available_on,evidence,prepared_by) values(c.agent_id,c.assignment_id,c.organization_id,c.statement_id,c.id,date_trunc('month',now() at time zone 'Asia/Shanghai')::date,'adjustment',0,c.rate_bps,amount,c.basis,(now() at time zone 'Asia/Shanghai')::date,note,actor) returning id into result_id;
 elsif p_action='commission_review' then
  select * into c from public.partner_commissions where id=target for update;
  if not found or not public.has_ops_capability('finance.review',c.organization_id) or c.prepared_by=actor or c.status<>'pending' or decision is null or decision not in ('approve','reject') then raise exception 'Independent review required' using errcode='42501';end if;
  update public.partner_commissions set status=case when decision='approve' then 'approved' else 'rejected' end,reviewed_by=actor,review_note=note where id=target;result_id:=target;
 elsif p_action='settlement_prepare' then
  aid:=(p_data->>'agentId')::uuid;v_period:=(p_data->>'period')::date;
  if not public.has_ops_capability('finance.prepare') or v_period is null or v_period<>date_trunc('month',v_period)::date or v_period>=date_trunc('month',now() at time zone 'Asia/Shanghai')::date then raise exception 'Closed Beijing calendar month required' using errcode='22023';end if;
  perform pg_advisory_xact_lock(hashtextextended('agent-settlement:'||aid::text,0));
  perform 1 from public.partner_commissions where agent_id=aid and status='approved' and settlement_id is null for update;
  if exists(select 1 from public.partner_commissions where agent_id=aid and kind='adjustment' and status='pending') then raise exception 'Pending adjustment must be reviewed first' using errcode='22023';end if;
  select coalesce(sum(x.amount_minor),0) into total from public.partner_commissions x where x.agent_id=aid and x.status='approved' and x.settlement_id is null and x.available_on<=(now() at time zone 'Asia/Shanghai')::date and (x.kind='adjustment' or (x.period<=(p_data->>'period')::date and not public.partner_org_refund_hold(x.organization_id)));
  if total<=0 then raise exception 'No positive eligible settlement; deductions carry forward' using errcode='22023';end if;
  insert into public.partner_settlements(agent_id,period,total_minor,prepared_by) values(aid,v_period,total,actor) returning id into result_id;
  insert into public.partner_settlement_items select result_id,x.id,x.amount_minor from public.partner_commissions x where x.agent_id=aid and x.status='approved' and x.settlement_id is null and x.available_on<=(now() at time zone 'Asia/Shanghai')::date and (x.kind='adjustment' or (x.period<=(p_data->>'period')::date and not public.partner_org_refund_hold(x.organization_id)));
  update public.partner_commissions set settlement_id=result_id where id in(select commission_id from public.partner_settlement_items where settlement_id=result_id);
 elsif p_action='settlement_cancel' then
  select * into b from public.partner_settlements where id=target for update;
  if not found or not owner or b.status not in ('prepared','reviewed','approved') or exists(select 1 from public.partner_payments where kind='commission' and target_id=target and status<>'rejected') then raise exception 'Only unpaid settlement can be withdrawn by administrator' using errcode='42501';end if;
  update public.partner_settlements set status='rejected',review_note=note where id=target;update public.partner_commissions set settlement_id=null where settlement_id=target;result_id:=target;
 elsif p_action in ('settlement_review','settlement_approve') then
  select * into b from public.partner_settlements where id=target for update;
  if not found then raise exception 'Settlement unavailable' using errcode='42501';end if;
  if exists(select 1 from public.partner_settlement_items i join public.partner_commissions x on x.id=i.commission_id where i.settlement_id=b.id and x.kind='earned' and public.partner_org_refund_hold(x.organization_id)) or exists(select 1 from public.partner_commissions x where x.agent_id=b.agent_id and x.kind='adjustment' and x.status<>'rejected' and x.settlement_id is null) then raise exception 'Refund or deduction under review; settlement paused' using errcode='22023';end if;
  if p_action='settlement_review' then
   if not public.has_ops_capability('finance.review') or b.prepared_by=actor or b.status<>'prepared' or decision is null or decision not in ('approve','reject') then raise exception 'Independent review required' using errcode='42501';end if;
   update public.partner_settlements set status=case when decision='approve' then 'reviewed' else 'rejected' end,reviewed_by=actor,review_note=note where id=target;
   if decision='reject' then update public.partner_commissions set settlement_id=null where settlement_id=target;end if;
  else
   if not owner or b.status<>'reviewed' then raise exception 'Administrator approval required' using errcode='42501';end if;
   update public.partner_settlements set status='approved',approved_by=actor where id=target;
  end if;result_id:=target;
 elsif p_action='payment_record' then
  if not public.has_ops_capability('finance.prepare') then raise exception 'Forbidden' using errcode='42501';end if;
  if p_data->>'kind'='refund' then
   select * into r from public.balance_refunds where id=target;perform 1 from public.client_wallets where id=r.wallet_id for update;select * into r from public.balance_refunds where id=target for update;
   if r.id is null or r.status<>'approved' then raise exception 'Approved refund required' using errcode='22023';end if;amount:=r.net_minor;
   update public.balance_refunds set status='payment_pending' where id=target;
  elsif p_data->>'kind'='commission' then
   select * into b from public.partner_settlements where id=target for update;
   if not found or b.status<>'approved' or exists(select 1 from public.partner_settlement_items i join public.partner_commissions x on x.id=i.commission_id where i.settlement_id=b.id and ((x.kind='earned' and public.partner_org_refund_hold(x.organization_id)) or exists(select 1 from public.partner_commissions adj where adj.agent_id=b.agent_id and adj.kind='adjustment' and adj.settlement_id is null and adj.status<>'rejected'))) then raise exception 'Approved unobstructed settlement required' using errcode='22023';end if;
   amount:=b.total_minor;update public.partner_settlements set status='payment_pending' where id=target;
  else raise exception 'Invalid payment kind' using errcode='22023';end if;
  if (p_data->>'amountMinor')::bigint is distinct from amount or (p_data->>'paidOn')::date>(now() at time zone 'Asia/Shanghai')::date then raise exception 'Payment amount/date mismatch' using errcode='22023';end if;
  insert into public.partner_payments(kind,target_id,bank_reference,payee_reference,evidence,amount_minor,paid_on,prepared_by) values(p_data->>'kind',target,btrim(p_data->>'bankReference'),btrim(p_data->>'payeeReference'),note,amount,(p_data->>'paidOn')::date,actor) returning id into result_id;
 elsif p_action='payment_verify' then
  select * into pay from public.partner_payments where id=target;
  if pay.kind='refund' then select * into r from public.balance_refunds where id=pay.target_id;perform 1 from public.client_wallets where id=r.wallet_id for update;end if;
  select * into pay from public.partner_payments where id=target for update;
  if not found or not public.has_ops_capability('finance.review') or pay.prepared_by=actor or pay.status<>'pending' or decision is null or decision not in ('approve','reject') then raise exception 'Independent payment verification required' using errcode='42501';end if;
  if pay.kind='commission' then
   perform 1 from public.partner_settlements where id=pay.target_id for update;
   update public.partner_settlements set status=case when decision='approve' then 'paid' else 'approved' end,paid_at=case when decision='approve' then now() end where id=pay.target_id and status='payment_pending';
  else
   select * into r from public.balance_refunds where id=pay.target_id for update;
   if r.status<>'payment_pending' then raise exception 'Refund state changed' using errcode='40001';end if;
   update public.balance_refunds set status=case when decision='approve' then 'paid' else 'approved' end,paid_at=case when decision='approve' then now() end where id=r.id;
   if decision='approve' then
    insert into public.wallet_entries(wallet_id,organization_id,currency,kind,amount_minor,description,source_reference) values(r.wallet_id,r.organization_id,'CNY','refund',-r.net_minor,'客户余额退款','balance-refund:'||r.id::text);
    if r.fee_minor>0 then insert into public.wallet_entries(wallet_id,organization_id,currency,kind,amount_minor,description,source_reference) values(r.wallet_id,r.organization_id,'CNY','service_fee',-r.fee_minor,'约定退款手续费','balance-refund:'||r.id::text);end if;
   end if;
  end if;
  update public.partner_payments set status=case when decision='approve' then 'verified' else 'rejected' end,verified_by=actor,review_note=note where id=target;result_id:=target;
 else raise exception 'Unknown action' using errcode='22023';end if;
 output:=jsonb_build_object('id',result_id,'action',p_action);
 insert into public.partner_actions values(actor,p_request,jsonb_build_object('action',p_action,'data',p_data),output,now());
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(actor,'partner_finance',result_id,'INSERT',jsonb_build_object('action',p_action,'request_id',p_request));return output;
end $$;
notify pgrst, 'reload schema';
-- END 042_agent_password_login.sql

-- START 043_client_password_login.sql
-- Client-only password login; financial staff actions retain MFA.

create or replace function public.require_live_account(p_mfa boolean default true) returns public.live_access_accounts language plpgsql security definer set search_path='' as $$
declare a public.live_access_accounts%rowtype;u jsonb;sid uuid;started timestamptz;
begin
 select * into a from public.live_access_accounts where user_id=auth.uid();
 if not found or not a.active or (p_mfa and a.role<>'client' and coalesce(auth.jwt()->>'aal','')<>'aal2') then raise exception 'Account unavailable or verification required' using errcode='42501';end if;
 select to_jsonb(v) into u from auth.users v where v.id=a.user_id;
 if lower(u->>'email') is distinct from a.expected_email or nullif(u->>'email_confirmed_at','') is null or nullif(u->>'deleted_at','') is not null or coalesce(nullif(u->>'banned_until','')::timestamptz,'-infinity')>now() then raise exception 'Account unavailable' using errcode='42501';end if;
 if exists(select 1 from public.staff_members where user_id=a.user_id) or exists(select 1 from public.memberships where user_id=a.user_id) then raise exception 'Conflicting account grants' using errcode='42501';end if;
 begin sid:=(auth.jwt()->>'session_id')::uuid;exception when others then raise exception 'Fresh sign-in required' using errcode='42501';end;
 select s.created_at into started from auth.sessions s where s.id=sid and s.user_id=a.user_id;
 if started is null or started<a.session_after then raise exception 'Fresh sign-in required' using errcode='42501';end if;
 return a;
end $$;
create or replace function public.partner_finance_action(p_action text,p_request uuid,p_data jsonb) returns jsonb language plpgsql security definer set search_path='' as $$
declare actor uuid:=auth.uid();owner boolean:=public.has_staff_access(array['admin']::text[]);aid uuid;org uuid;target uuid;result_id uuid;prior public.partner_actions%rowtype;
 a public.partner_agents%rowtype;r public.balance_refunds%rowtype;pol public.refund_policies%rowtype;w public.client_wallets%rowtype;c public.partner_commissions%rowtype;b public.partner_settlements%rowtype;pay public.partner_payments%rowtype;
 st public.monthly_client_statements%rowtype;assignment public.partner_assignments%rowtype;u jsonb;amount bigint;fee bigint;base bigint;total bigint;v_period date;note text:=btrim(p_data->>'note');decision text:=p_data->>'decision';canprepare boolean;canreview boolean;output jsonb;
begin
 if actor is null or (coalesce(auth.jwt()->>'aal','')<>'aal2' and not ((p_action='lead_submit' and exists(select 1 from public.partner_agents where user_id=actor)) or (p_action in ('refund_request','refund_cancel') and exists(select 1 from public.live_access_accounts where user_id=actor and role='client')))) then raise exception 'Verification required' using errcode='42501';end if;
 if p_request is null or jsonb_typeof(p_data)<>'object' then raise exception 'Invalid command' using errcode='22023';end if;
 -- Refresh authorization even on an idempotent retry.
 if exists(select 1 from public.partner_agents where user_id=actor) then a:=public.require_partner_agent(true);
 elsif exists(select 1 from public.live_access_accounts where user_id=actor) then perform public.require_live_account(true);
 elsif not public.has_ops_capability('finance.read') and not exists(select 1 from public.finance_access f join public.memberships m using(organization_id,user_id) where f.user_id=actor and f.role='manager') then raise exception 'Forbidden' using errcode='42501';end if;
 perform pg_advisory_xact_lock(hashtextextended('partner-action:'||actor::text||p_request::text,0));
 select * into prior from public.partner_actions where actor_id=actor and request_id=p_request;
 if found then if prior.input<>jsonb_build_object('action',p_action,'data',p_data) then raise exception 'Request conflict' using errcode='40001';end if;return prior.result;end if;
 if note is null or char_length(note) not between 3 and 1000 then raise exception 'Explanation required' using errcode='22023';end if;
 target:=nullif(p_data->>'id','')::uuid;
 if p_action='agent_save' then
  if not owner then raise exception 'Forbidden' using errcode='42501';end if;
  aid:=(p_data->>'userId')::uuid;perform pg_advisory_xact_lock(hashtextextended('live-access:'||aid::text,0));
  select to_jsonb(x) into u from auth.users x where x.id=aid;
  if aid=actor or lower(u->>'email') is distinct from lower(btrim(p_data->>'email')) or nullif(u->>'email_confirmed_at','') is null or nullif(u->>'deleted_at','') is not null or exists(select 1 from public.staff_members where user_id=aid) or exists(select 1 from public.memberships where user_id=aid) or exists(select 1 from public.live_access_accounts where user_id=aid) then raise exception 'Verified dedicated agent identity required' using errcode='22023';end if;
  if char_length(btrim(p_data->>'label')) not between 3 and 80 then raise exception 'Agent name required' using errcode='22023';end if;
  select * into a from public.partner_agents where user_id=aid for update;
  if found then
   if a.revision is distinct from (p_data->>'revision')::int or a.expected_email<>lower(btrim(p_data->>'email')) then raise exception 'Stale agent revision' using errcode='40001';end if;
   update public.partner_agents set label=btrim(p_data->>'label'),active=(p_data->>'active')::boolean,agreement=note,revision=revision+1,session_after=clock_timestamp() where id=a.id returning id into result_id;
  else
   if (p_data->>'revision')::int is distinct from 0 then raise exception 'Stale agent revision' using errcode='40001';end if;
   insert into public.partner_agents(user_id,label,expected_email,agreement,created_by) values(aid,btrim(p_data->>'label'),lower(btrim(p_data->>'email')),note,actor) returning id into result_id;
  end if;
 elsif p_action='lead_submit' then
  a:=public.require_partner_agent(true);perform 1 from public.partner_agents where id=a.id for update;if (select count(*) from public.partner_leads where agent_id=a.id and status='pending')>=50 then raise exception 'Pending lead limit reached' using errcode='54000';end if;insert into public.partner_leads(agent_id,company,note) values(a.id,btrim(p_data->>'company'),note) returning id into result_id;
 elsif p_action='lead_review' then
  if not owner or decision not in ('confirmed','rejected') then raise exception 'Forbidden' using errcode='42501';end if;
  update public.partner_leads set status=decision,review_note=note,organization_id=case when decision='confirmed' then (p_data->>'organizationId')::uuid else null end where id=target and status='pending' returning id into result_id;
  if result_id is null then raise exception 'Lead state changed' using errcode='40001';end if;
 elsif p_action='assignment_save' then
  if not owner then raise exception 'Forbidden' using errcode='42501';end if;
  org:=(p_data->>'organizationId')::uuid;aid:=(p_data->>'agentId')::uuid;v_period:=(p_data->>'from')::date;
  perform pg_advisory_xact_lock(hashtextextended('agent-assignment:'||org::text,0));
  if exists(select 1 from public.partner_assignments where organization_id=org and daterange(valid_from,valid_until,'[)') && daterange(v_period,nullif(p_data->>'until','')::date,'[)')) then raise exception 'Customer already assigned for this period' using errcode='23505';end if;
  insert into public.partner_assignments(agent_id,organization_id,valid_from,valid_until,rate_bps,basis,wait_days,evidence,created_by) values(aid,org,v_period,nullif(p_data->>'until','')::date,(p_data->>'rateBps')::int,p_data->>'basis',(p_data->>'waitDays')::int,note,actor) returning id into result_id;
 elsif p_action='assignment_end' then
  if not owner then raise exception 'Forbidden' using errcode='42501';end if;
  select * into assignment from public.partner_assignments where id=target for update;
  if not found or assignment.valid_until is not null or (p_data->>'until')::date<=greatest(assignment.valid_from,(now() at time zone 'Asia/Shanghai')::date) then raise exception 'Assignment closure must be a future date' using errcode='22023';end if;
  perform pg_advisory_xact_lock(hashtextextended('agent-assignment:'||assignment.organization_id::text,0));
  update public.partner_assignments set valid_until=(p_data->>'until')::date where id=target;result_id:=target;
 elsif p_action='refund_policy' then
  if not owner then raise exception 'Forbidden' using errcode='42501';end if;
  perform 1 from public.client_wallets where id=(p_data->>'walletId')::uuid and currency='CNY' for update;if not found then raise exception 'CNY wallet required' using errcode='22023';end if;
  update public.refund_policies set active=false where wallet_id=(p_data->>'walletId')::uuid and active;
  insert into public.refund_policies(wallet_id,mode,value,agreement,created_by) values((p_data->>'walletId')::uuid,p_data->>'mode',(p_data->>'value')::int,note,actor) returning id into result_id;
 elsif p_action='refund_request' then
  select * into w from public.client_wallets where id=(p_data->>'walletId')::uuid and currency='CNY' for update;
  if not found or not public.has_finance_access(w.organization_id,true) or exists(select 1 from public.staff_members where user_id=actor) then raise exception 'Client refund access required' using errcode='42501';end if;
  select * into pol from public.refund_policies where id=(p_data->>'policyId')::uuid and wallet_id=w.id and active;
  if not found then raise exception 'Refund agreement changed' using errcode='40001';end if;
  if (select count(*) from public.balance_refunds where wallet_id=w.id and status not in ('paid','rejected','cancelled'))>=10 then raise exception 'Too many pending refunds' using errcode='54000';end if;
  amount:=(p_data->>'amountMinor')::bigint;
  if amount is null or amount<=0 or amount>public.refund_available(w.id) or p_data->>'accepted' is distinct from 'true' then raise exception 'Insufficient refundable balance or consent missing' using errcode='22023';end if;
  fee:=case when pol.mode='fixed' then pol.value else floor((amount::numeric*pol.value+5000)/10000)::bigint end;
  if fee>=amount then raise exception 'Refund net amount must be positive' using errcode='22023';end if;
  insert into public.balance_refunds(wallet_id,organization_id,policy_id,gross_minor,fee_minor,net_minor,policy_snapshot,reason,requested_by) values(w.id,w.organization_id,pol.id,amount,fee,amount-fee,jsonb_build_object('mode',pol.mode,'value',pol.value,'agreement',pol.agreement),note,actor) returning id into result_id;
 elsif p_action like 'refund_%' then
  select * into r from public.balance_refunds where id=target;
  if not found then raise exception 'Refund unavailable' using errcode='42501';end if;
  perform 1 from public.client_wallets where id=r.wallet_id for update;
  select * into r from public.balance_refunds where id=target for update;
  canprepare:=public.has_ops_capability('finance.prepare',r.organization_id);canreview:=public.has_ops_capability('finance.review',r.organization_id);
  if p_action='refund_cancel' then
   if r.requested_by<>actor or not public.has_finance_access(r.organization_id,true) or r.status<>'requested' then raise exception 'Cannot cancel refund' using errcode='42501';end if;
   update public.balance_refunds set status='cancelled',review_note=note where id=target;
  elsif p_action='refund_prepare' then
   if not canprepare or r.status<>'requested' then raise exception 'Preparation unavailable' using errcode='42501';end if;
   if (select coalesce(sum(amount_minor),0) from public.wallet_entries where wallet_id=r.wallet_id)<public.refund_holds(r.wallet_id)+public.refund_committed(r.wallet_id) then raise exception 'Unsettled costs or funds unavailable' using errcode='22023';end if;
   update public.balance_refunds set status='prepared',prepared_by=actor,assessment=note where id=target;
  elsif p_action='refund_review' then
   if not canreview or r.prepared_by=actor or r.status<>'prepared' or decision is null or decision not in ('approve','reject') then raise exception 'Independent review required' using errcode='42501';end if;
   update public.balance_refunds set status=case when decision='approve' then 'reviewed' else 'rejected' end,reviewed_by=actor,review_note=note where id=target;
  elsif p_action='refund_approve' then
   if not owner or r.status<>'reviewed' then raise exception 'Administrator approval required' using errcode='42501';end if;
   update public.balance_refunds set status='approved',approved_by=actor where id=target;
  elsif p_action='refund_withdraw' then
   if not owner or r.status not in ('prepared','reviewed','approved') or exists(select 1 from public.partner_payments where kind='refund' and target_id=target and status<>'rejected') then raise exception 'Only unpaid refund can be withdrawn by administrator' using errcode='42501';end if;
   update public.balance_refunds set status='cancelled',review_note=note where id=target;
  elsif p_action='refund_reject' then
   if not canprepare or r.status<>'requested' then raise exception 'Rejection unavailable' using errcode='42501';end if;
   update public.balance_refunds set status='rejected',review_note=note where id=target;
  else raise exception 'Unknown refund action' using errcode='22023';end if;result_id:=target;
 elsif p_action='commission_prepare' then
  select * into st from public.monthly_client_statements where id=(p_data->>'statementId')::uuid;
  if not found or not public.has_ops_capability('finance.prepare',st.organization_id) then raise exception 'Forbidden' using errcode='42501';end if;
  perform 1 from public.client_wallets where id=st.wallet_id for update;
  select * into assignment from public.partner_assignments where organization_id=st.organization_id and st.month>=valid_from and (valid_until is null or st.month<valid_until);
  if not found or not exists(select 1 from public.bank_receipts where wallet_id=st.wallet_id and status='credited') then raise exception 'Confirmed assignment and actual receipt required' using errcode='22023';end if;
  if coalesce((select sum(amount_minor) from public.bank_receipts where wallet_id=st.wallet_id and status='credited'),0)-coalesce((select sum(gross_minor) from public.balance_refunds where wallet_id=st.wallet_id and status='paid'),0)<(select coalesce(sum(total_cny_minor),0) from public.monthly_client_statements where wallet_id=st.wallet_id and published_at<=st.published_at) then raise exception 'Published business is not backed by confirmed actual receipts' using errcode='22023';end if;
  if public.partner_org_refund_hold(st.organization_id) then raise exception 'Refund under review; commission paused' using errcode='22023';end if;
  base:=case when assignment.basis='service' then st.service_cny_minor else st.total_cny_minor end;
  amount:=floor((base::numeric*assignment.rate_bps+5000)/10000)::bigint;
  if amount<=0 then raise exception 'No earned commission' using errcode='22023';end if;
  insert into public.partner_commissions(agent_id,assignment_id,organization_id,statement_id,period,kind,base_minor,rate_bps,amount_minor,basis,available_on,evidence,prepared_by) values(assignment.agent_id,assignment.id,st.organization_id,st.id,st.month,'earned',base,assignment.rate_bps,amount,assignment.basis,greatest((st.published_at at time zone 'Asia/Shanghai')::date,st.month)+assignment.wait_days,note,actor) returning id into result_id;
 elsif p_action='commission_adjust' then
  select * into c from public.partner_commissions where id=target;
  if not found or c.kind<>'earned' or c.status<>'approved' or not public.has_ops_capability('finance.prepare',c.organization_id) then raise exception 'Approved commission and preparation access required' using errcode='42501';end if;
  perform pg_advisory_xact_lock(hashtextextended('commission-adjust:'||target::text,0));amount:=(p_data->>'amountMinor')::bigint;
  if amount is null or amount>=0 or -amount>c.amount_minor+coalesce((select sum(amount_minor) from public.partner_commissions where parent_id=c.id and status<>'rejected'),0) then raise exception 'Adjustment exceeds original commission' using errcode='22023';end if;
  insert into public.partner_commissions(agent_id,assignment_id,organization_id,statement_id,parent_id,period,kind,base_minor,rate_bps,amount_minor,basis,available_on,evidence,prepared_by) values(c.agent_id,c.assignment_id,c.organization_id,c.statement_id,c.id,date_trunc('month',now() at time zone 'Asia/Shanghai')::date,'adjustment',0,c.rate_bps,amount,c.basis,(now() at time zone 'Asia/Shanghai')::date,note,actor) returning id into result_id;
 elsif p_action='commission_review' then
  select * into c from public.partner_commissions where id=target for update;
  if not found or not public.has_ops_capability('finance.review',c.organization_id) or c.prepared_by=actor or c.status<>'pending' or decision is null or decision not in ('approve','reject') then raise exception 'Independent review required' using errcode='42501';end if;
  update public.partner_commissions set status=case when decision='approve' then 'approved' else 'rejected' end,reviewed_by=actor,review_note=note where id=target;result_id:=target;
 elsif p_action='settlement_prepare' then
  aid:=(p_data->>'agentId')::uuid;v_period:=(p_data->>'period')::date;
  if not public.has_ops_capability('finance.prepare') or v_period is null or v_period<>date_trunc('month',v_period)::date or v_period>=date_trunc('month',now() at time zone 'Asia/Shanghai')::date then raise exception 'Closed Beijing calendar month required' using errcode='22023';end if;
  perform pg_advisory_xact_lock(hashtextextended('agent-settlement:'||aid::text,0));
  perform 1 from public.partner_commissions where agent_id=aid and status='approved' and settlement_id is null for update;
  if exists(select 1 from public.partner_commissions where agent_id=aid and kind='adjustment' and status='pending') then raise exception 'Pending adjustment must be reviewed first' using errcode='22023';end if;
  select coalesce(sum(x.amount_minor),0) into total from public.partner_commissions x where x.agent_id=aid and x.status='approved' and x.settlement_id is null and x.available_on<=(now() at time zone 'Asia/Shanghai')::date and (x.kind='adjustment' or (x.period<=(p_data->>'period')::date and not public.partner_org_refund_hold(x.organization_id)));
  if total<=0 then raise exception 'No positive eligible settlement; deductions carry forward' using errcode='22023';end if;
  insert into public.partner_settlements(agent_id,period,total_minor,prepared_by) values(aid,v_period,total,actor) returning id into result_id;
  insert into public.partner_settlement_items select result_id,x.id,x.amount_minor from public.partner_commissions x where x.agent_id=aid and x.status='approved' and x.settlement_id is null and x.available_on<=(now() at time zone 'Asia/Shanghai')::date and (x.kind='adjustment' or (x.period<=(p_data->>'period')::date and not public.partner_org_refund_hold(x.organization_id)));
  update public.partner_commissions set settlement_id=result_id where id in(select commission_id from public.partner_settlement_items where settlement_id=result_id);
 elsif p_action='settlement_cancel' then
  select * into b from public.partner_settlements where id=target for update;
  if not found or not owner or b.status not in ('prepared','reviewed','approved') or exists(select 1 from public.partner_payments where kind='commission' and target_id=target and status<>'rejected') then raise exception 'Only unpaid settlement can be withdrawn by administrator' using errcode='42501';end if;
  update public.partner_settlements set status='rejected',review_note=note where id=target;update public.partner_commissions set settlement_id=null where settlement_id=target;result_id:=target;
 elsif p_action in ('settlement_review','settlement_approve') then
  select * into b from public.partner_settlements where id=target for update;
  if not found then raise exception 'Settlement unavailable' using errcode='42501';end if;
  if exists(select 1 from public.partner_settlement_items i join public.partner_commissions x on x.id=i.commission_id where i.settlement_id=b.id and x.kind='earned' and public.partner_org_refund_hold(x.organization_id)) or exists(select 1 from public.partner_commissions x where x.agent_id=b.agent_id and x.kind='adjustment' and x.status<>'rejected' and x.settlement_id is null) then raise exception 'Refund or deduction under review; settlement paused' using errcode='22023';end if;
  if p_action='settlement_review' then
   if not public.has_ops_capability('finance.review') or b.prepared_by=actor or b.status<>'prepared' or decision is null or decision not in ('approve','reject') then raise exception 'Independent review required' using errcode='42501';end if;
   update public.partner_settlements set status=case when decision='approve' then 'reviewed' else 'rejected' end,reviewed_by=actor,review_note=note where id=target;
   if decision='reject' then update public.partner_commissions set settlement_id=null where settlement_id=target;end if;
  else
   if not owner or b.status<>'reviewed' then raise exception 'Administrator approval required' using errcode='42501';end if;
   update public.partner_settlements set status='approved',approved_by=actor where id=target;
  end if;result_id:=target;
 elsif p_action='payment_record' then
  if not public.has_ops_capability('finance.prepare') then raise exception 'Forbidden' using errcode='42501';end if;
  if p_data->>'kind'='refund' then
   select * into r from public.balance_refunds where id=target;perform 1 from public.client_wallets where id=r.wallet_id for update;select * into r from public.balance_refunds where id=target for update;
   if r.id is null or r.status<>'approved' then raise exception 'Approved refund required' using errcode='22023';end if;amount:=r.net_minor;
   update public.balance_refunds set status='payment_pending' where id=target;
  elsif p_data->>'kind'='commission' then
   select * into b from public.partner_settlements where id=target for update;
   if not found or b.status<>'approved' or exists(select 1 from public.partner_settlement_items i join public.partner_commissions x on x.id=i.commission_id where i.settlement_id=b.id and ((x.kind='earned' and public.partner_org_refund_hold(x.organization_id)) or exists(select 1 from public.partner_commissions adj where adj.agent_id=b.agent_id and adj.kind='adjustment' and adj.settlement_id is null and adj.status<>'rejected'))) then raise exception 'Approved unobstructed settlement required' using errcode='22023';end if;
   amount:=b.total_minor;update public.partner_settlements set status='payment_pending' where id=target;
  else raise exception 'Invalid payment kind' using errcode='22023';end if;
  if (p_data->>'amountMinor')::bigint is distinct from amount or (p_data->>'paidOn')::date>(now() at time zone 'Asia/Shanghai')::date then raise exception 'Payment amount/date mismatch' using errcode='22023';end if;
  insert into public.partner_payments(kind,target_id,bank_reference,payee_reference,evidence,amount_minor,paid_on,prepared_by) values(p_data->>'kind',target,btrim(p_data->>'bankReference'),btrim(p_data->>'payeeReference'),note,amount,(p_data->>'paidOn')::date,actor) returning id into result_id;
 elsif p_action='payment_verify' then
  select * into pay from public.partner_payments where id=target;
  if pay.kind='refund' then select * into r from public.balance_refunds where id=pay.target_id;perform 1 from public.client_wallets where id=r.wallet_id for update;end if;
  select * into pay from public.partner_payments where id=target for update;
  if not found or not public.has_ops_capability('finance.review') or pay.prepared_by=actor or pay.status<>'pending' or decision is null or decision not in ('approve','reject') then raise exception 'Independent payment verification required' using errcode='42501';end if;
  if pay.kind='commission' then
   perform 1 from public.partner_settlements where id=pay.target_id for update;
   update public.partner_settlements set status=case when decision='approve' then 'paid' else 'approved' end,paid_at=case when decision='approve' then now() end where id=pay.target_id and status='payment_pending';
  else
   select * into r from public.balance_refunds where id=pay.target_id for update;
   if r.status<>'payment_pending' then raise exception 'Refund state changed' using errcode='40001';end if;
   update public.balance_refunds set status=case when decision='approve' then 'paid' else 'approved' end,paid_at=case when decision='approve' then now() end where id=r.id;
   if decision='approve' then
    insert into public.wallet_entries(wallet_id,organization_id,currency,kind,amount_minor,description,source_reference) values(r.wallet_id,r.organization_id,'CNY','refund',-r.net_minor,'客户余额退款','balance-refund:'||r.id::text);
    if r.fee_minor>0 then insert into public.wallet_entries(wallet_id,organization_id,currency,kind,amount_minor,description,source_reference) values(r.wallet_id,r.organization_id,'CNY','service_fee',-r.fee_minor,'约定退款手续费','balance-refund:'||r.id::text);end if;
   end if;
  end if;
  update public.partner_payments set status=case when decision='approve' then 'verified' else 'rejected' end,verified_by=actor,review_note=note where id=target;result_id:=target;
 else raise exception 'Unknown action' using errcode='22023';end if;
 output:=jsonb_build_object('id',result_id,'action',p_action);
 insert into public.partner_actions values(actor,p_request,jsonb_build_object('action',p_action,'data',p_data),output,now());
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(actor,'partner_finance',result_id,'INSERT',jsonb_build_object('action',p_action,'request_id',p_request));return output;
end $$;
create or replace function public.read_refund_workspace() returns jsonb language plpgsql security definer set search_path='' as $$
declare staff boolean:=public.has_ops_capability('finance.read');owner boolean:=public.has_staff_access(array['admin']::text[]);begin
 if coalesce(auth.jwt()->>'aal','')<>'aal2' and not public.has_live_client_access((public.require_live_account(true)).organization_id) then raise exception 'Verification required' using errcode='42501';end if;
 if not staff and not exists(select 1 from public.client_wallets where public.has_finance_access(organization_id)) then raise exception 'Client financial access required' using errcode='42501';end if;
 return jsonb_build_object('staff',staff,'owner',owner,
 'wallets',(select coalesce(jsonb_agg(t),'[]') from (select w.id,w.organization_id,o.name,w.currency,public.has_finance_access(w.organization_id,true) can_request,coalesce((select sum(amount_minor)::text from public.wallet_entries where wallet_id=w.id),'0') balance_minor,public.refund_holds(w.id)::text held_minor,public.refund_available(w.id)::text available_minor,(select jsonb_build_object('id',p.id,'mode',p.mode,'value',p.value,'agreement',p.agreement) from public.refund_policies p where p.wallet_id=w.id and p.active) policy from public.client_wallets w join public.organizations o on o.id=w.organization_id where w.currency='CNY' and (staff or public.has_finance_access(w.organization_id)) order by o.name limit 500)t),
 'refunds',(select coalesce(jsonb_agg(t),'[]') from (select r.id,r.wallet_id,r.organization_id,o.name company,r.gross_minor::text,r.fee_minor::text,r.net_minor::text,r.policy_snapshot,r.reason,r.status,r.review_note,case when staff then r.assessment end assessment,r.prepared_by=auth.uid() prepared_by_me,r.requested_by=auth.uid() requested_by_me,r.created_at,r.paid_at from public.balance_refunds r join public.organizations o on o.id=r.organization_id where staff or public.has_finance_access(r.organization_id) order by r.created_at desc limit 200)t),
 'payments',(select coalesce(jsonb_agg(t),'[]') from (select x.id,x.kind,x.target_id,x.amount_minor::text,x.paid_on,x.status,x.prepared_by=auth.uid() prepared_by_me,case when staff then x.bank_reference end bank_reference,case when staff then x.payee_reference end payee_reference,case when staff then x.evidence end evidence from public.partner_payments x join public.balance_refunds r on r.id=x.target_id and x.kind='refund' where staff or public.has_finance_access(r.organization_id) order by x.created_at desc limit 200)t));
end $$;
notify pgrst, 'reload schema';
-- END 043_client_password_login.sql

-- START 044_partner_lead_review_note.sql
-- Fix ambiguous lead review note; retain auth, financial guards and idempotency.

create or replace function public.partner_finance_action(p_action text,p_request uuid,p_data jsonb) returns jsonb language plpgsql security definer set search_path='' as $$
declare actor uuid:=auth.uid();owner boolean:=public.has_staff_access(array['admin']::text[]);aid uuid;org uuid;target uuid;result_id uuid;prior public.partner_actions%rowtype;
 a public.partner_agents%rowtype;r public.balance_refunds%rowtype;pol public.refund_policies%rowtype;w public.client_wallets%rowtype;c public.partner_commissions%rowtype;b public.partner_settlements%rowtype;pay public.partner_payments%rowtype;
 st public.monthly_client_statements%rowtype;assignment public.partner_assignments%rowtype;u jsonb;amount bigint;fee bigint;base bigint;total bigint;v_period date;note text:=btrim(p_data->>'note');decision text:=p_data->>'decision';canprepare boolean;canreview boolean;output jsonb;
begin
 if actor is null or (coalesce(auth.jwt()->>'aal','')<>'aal2' and not ((p_action='lead_submit' and exists(select 1 from public.partner_agents where user_id=actor)) or (p_action in ('refund_request','refund_cancel') and exists(select 1 from public.live_access_accounts where user_id=actor and role='client')))) then raise exception 'Verification required' using errcode='42501';end if;
 if p_request is null or jsonb_typeof(p_data)<>'object' then raise exception 'Invalid command' using errcode='22023';end if;
 -- Refresh authorization even on an idempotent retry.
 if exists(select 1 from public.partner_agents where user_id=actor) then a:=public.require_partner_agent(true);
 elsif exists(select 1 from public.live_access_accounts where user_id=actor) then perform public.require_live_account(true);
 elsif not public.has_ops_capability('finance.read') and not exists(select 1 from public.finance_access f join public.memberships m using(organization_id,user_id) where f.user_id=actor and f.role='manager') then raise exception 'Forbidden' using errcode='42501';end if;
 perform pg_advisory_xact_lock(hashtextextended('partner-action:'||actor::text||p_request::text,0));
 select * into prior from public.partner_actions where actor_id=actor and request_id=p_request;
 if found then if prior.input<>jsonb_build_object('action',p_action,'data',p_data) then raise exception 'Request conflict' using errcode='40001';end if;return prior.result;end if;
 if note is null or char_length(note) not between 3 and 1000 then raise exception 'Explanation required' using errcode='22023';end if;
 target:=nullif(p_data->>'id','')::uuid;
 if p_action='agent_save' then
  if not owner then raise exception 'Forbidden' using errcode='42501';end if;
  aid:=(p_data->>'userId')::uuid;perform pg_advisory_xact_lock(hashtextextended('live-access:'||aid::text,0));
  select to_jsonb(x) into u from auth.users x where x.id=aid;
  if aid=actor or lower(u->>'email') is distinct from lower(btrim(p_data->>'email')) or nullif(u->>'email_confirmed_at','') is null or nullif(u->>'deleted_at','') is not null or exists(select 1 from public.staff_members where user_id=aid) or exists(select 1 from public.memberships where user_id=aid) or exists(select 1 from public.live_access_accounts where user_id=aid) then raise exception 'Verified dedicated agent identity required' using errcode='22023';end if;
  if char_length(btrim(p_data->>'label')) not between 3 and 80 then raise exception 'Agent name required' using errcode='22023';end if;
  select * into a from public.partner_agents where user_id=aid for update;
  if found then
   if a.revision is distinct from (p_data->>'revision')::int or a.expected_email<>lower(btrim(p_data->>'email')) then raise exception 'Stale agent revision' using errcode='40001';end if;
   update public.partner_agents set label=btrim(p_data->>'label'),active=(p_data->>'active')::boolean,agreement=note,revision=revision+1,session_after=clock_timestamp() where id=a.id returning id into result_id;
  else
   if (p_data->>'revision')::int is distinct from 0 then raise exception 'Stale agent revision' using errcode='40001';end if;
   insert into public.partner_agents(user_id,label,expected_email,agreement,created_by) values(aid,btrim(p_data->>'label'),lower(btrim(p_data->>'email')),note,actor) returning id into result_id;
  end if;
 elsif p_action='lead_submit' then
  a:=public.require_partner_agent(true);perform 1 from public.partner_agents where id=a.id for update;if (select count(*) from public.partner_leads where agent_id=a.id and status='pending')>=50 then raise exception 'Pending lead limit reached' using errcode='54000';end if;insert into public.partner_leads(agent_id,company,note) values(a.id,btrim(p_data->>'company'),note) returning id into result_id;
 elsif p_action='lead_review' then
  if not owner or decision not in ('confirmed','rejected') then raise exception 'Forbidden' using errcode='42501';end if;
  update public.partner_leads set status=decision,review_note=btrim(p_data->>'note'),organization_id=case when decision='confirmed' then (p_data->>'organizationId')::uuid else null end where id=target and status='pending' returning id into result_id;
  if result_id is null then raise exception 'Lead state changed' using errcode='40001';end if;
 elsif p_action='assignment_save' then
  if not owner then raise exception 'Forbidden' using errcode='42501';end if;
  org:=(p_data->>'organizationId')::uuid;aid:=(p_data->>'agentId')::uuid;v_period:=(p_data->>'from')::date;
  perform pg_advisory_xact_lock(hashtextextended('agent-assignment:'||org::text,0));
  if exists(select 1 from public.partner_assignments where organization_id=org and daterange(valid_from,valid_until,'[)') && daterange(v_period,nullif(p_data->>'until','')::date,'[)')) then raise exception 'Customer already assigned for this period' using errcode='23505';end if;
  insert into public.partner_assignments(agent_id,organization_id,valid_from,valid_until,rate_bps,basis,wait_days,evidence,created_by) values(aid,org,v_period,nullif(p_data->>'until','')::date,(p_data->>'rateBps')::int,p_data->>'basis',(p_data->>'waitDays')::int,note,actor) returning id into result_id;
 elsif p_action='assignment_end' then
  if not owner then raise exception 'Forbidden' using errcode='42501';end if;
  select * into assignment from public.partner_assignments where id=target for update;
  if not found or assignment.valid_until is not null or (p_data->>'until')::date<=greatest(assignment.valid_from,(now() at time zone 'Asia/Shanghai')::date) then raise exception 'Assignment closure must be a future date' using errcode='22023';end if;
  perform pg_advisory_xact_lock(hashtextextended('agent-assignment:'||assignment.organization_id::text,0));
  update public.partner_assignments set valid_until=(p_data->>'until')::date where id=target;result_id:=target;
 elsif p_action='refund_policy' then
  if not owner then raise exception 'Forbidden' using errcode='42501';end if;
  perform 1 from public.client_wallets where id=(p_data->>'walletId')::uuid and currency='CNY' for update;if not found then raise exception 'CNY wallet required' using errcode='22023';end if;
  update public.refund_policies set active=false where wallet_id=(p_data->>'walletId')::uuid and active;
  insert into public.refund_policies(wallet_id,mode,value,agreement,created_by) values((p_data->>'walletId')::uuid,p_data->>'mode',(p_data->>'value')::int,note,actor) returning id into result_id;
 elsif p_action='refund_request' then
  select * into w from public.client_wallets where id=(p_data->>'walletId')::uuid and currency='CNY' for update;
  if not found or not public.has_finance_access(w.organization_id,true) or exists(select 1 from public.staff_members where user_id=actor) then raise exception 'Client refund access required' using errcode='42501';end if;
  select * into pol from public.refund_policies where id=(p_data->>'policyId')::uuid and wallet_id=w.id and active;
  if not found then raise exception 'Refund agreement changed' using errcode='40001';end if;
  if (select count(*) from public.balance_refunds where wallet_id=w.id and status not in ('paid','rejected','cancelled'))>=10 then raise exception 'Too many pending refunds' using errcode='54000';end if;
  amount:=(p_data->>'amountMinor')::bigint;
  if amount is null or amount<=0 or amount>public.refund_available(w.id) or p_data->>'accepted' is distinct from 'true' then raise exception 'Insufficient refundable balance or consent missing' using errcode='22023';end if;
  fee:=case when pol.mode='fixed' then pol.value else floor((amount::numeric*pol.value+5000)/10000)::bigint end;
  if fee>=amount then raise exception 'Refund net amount must be positive' using errcode='22023';end if;
  insert into public.balance_refunds(wallet_id,organization_id,policy_id,gross_minor,fee_minor,net_minor,policy_snapshot,reason,requested_by) values(w.id,w.organization_id,pol.id,amount,fee,amount-fee,jsonb_build_object('mode',pol.mode,'value',pol.value,'agreement',pol.agreement),note,actor) returning id into result_id;
 elsif p_action like 'refund_%' then
  select * into r from public.balance_refunds where id=target;
  if not found then raise exception 'Refund unavailable' using errcode='42501';end if;
  perform 1 from public.client_wallets where id=r.wallet_id for update;
  select * into r from public.balance_refunds where id=target for update;
  canprepare:=public.has_ops_capability('finance.prepare',r.organization_id);canreview:=public.has_ops_capability('finance.review',r.organization_id);
  if p_action='refund_cancel' then
   if r.requested_by<>actor or not public.has_finance_access(r.organization_id,true) or r.status<>'requested' then raise exception 'Cannot cancel refund' using errcode='42501';end if;
   update public.balance_refunds set status='cancelled',review_note=note where id=target;
  elsif p_action='refund_prepare' then
   if not canprepare or r.status<>'requested' then raise exception 'Preparation unavailable' using errcode='42501';end if;
   if (select coalesce(sum(amount_minor),0) from public.wallet_entries where wallet_id=r.wallet_id)<public.refund_holds(r.wallet_id)+public.refund_committed(r.wallet_id) then raise exception 'Unsettled costs or funds unavailable' using errcode='22023';end if;
   update public.balance_refunds set status='prepared',prepared_by=actor,assessment=note where id=target;
  elsif p_action='refund_review' then
   if not canreview or r.prepared_by=actor or r.status<>'prepared' or decision is null or decision not in ('approve','reject') then raise exception 'Independent review required' using errcode='42501';end if;
   update public.balance_refunds set status=case when decision='approve' then 'reviewed' else 'rejected' end,reviewed_by=actor,review_note=note where id=target;
  elsif p_action='refund_approve' then
   if not owner or r.status<>'reviewed' then raise exception 'Administrator approval required' using errcode='42501';end if;
   update public.balance_refunds set status='approved',approved_by=actor where id=target;
  elsif p_action='refund_withdraw' then
   if not owner or r.status not in ('prepared','reviewed','approved') or exists(select 1 from public.partner_payments where kind='refund' and target_id=target and status<>'rejected') then raise exception 'Only unpaid refund can be withdrawn by administrator' using errcode='42501';end if;
   update public.balance_refunds set status='cancelled',review_note=note where id=target;
  elsif p_action='refund_reject' then
   if not canprepare or r.status<>'requested' then raise exception 'Rejection unavailable' using errcode='42501';end if;
   update public.balance_refunds set status='rejected',review_note=note where id=target;
  else raise exception 'Unknown refund action' using errcode='22023';end if;result_id:=target;
 elsif p_action='commission_prepare' then
  select * into st from public.monthly_client_statements where id=(p_data->>'statementId')::uuid;
  if not found or not public.has_ops_capability('finance.prepare',st.organization_id) then raise exception 'Forbidden' using errcode='42501';end if;
  perform 1 from public.client_wallets where id=st.wallet_id for update;
  select * into assignment from public.partner_assignments where organization_id=st.organization_id and st.month>=valid_from and (valid_until is null or st.month<valid_until);
  if not found or not exists(select 1 from public.bank_receipts where wallet_id=st.wallet_id and status='credited') then raise exception 'Confirmed assignment and actual receipt required' using errcode='22023';end if;
  if coalesce((select sum(amount_minor) from public.bank_receipts where wallet_id=st.wallet_id and status='credited'),0)-coalesce((select sum(gross_minor) from public.balance_refunds where wallet_id=st.wallet_id and status='paid'),0)<(select coalesce(sum(total_cny_minor),0) from public.monthly_client_statements where wallet_id=st.wallet_id and published_at<=st.published_at) then raise exception 'Published business is not backed by confirmed actual receipts' using errcode='22023';end if;
  if public.partner_org_refund_hold(st.organization_id) then raise exception 'Refund under review; commission paused' using errcode='22023';end if;
  base:=case when assignment.basis='service' then st.service_cny_minor else st.total_cny_minor end;
  amount:=floor((base::numeric*assignment.rate_bps+5000)/10000)::bigint;
  if amount<=0 then raise exception 'No earned commission' using errcode='22023';end if;
  insert into public.partner_commissions(agent_id,assignment_id,organization_id,statement_id,period,kind,base_minor,rate_bps,amount_minor,basis,available_on,evidence,prepared_by) values(assignment.agent_id,assignment.id,st.organization_id,st.id,st.month,'earned',base,assignment.rate_bps,amount,assignment.basis,greatest((st.published_at at time zone 'Asia/Shanghai')::date,st.month)+assignment.wait_days,note,actor) returning id into result_id;
 elsif p_action='commission_adjust' then
  select * into c from public.partner_commissions where id=target;
  if not found or c.kind<>'earned' or c.status<>'approved' or not public.has_ops_capability('finance.prepare',c.organization_id) then raise exception 'Approved commission and preparation access required' using errcode='42501';end if;
  perform pg_advisory_xact_lock(hashtextextended('commission-adjust:'||target::text,0));amount:=(p_data->>'amountMinor')::bigint;
  if amount is null or amount>=0 or -amount>c.amount_minor+coalesce((select sum(amount_minor) from public.partner_commissions where parent_id=c.id and status<>'rejected'),0) then raise exception 'Adjustment exceeds original commission' using errcode='22023';end if;
  insert into public.partner_commissions(agent_id,assignment_id,organization_id,statement_id,parent_id,period,kind,base_minor,rate_bps,amount_minor,basis,available_on,evidence,prepared_by) values(c.agent_id,c.assignment_id,c.organization_id,c.statement_id,c.id,date_trunc('month',now() at time zone 'Asia/Shanghai')::date,'adjustment',0,c.rate_bps,amount,c.basis,(now() at time zone 'Asia/Shanghai')::date,note,actor) returning id into result_id;
 elsif p_action='commission_review' then
  select * into c from public.partner_commissions where id=target for update;
  if not found or not public.has_ops_capability('finance.review',c.organization_id) or c.prepared_by=actor or c.status<>'pending' or decision is null or decision not in ('approve','reject') then raise exception 'Independent review required' using errcode='42501';end if;
  update public.partner_commissions set status=case when decision='approve' then 'approved' else 'rejected' end,reviewed_by=actor,review_note=note where id=target;result_id:=target;
 elsif p_action='settlement_prepare' then
  aid:=(p_data->>'agentId')::uuid;v_period:=(p_data->>'period')::date;
  if not public.has_ops_capability('finance.prepare') or v_period is null or v_period<>date_trunc('month',v_period)::date or v_period>=date_trunc('month',now() at time zone 'Asia/Shanghai')::date then raise exception 'Closed Beijing calendar month required' using errcode='22023';end if;
  perform pg_advisory_xact_lock(hashtextextended('agent-settlement:'||aid::text,0));
  perform 1 from public.partner_commissions where agent_id=aid and status='approved' and settlement_id is null for update;
  if exists(select 1 from public.partner_commissions where agent_id=aid and kind='adjustment' and status='pending') then raise exception 'Pending adjustment must be reviewed first' using errcode='22023';end if;
  select coalesce(sum(x.amount_minor),0) into total from public.partner_commissions x where x.agent_id=aid and x.status='approved' and x.settlement_id is null and x.available_on<=(now() at time zone 'Asia/Shanghai')::date and (x.kind='adjustment' or (x.period<=(p_data->>'period')::date and not public.partner_org_refund_hold(x.organization_id)));
  if total<=0 then raise exception 'No positive eligible settlement; deductions carry forward' using errcode='22023';end if;
  insert into public.partner_settlements(agent_id,period,total_minor,prepared_by) values(aid,v_period,total,actor) returning id into result_id;
  insert into public.partner_settlement_items select result_id,x.id,x.amount_minor from public.partner_commissions x where x.agent_id=aid and x.status='approved' and x.settlement_id is null and x.available_on<=(now() at time zone 'Asia/Shanghai')::date and (x.kind='adjustment' or (x.period<=(p_data->>'period')::date and not public.partner_org_refund_hold(x.organization_id)));
  update public.partner_commissions set settlement_id=result_id where id in(select commission_id from public.partner_settlement_items where settlement_id=result_id);
 elsif p_action='settlement_cancel' then
  select * into b from public.partner_settlements where id=target for update;
  if not found or not owner or b.status not in ('prepared','reviewed','approved') or exists(select 1 from public.partner_payments where kind='commission' and target_id=target and status<>'rejected') then raise exception 'Only unpaid settlement can be withdrawn by administrator' using errcode='42501';end if;
  update public.partner_settlements set status='rejected',review_note=note where id=target;update public.partner_commissions set settlement_id=null where settlement_id=target;result_id:=target;
 elsif p_action in ('settlement_review','settlement_approve') then
  select * into b from public.partner_settlements where id=target for update;
  if not found then raise exception 'Settlement unavailable' using errcode='42501';end if;
  if exists(select 1 from public.partner_settlement_items i join public.partner_commissions x on x.id=i.commission_id where i.settlement_id=b.id and x.kind='earned' and public.partner_org_refund_hold(x.organization_id)) or exists(select 1 from public.partner_commissions x where x.agent_id=b.agent_id and x.kind='adjustment' and x.status<>'rejected' and x.settlement_id is null) then raise exception 'Refund or deduction under review; settlement paused' using errcode='22023';end if;
  if p_action='settlement_review' then
   if not public.has_ops_capability('finance.review') or b.prepared_by=actor or b.status<>'prepared' or decision is null or decision not in ('approve','reject') then raise exception 'Independent review required' using errcode='42501';end if;
   update public.partner_settlements set status=case when decision='approve' then 'reviewed' else 'rejected' end,reviewed_by=actor,review_note=note where id=target;
   if decision='reject' then update public.partner_commissions set settlement_id=null where settlement_id=target;end if;
  else
   if not owner or b.status<>'reviewed' then raise exception 'Administrator approval required' using errcode='42501';end if;
   update public.partner_settlements set status='approved',approved_by=actor where id=target;
  end if;result_id:=target;
 elsif p_action='payment_record' then
  if not public.has_ops_capability('finance.prepare') then raise exception 'Forbidden' using errcode='42501';end if;
  if p_data->>'kind'='refund' then
   select * into r from public.balance_refunds where id=target;perform 1 from public.client_wallets where id=r.wallet_id for update;select * into r from public.balance_refunds where id=target for update;
   if r.id is null or r.status<>'approved' then raise exception 'Approved refund required' using errcode='22023';end if;amount:=r.net_minor;
   update public.balance_refunds set status='payment_pending' where id=target;
  elsif p_data->>'kind'='commission' then
   select * into b from public.partner_settlements where id=target for update;
   if not found or b.status<>'approved' or exists(select 1 from public.partner_settlement_items i join public.partner_commissions x on x.id=i.commission_id where i.settlement_id=b.id and ((x.kind='earned' and public.partner_org_refund_hold(x.organization_id)) or exists(select 1 from public.partner_commissions adj where adj.agent_id=b.agent_id and adj.kind='adjustment' and adj.settlement_id is null and adj.status<>'rejected'))) then raise exception 'Approved unobstructed settlement required' using errcode='22023';end if;
   amount:=b.total_minor;update public.partner_settlements set status='payment_pending' where id=target;
  else raise exception 'Invalid payment kind' using errcode='22023';end if;
  if (p_data->>'amountMinor')::bigint is distinct from amount or (p_data->>'paidOn')::date>(now() at time zone 'Asia/Shanghai')::date then raise exception 'Payment amount/date mismatch' using errcode='22023';end if;
  insert into public.partner_payments(kind,target_id,bank_reference,payee_reference,evidence,amount_minor,paid_on,prepared_by) values(p_data->>'kind',target,btrim(p_data->>'bankReference'),btrim(p_data->>'payeeReference'),note,amount,(p_data->>'paidOn')::date,actor) returning id into result_id;
 elsif p_action='payment_verify' then
  select * into pay from public.partner_payments where id=target;
  if pay.kind='refund' then select * into r from public.balance_refunds where id=pay.target_id;perform 1 from public.client_wallets where id=r.wallet_id for update;end if;
  select * into pay from public.partner_payments where id=target for update;
  if not found or not public.has_ops_capability('finance.review') or pay.prepared_by=actor or pay.status<>'pending' or decision is null or decision not in ('approve','reject') then raise exception 'Independent payment verification required' using errcode='42501';end if;
  if pay.kind='commission' then
   perform 1 from public.partner_settlements where id=pay.target_id for update;
   update public.partner_settlements set status=case when decision='approve' then 'paid' else 'approved' end,paid_at=case when decision='approve' then now() end where id=pay.target_id and status='payment_pending';
  else
   select * into r from public.balance_refunds where id=pay.target_id for update;
   if r.status<>'payment_pending' then raise exception 'Refund state changed' using errcode='40001';end if;
   update public.balance_refunds set status=case when decision='approve' then 'paid' else 'approved' end,paid_at=case when decision='approve' then now() end where id=r.id;
   if decision='approve' then
    insert into public.wallet_entries(wallet_id,organization_id,currency,kind,amount_minor,description,source_reference) values(r.wallet_id,r.organization_id,'CNY','refund',-r.net_minor,'客户余额退款','balance-refund:'||r.id::text);
    if r.fee_minor>0 then insert into public.wallet_entries(wallet_id,organization_id,currency,kind,amount_minor,description,source_reference) values(r.wallet_id,r.organization_id,'CNY','service_fee',-r.fee_minor,'约定退款手续费','balance-refund:'||r.id::text);end if;
   end if;
  end if;
  update public.partner_payments set status=case when decision='approve' then 'verified' else 'rejected' end,verified_by=actor,review_note=note where id=target;result_id:=target;
 else raise exception 'Unknown action' using errcode='22023';end if;
 output:=jsonb_build_object('id',result_id,'action',p_action);
 insert into public.partner_actions values(actor,p_request,jsonb_build_object('action',p_action,'data',p_data),output,now());
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(actor,'partner_finance',result_id,'INSERT',jsonb_build_object('action',p_action,'request_id',p_request));return output;
end $$;
notify pgrst, 'reload schema';
-- END 044_partner_lead_review_note.sql

-- START 045_home_attention.sql
-- Read-only role-scoped home reminders. No notifications, writes or permission grants.

create function public.get_home_attention() returns jsonb language plpgsql stable security definer set search_path='' as $$
declare account public.live_access_accounts%rowtype;agent public.partner_agents%rowtype;staff boolean;owner boolean;prep boolean;reviewer boolean;result jsonb;
begin
 staff:=public.has_ops_capability('finance.read') or public.has_ops_capability('support.handle') or public.has_ops_capability('source.submit');
 owner:=public.has_staff_access(array['admin']::text[]);
 if staff or owner then
 prep:=public.has_ops_capability('finance.prepare');reviewer:=public.has_ops_capability('finance.review');
 with tasks as (
 select 'statement_review' key,case when reviewer and d.prepared_by<>auth.uid() then 'action' else 'waiting' end bucket,d.organization_id org,d.prepared_at since
 from public.monthly_settlement_drafts d left join public.monthly_settlement_reviews r on r.draft_id=d.id
 where public.has_ops_capability('finance.read',d.organization_id) and r.draft_id is null and not exists(select 1 from public.monthly_client_statements s where s.binding_id=d.binding_id and s.month=d.month) and not exists(select 1 from public.monthly_settlement_drafts newer where newer.binding_id=d.binding_id and newer.month=d.month and newer.prepared_at>d.prepared_at)
 union all select case when r.decision='rejected' then 'statement_returned' else 'statement_publish' end,case when r.decision='rejected' and prep or r.decision='approved' and owner then 'action' else 'waiting' end,d.organization_id,r.reviewed_at
 from public.monthly_settlement_drafts d join public.monthly_settlement_reviews r on r.draft_id=d.id where public.has_ops_capability('finance.read',d.organization_id) and not exists(select 1 from public.monthly_client_statements s where s.binding_id=d.binding_id and s.month=d.month) and not exists(select 1 from public.monthly_settlement_drafts newer where newer.binding_id=d.binding_id and newer.month=d.month and newer.prepared_at>d.prepared_at)
 union all select 'receipt_review',case when reviewer and prepared_by<>auth.uid() then 'action' else 'waiting' end,organization_id,prepared_at from public.bank_receipts where status='pending' and public.has_ops_capability('finance.read',organization_id)
 union all select 'topup_check',case when prep then 'action' else 'waiting' end,t.organization_id,t.created_at from public.client_topups t where t.status='pending' and public.has_ops_capability('finance.read',t.organization_id) and not exists(select 1 from public.bank_receipts b where b.topup_id=t.id and b.status<>'rejected')
 union all select 'inquiry_followup','action',null::uuid,created_at from public.inquiries where status='new' and public.has_staff_access()
 union all select 'lead_review','action',null::uuid,created_at from public.partner_leads where status='pending' and owner
 union all select 'commission_review',case when reviewer and prepared_by<>auth.uid() then 'action' else 'waiting' end,organization_id,created_at from public.partner_commissions where status='pending' and public.has_ops_capability('finance.read',organization_id)
 union all select 'settlement_'||status,case when status='prepared' and reviewer and prepared_by<>auth.uid() or status='reviewed' and owner or status='approved' and prep then 'action' else 'waiting' end,null::uuid,created_at from public.partner_settlements where status in ('prepared','reviewed','approved','payment_pending') and public.has_ops_capability('finance.read')
 union all select 'refund_'||status,case when status='requested' and prep or status='prepared' and reviewer and prepared_by<>auth.uid() or status='reviewed' and owner or status='approved' and prep then 'action' else 'waiting' end,organization_id,created_at from public.balance_refunds where status in ('requested','prepared','reviewed','approved','payment_pending') and public.has_ops_capability('finance.read',organization_id)
 union all select 'payment_'||kind,case when reviewer and prepared_by<>auth.uid() then 'action' else 'waiting' end,null::uuid,created_at from public.partner_payments where status='pending' and public.has_ops_capability('finance.read')
 union all select 'service_followup','action',organization_id,updated_at from public.service_requests where status<>'resolved' and public.can_read_service_request(organization_id,category)
 union all select case when s.check_status='difference' then 'source_difference' else 'monthclose_check' end,case when s.check_status='difference' then 'attention' when prep then 'action' else 'waiting' end,b.organization_id,h.shared_at from public.ads_source_handoffs h join public.ads_reporting_bindings b on b.id=h.binding_id join public.ads_reporting_snapshots s on s.id=h.snapshot_id where b.active and public.has_ops_capability('finance.read',b.organization_id) and s.until<(date_trunc('month',now() at time zone 'Asia/Shanghai'))::date and not exists(select 1 from public.monthly_settlement_drafts d where d.binding_id=b.id and d.month=date_trunc('month',s.since)::date) and not exists(select 1 from public.ads_source_handoffs newer join public.ads_reporting_snapshots sn on sn.id=newer.snapshot_id where newer.binding_id=b.id and date_trunc('month',sn.since)=date_trunc('month',s.since) and newer.shared_at>h.shared_at)
 union all select 'manual_review',case when reviewer and r.prepared_by<>auth.uid() then 'action' else 'waiting' end,p.organization_id,r.prepared_at from public.ops_reconciliations r join public.ops_source_packets p on p.id=r.packet_id where r.status='pending' and public.has_ops_capability('finance.read',p.organization_id) and p.status<>'superseded'
 union all select 'source_check',case when prep then 'action' else 'waiting' end,organization_id,submitted_at from public.ops_source_packets where status='submitted' and public.has_ops_capability('finance.read',organization_id)
 union all select 'source_correction','attention',organization_id,submitted_at from public.ops_source_packets where status='needs_correction' and public.has_ops_capability('source.submit',organization_id)
 ), grouped as (select key,bucket,org,count(*)::integer count,min(since) oldest from tasks group by key,bucket,org)
 select jsonb_build_object('role','staff','totalGroups',(select count(*) from grouped),'items',coalesce((select jsonb_agg(v) from (select g.*,o.name company from grouped g left join public.organizations o on o.id=g.org order by case bucket when 'attention' then 0 when 'action' then 1 else 2 end,oldest,key,org limit 200)v),'[]'::jsonb)) into result;
 elsif exists(select 1 from public.partner_agents where user_id=auth.uid()) then
 agent:=public.require_partner_agent(false);
 with tasks as (
 select 'lead_pending' key,'waiting' bucket,created_at since from public.partner_leads where agent_id=agent.id and status='pending'
 union all select 'commission_pending','waiting',created_at from public.partner_commissions where agent_id=agent.id and status='pending'
 union all select 'commission_hold','attention',created_at from public.partner_commissions where agent_id=agent.id and status='approved' and settlement_id is null and public.partner_org_refund_hold(organization_id)
 union all select 'commission_wait','waiting',created_at from public.partner_commissions where agent_id=agent.id and status='approved' and kind='earned' and settlement_id is null and available_on>(now() at time zone 'Asia/Shanghai')::date and not public.partner_org_refund_hold(organization_id)
 union all select 'commission_ready','waiting',created_at from public.partner_commissions where agent_id=agent.id and status='approved' and kind='earned' and settlement_id is null and available_on<=(now() at time zone 'Asia/Shanghai')::date and not public.partner_org_refund_hold(organization_id)
 union all select 'agent_settlement','waiting',created_at from public.partner_settlements where agent_id=agent.id and status in ('prepared','reviewed','approved','payment_pending')
 ), grouped as (select key,bucket,count(*)::integer count,min(since) oldest from tasks group by key,bucket)
 select jsonb_build_object('role','agent','totalGroups',(select count(*) from grouped),'items',coalesce((select jsonb_agg(g) from grouped g),'[]'::jsonb)) into result;
 else
 account:=public.require_live_account(false);if account.role<>'client' then raise exception 'Client, agent or operating account required' using errcode='42501';end if;
 with tasks as (
 select 'statement_unread' key,'action' bucket,s.published_at since from public.monthly_client_statements s where s.organization_id=account.organization_id and not exists(select 1 from public.client_statement_read_receipts r where r.statement_id=s.id and r.user_id=auth.uid())
 union all select 'client_service',case when (select m.author_role from public.service_request_messages m where m.request_id=r.id order by m.created_at desc,m.id desc limit 1)='staff' then 'action' else 'waiting' end,updated_at from public.service_requests r where organization_id=account.organization_id and status<>'resolved'
 union all select 'client_topup','waiting',created_at from public.client_topups where organization_id=account.organization_id and status='pending'
 union all select 'client_refund','waiting',created_at from public.balance_refunds where organization_id=account.organization_id and status not in ('paid','rejected','cancelled')
 ), grouped as (select key,bucket,count(*)::integer count,min(since) oldest from tasks group by key,bucket)
 select jsonb_build_object('role','client','totalGroups',(select count(*) from grouped),'items',coalesce((select jsonb_agg(g) from grouped g),'[]'::jsonb)) into result;
 end if;
 return result;
end $$;
revoke all on function public.get_home_attention() from public,anon;
grant execute on function public.get_home_attention() to authenticated;
-- END 045_home_attention.sql

-- START 046_admin_account_credentials.sql
-- Administrator credential maintenance. No accounts, passwords, grants or financial records seeded.

create table public.account_credential_state(
 user_id uuid primary key references auth.users(id),session_after timestamptz not null default clock_timestamp(),
 locked boolean not null default false,operation_id uuid,revision integer not null default 0
);
create table public.account_credential_operations(
 id uuid primary key,actor_id uuid not null references auth.users(id),target_id uuid not null references auth.users(id),
 action text not null check(action in ('password','email')),old_email text not null,new_email text,
 status text not null default 'pending' check(status in ('pending','succeeded','failed','uncertain','reconciled')),
 reason text not null check(char_length(btrim(reason)) between 3 and 1000),started_at timestamptz not null default clock_timestamp(),finished_by uuid references auth.users(id),finished_at timestamptz
);
alter table public.account_credential_state enable row level security;
alter table public.account_credential_operations enable row level security;
revoke all on public.account_credential_state,public.account_credential_operations from public,anon,authenticated;
grant select on public.account_credential_operations to authenticated;
-- Accounts without maintenance history retain their existing session rules.
create function public.account_credential_session_valid() returns boolean language plpgsql stable security definer set search_path='' as $$
declare s public.account_credential_state%rowtype;sid uuid;started timestamptz;
begin
 select * into s from public.account_credential_state where user_id=auth.uid();if not found then return true;end if;
 if s.locked then return false;end if;
 begin sid:=(auth.jwt()->>'session_id')::uuid;exception when others then return false;end;
 select created_at into started from auth.sessions where id=sid and user_id=auth.uid();
 return coalesce(started>=s.session_after,false);
end $$;
revoke all on function public.account_credential_session_valid() from public,anon;
grant execute on function public.account_credential_session_valid() to authenticated;

create or replace function public.has_staff_access(p_roles text[] default array['admin','operator']::text[]) returns boolean language sql stable security definer set search_path='' as $$
 select public.account_credential_session_valid() and coalesce(auth.jwt()->>'aal','')='aal2' and exists(select 1 from public.staff_members s where s.user_id=auth.uid() and s.active and s.role=any(p_roles)
 and (s.role='admin' or exists(select 1 from public.staff_unit_roles r join public.operating_units u on u.code=r.unit_code where r.user_id=s.user_id and r.active and u.active and r.unit_code='zhidian_cn' and r.role='customer_service')));
$$;

create or replace function public.has_ops_capability(p_cap text,p_org uuid default null) returns boolean language sql stable security definer set search_path='' as $$
 select public.account_credential_session_valid() and coalesce(auth.jwt()->>'aal','')='aal2' and exists(select 1 from public.staff_members s where s.user_id=auth.uid() and s.active and
 (s.role='admin' or (s.role='operator' and exists(select 1 from public.staff_unit_roles r join public.operating_units u on u.code=r.unit_code
 where r.user_id=s.user_id and r.active and u.active and
 ((p_cap in ('source.read','source.submit','account.link') and r.role='ad_operations')
 or (p_cap='finance.read' and r.role in ('finance_preparer','finance_reviewer'))
 or (p_cap='finance.prepare' and r.role='finance_preparer') or (p_cap='finance.review' and r.role='finance_reviewer')
 or (p_cap='support.handle' and r.role='customer_service') or (p_cap='client.read'))
 and (p_org is null or exists(select 1 from public.client_operating_links l where l.organization_id=p_org and
 ((u.kind='fulfilment' and l.fulfilment_unit=u.code) or (u.kind='market' and l.market_unit=u.code))))))));
$$;

create or replace function public.require_live_account(p_mfa boolean default true) returns public.live_access_accounts language plpgsql security definer set search_path='' as $$
declare a public.live_access_accounts%rowtype;u jsonb;sid uuid;started timestamptz;
begin
 select * into a from public.live_access_accounts where user_id=auth.uid();
 if not found or not a.active or not public.account_credential_session_valid() or (p_mfa and a.role<>'client' and coalesce(auth.jwt()->>'aal','')<>'aal2') then raise exception 'Account unavailable or verification required' using errcode='42501';end if;
 select to_jsonb(v) into u from auth.users v where v.id=a.user_id;
 if lower(u->>'email') is distinct from a.expected_email or nullif(u->>'email_confirmed_at','') is null or nullif(u->>'deleted_at','') is not null or coalesce(nullif(u->>'banned_until','')::timestamptz,'-infinity')>now() then raise exception 'Account unavailable' using errcode='42501';end if;
 if exists(select 1 from public.staff_members where user_id=a.user_id) or exists(select 1 from public.memberships where user_id=a.user_id) then raise exception 'Conflicting account grants' using errcode='42501';end if;
 begin sid:=(auth.jwt()->>'session_id')::uuid;exception when others then raise exception 'Fresh sign-in required' using errcode='42501';end;
 select s.created_at into started from auth.sessions s where s.id=sid and s.user_id=a.user_id;
 if started is null or started<a.session_after then raise exception 'Fresh sign-in required' using errcode='42501';end if;
 return a;
end $$;

create or replace function public.require_partner_agent(p_mfa boolean default true) returns public.partner_agents language plpgsql security definer set search_path='' as $$
declare a public.partner_agents%rowtype;u jsonb;started timestamptz;begin
 select * into a from public.partner_agents where user_id=auth.uid();
 if not found or not a.active or not public.account_credential_session_valid() then raise exception 'Agent unavailable or verification required' using errcode='42501';end if;
 select to_jsonb(x) into u from auth.users x where x.id=a.user_id;
 if lower(u->>'email') is distinct from a.expected_email or nullif(u->>'email_confirmed_at','') is null or nullif(u->>'deleted_at','') is not null or coalesce(nullif(u->>'banned_until','')::timestamptz,'-infinity')>now() then raise exception 'Agent unavailable' using errcode='42501';end if;
 if exists(select 1 from public.live_access_accounts where user_id=a.user_id) or exists(select 1 from public.staff_members where user_id=a.user_id) or exists(select 1 from public.memberships where user_id=a.user_id) then raise exception 'Conflicting agent identity' using errcode='42501';end if;
 select created_at into started from auth.sessions where id=(auth.jwt()->>'session_id')::uuid and user_id=a.user_id;
 if started is null or started<a.session_after then raise exception 'Fresh sign-in required' using errcode='42501';end if;return a;
end $$;

create policy admin_credential_operation_read on public.account_credential_operations for select to authenticated using(public.has_staff_access(array['admin']::text[]));
-- The staff identity lookup must also reject old/maintenance-locked sessions.
drop policy own_staff_identity on public.staff_members;
create policy own_staff_identity on public.staff_members for select to authenticated using(user_id=auth.uid() and public.account_credential_session_valid());
create function public.list_managed_accounts() returns jsonb language plpgsql security definer set search_path='' as $$
declare result jsonb;
begin
 if not public.has_staff_access(array['admin']::text[]) then raise exception 'Forbidden' using errcode='42501';end if;
 select coalesce(jsonb_agg(row_data order by row_data->>'email'),'[]'::jsonb) into result from (
  select jsonb_build_object('userId',u.id,'email',u.email,'label',coalesce(l.label,a.label,u.email),'role',coalesce(s.role,l.role,case when a.id is not null then 'agent' end),'company',o.name,'active',coalesce(s.active,l.active,a.active),'self',u.id=auth.uid(),
   'duties',(select coalesce(jsonb_agg(r.role),'[]'::jsonb) from public.staff_unit_roles r where r.user_id=u.id and r.active),
   'locked',coalesce(st.locked,false),'operationId',case when st.locked then st.operation_id end) row_data
  from auth.users u left join public.staff_members s on s.user_id=u.id left join public.live_access_accounts l on l.user_id=u.id left join public.partner_agents a on a.user_id=u.id left join public.organizations o on o.id=l.organization_id left join public.account_credential_state st on st.user_id=u.id
  where (s.user_id is not null or l.user_id is not null or a.user_id is not null) and nullif(to_jsonb(u)->>'deleted_at','') is null
 ) rows;
 return result;
end $$;
revoke all on function public.list_managed_accounts() from public,anon;
grant execute on function public.list_managed_accounts() to authenticated;
create function public.begin_account_credential_change(p_id uuid,p_target uuid,p_action text,p_expected_email text,p_new_email text,p_reason text) returns uuid language plpgsql security definer set search_path='' as $$
declare u jsonb;op public.account_credential_operations%rowtype;
begin
 if not public.has_staff_access(array['admin']::text[]) or p_target=auth.uid() then raise exception 'Forbidden' using errcode='42501';end if;
 if p_id is null or p_target is null or p_action is null or p_action not in ('password','email') or p_reason is null or char_length(btrim(p_reason)) not between 3 and 1000 or (p_action='email' and (p_new_email is null or char_length(p_new_email) not between 3 and 254 or p_new_email !~ '^[^[:space:]@]+@[^[:space:]@]+\.[^[:space:]@]+$')) or (p_action='password' and p_new_email is not null) then raise exception 'Invalid input' using errcode='22023';end if;
 perform pg_advisory_xact_lock(hashtextextended('credential-maintenance:'||p_target::text,0));perform pg_advisory_xact_lock(hashtextextended('live-access:'||p_target::text,0));
 if exists(select 1 from public.account_credential_operations where id=p_id) or exists(select 1 from public.account_credential_state where user_id=p_target and locked) then raise exception 'Maintenance conflict' using errcode='40001';end if;
 if not (exists(select 1 from public.staff_members where user_id=p_target) or exists(select 1 from public.live_access_accounts where user_id=p_target) or exists(select 1 from public.partner_agents where user_id=p_target)) then raise exception 'Unknown managed account' using errcode='42501';end if;
 select to_jsonb(a) into u from auth.users a where a.id=p_target;
 if u is null or nullif(u->>'deleted_at','') is not null or lower(u->>'email') is distinct from lower(btrim(p_expected_email)) then raise exception 'Stale account email' using errcode='40001';end if;
 if p_action='email' and (lower(btrim(p_new_email))=lower(u->>'email') or exists(select 1 from auth.users where lower(email)=lower(btrim(p_new_email)) and id<>p_target)) then raise exception 'Email unavailable' using errcode='22023';end if;
 insert into public.account_credential_operations(id,actor_id,target_id,action,old_email,new_email,reason) values(p_id,auth.uid(),p_target,p_action,lower(u->>'email'),case when p_action='email' then lower(btrim(p_new_email)) end,btrim(p_reason));
 insert into public.account_credential_state(user_id,locked,operation_id,revision) values(p_target,true,p_id,1) on conflict(user_id) do update set locked=true,operation_id=p_id,session_after=clock_timestamp(),revision=account_credential_state.revision+1;
 update public.live_access_accounts set session_after=clock_timestamp(),revision=revision+1 where user_id=p_target;
 update public.partner_agents set session_after=clock_timestamp(),revision=revision+1 where user_id=p_target;
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'account_credentials',p_target,'UPDATE',jsonb_build_object('operation_id',p_id,'action',p_action,'status','pending'));
 return p_id;
end $$;
revoke all on function public.begin_account_credential_change(uuid,uuid,text,text,text,text) from public,anon;
grant execute on function public.begin_account_credential_change(uuid,uuid,text,text,text,text) to authenticated;
-- Only the server secret can finish after an Auth Admin SDK response. Never accepts passwords.
create function public.finish_account_credential_change(p_id uuid,p_result text,p_actor uuid default null) returns jsonb language plpgsql security definer set search_path='' as $$
declare op public.account_credential_operations%rowtype;u jsonb;email text;maintenance_locked boolean;result text:=p_result;
begin
 if p_result is null or p_result not in ('succeeded','failed','uncertain','reconciled') then raise exception 'Invalid result' using errcode='22023';end if;
 select * into op from public.account_credential_operations where id=p_id for update;if not found then raise exception 'Unknown maintenance' using errcode='22023';end if;
 if not exists(select 1 from public.staff_members where user_id=coalesce(p_actor,op.actor_id) and role='admin' and active) then raise exception 'Administrator unavailable' using errcode='42501';end if;
 if op.status not in ('pending','uncertain') then return jsonb_build_object('status',op.status);end if;
 perform pg_advisory_xact_lock(hashtextextended('credential-maintenance:'||op.target_id::text,0));perform pg_advisory_xact_lock(hashtextextended('live-access:'||op.target_id::text,0));
 if p_result='reconciled' and op.started_at>clock_timestamp()-interval '60 seconds' then raise exception 'Maintenance still running' using errcode='40001';end if;
 select to_jsonb(a) into u from auth.users a where a.id=op.target_id;email:=lower(u->>'email');
 if u is null or nullif(u->>'deleted_at','') is not null then result:='uncertain';
 elsif op.action='email' then
  if p_result='succeeded' and (email is distinct from op.new_email or nullif(u->>'email_confirmed_at','') is null) then result:='uncertain';end if;
  if p_result='failed' and email is distinct from op.old_email then result:='uncertain';end if;
  if p_result='reconciled' and (email not in (op.old_email,op.new_email) or nullif(u->>'email_confirmed_at','') is null) then result:='uncertain';end if;
  if result in ('succeeded','reconciled') then
   update public.live_access_accounts set expected_email=email,revision=revision+1,session_after=clock_timestamp(),changed_by=coalesce(p_actor,op.actor_id),changed_at=now() where user_id=op.target_id;
   update public.partner_agents set expected_email=email,revision=revision+1,session_after=clock_timestamp() where user_id=op.target_id;
  end if;
 end if;
 maintenance_locked:=result='uncertain';
 update public.account_credential_operations set status=result,finished_by=coalesce(p_actor,op.actor_id),finished_at=case when maintenance_locked then null else clock_timestamp() end where id=p_id;
 update public.account_credential_state set locked=maintenance_locked,session_after=clock_timestamp(),revision=revision+1 where user_id=op.target_id and operation_id=p_id;
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(coalesce(p_actor,op.actor_id),'account_credentials',op.target_id,'UPDATE',jsonb_build_object('operation_id',p_id,'initiated_by',op.actor_id,'action',op.action,'status',result));
 return jsonb_build_object('status',result);
end $$;
revoke all on function public.finish_account_credential_change(uuid,text,uuid) from public,anon,authenticated;
grant execute on function public.finish_account_credential_change(uuid,text,uuid) to service_role;
notify pgrst,'reload schema';
-- END 046_admin_account_credentials.sql

-- START 047_agent_refund_progress.sql
-- Read-only, agent-scoped refund progress. No money, roles or notifications seeded.

do $$begin if to_regprocedure('public.account_credential_session_valid()') is null then raise exception 'Apply migrations through 046 before 047';end if;end $$;
create function public.read_agent_refund_progress() returns jsonb language plpgsql stable security definer set search_path='' as $$
declare a public.partner_agents%rowtype; rows jsonb;
begin
 a:=public.require_partner_agent(true);
 -- Never infer ownership from the browser or expose future assignees to old refunds.
 select coalesce(jsonb_agg(t),'[]'::jsonb) into rows from (
  select r.id,r.organization_id,o.name company,r.gross_minor::text,r.status,r.created_at,r.paid_at,
   public.partner_org_refund_hold(r.organization_id) commission_paused
  from public.balance_refunds r join public.organizations o on o.id=r.organization_id
  where exists(select 1 from public.partner_assignments x where x.agent_id=a.id and x.organization_id=r.organization_id
    and x.created_at<=r.created_at and x.valid_from<=date_trunc('month',r.created_at at time zone 'Asia/Shanghai')::date
    and (x.valid_until is null or x.valid_until>date_trunc('month',r.created_at at time zone 'Asia/Shanghai')::date))
   or exists(select 1 from public.partner_commissions c where c.agent_id=a.id and c.organization_id=r.organization_id and c.created_at<=r.created_at)
  order by r.created_at desc,r.id limit 100
 )t;
 return jsonb_build_object('agentId',a.id,'refunds',rows);
end $$;
revoke all on function public.read_agent_refund_progress() from public,anon;
grant execute on function public.read_agent_refund_progress() to authenticated;
notify pgrst,'reload schema';
-- END 047_agent_refund_progress.sql

-- START 048_saved_partner_history.sql
-- Read-back only: existing partner notes and fee versions. No financial or authorization writes.

create function public.read_saved_partner_history(p_ids uuid[]) returns jsonb
language plpgsql stable security definer set search_path='' as $$
declare owner boolean:=public.has_staff_access(array['admin']::text[]); notes jsonb; policies jsonb;
begin
 if not public.has_ops_capability('finance.read') then raise exception 'Finance access required' using errcode='42501';end if;
 if p_ids is null or cardinality(p_ids)>500 then raise exception 'At most 500 record IDs required' using errcode='22023';end if;
 -- Return notes only, not raw request JSON, bank fields, Auth data or credentials.
 -- A non-administrator may revisit their own saved explanations, never another person's private note.
 select coalesce(jsonb_agg(t),'[]'::jsonb) into notes from (
  select a.result->>'id' entity_id,a.input->>'action' action,a.input->'data'->>'note' note,a.created_at
  from public.partner_actions a
  where (owner or a.actor_id=auth.uid())
   and a.result->>'id'=any(array(select x::text from unnest(p_ids) x))
   and a.input->>'action' in ('agent_save','assignment_save','assignment_end','lead_review','refund_policy','refund_prepare','refund_review','refund_approve','refund_reject','refund_withdraw','refund_cancel','commission_prepare','commission_adjust','commission_review','settlement_prepare','settlement_review','settlement_approve','settlement_cancel','payment_record','payment_verify')
   and a.input->'data'->>'note' is not null
  order by a.created_at desc,a.request_id desc limit 1000
 )t;
 select coalesce(jsonb_agg(t),'[]'::jsonb) into policies from (
  select p.id,p.wallet_id,p.mode,p.value,p.agreement,p.active,p.created_at
  from public.refund_policies p where owner and p.wallet_id=any(p_ids)
  order by p.created_at desc,p.id desc limit 1000
 )t;
 return jsonb_build_object('notes',notes,'policies',policies,'notes_limit',1000,'policies_limit',1000);
end $$;
revoke all on function public.read_saved_partner_history(uuid[]) from public,anon;
grant execute on function public.read_saved_partner_history(uuid[]) to authenticated;
notify pgrst,'reload schema';
-- END 048_saved_partner_history.sql

-- START 049_partner_file_visibility.sql
-- Keep evidence immutable; removal affects presentation, never the original file.
create table public.partner_file_visibility (
 request_id uuid primary key, file_id uuid not null references public.partner_files(id),
 hidden boolean not null, reason text not null check(reason in ('mistake','replaced','restore')),
 actor_id uuid not null references auth.users(id), created_at timestamptz not null default clock_timestamp(),
 check((hidden and reason in ('mistake','replaced')) or (not hidden and reason='restore'))
);
alter table public.partner_file_visibility enable row level security;
revoke all on public.partner_file_visibility from public,anon,authenticated;
create trigger immutable_partner_file_visibility before update or delete on public.partner_file_visibility for each row execute function public.lock_posted_money();
create function public.set_partner_file_visibility(p_request uuid,p_file uuid,p_hidden boolean,p_reason text) returns uuid language plpgsql security definer set search_path='' as $$
declare existing public.partner_file_visibility%rowtype;
begin
 perform public.read_partner_file(p_file); -- Existing administrator/MFA or active owning agent gate.
 perform 1 from public.partner_files where id=p_file for update;
 select * into existing from public.partner_file_visibility where request_id=p_request;
 if found then
  if existing.actor_id<>auth.uid() or existing.file_id<>p_file or existing.hidden<>p_hidden or existing.reason<>p_reason then raise exception 'Request conflict' using errcode='23505';end if;
  return p_file;
 end if;
 insert into public.partner_file_visibility(request_id,file_id,hidden,reason,actor_id) values(p_request,p_file,p_hidden,p_reason,auth.uid());
 return p_file;
end $$;
create function public.read_partner_file_visibility() returns jsonb language plpgsql security definer set search_path='' as $$
begin
 if not public.has_staff_access(array['admin']::text[]) then perform public.require_partner_agent(true);end if;
 return coalesce((select jsonb_agg(t) from (select distinct on (v.file_id) v.file_id,v.hidden,v.reason from public.partner_file_visibility v join public.partner_files f on f.id=v.file_id where public.can_partner_file_path(f.object_path) order by v.file_id,v.created_at desc,v.request_id desc)t),'[]'::jsonb);
end $$;
revoke all on function public.set_partner_file_visibility(uuid,uuid,boolean,text),public.read_partner_file_visibility() from public,anon;
grant execute on function public.set_partner_file_visibility(uuid,uuid,boolean,text),public.read_partner_file_visibility() to authenticated;
notify pgrst, 'reload schema';
-- END 049_partner_file_visibility.sql

-- START 050_manual_settlement_fx_registration.sql
-- Administrator-confirmed reference rates for existing manual reconciliation.
-- Does not publish statements, change balances, or weaken independent review.

create function public.register_ops_fx_reference(p_id uuid,p_rate text,p_reference_date date,p_source text) returns uuid
language plpgsql security definer set search_path='' as $$
declare existing public.billing_fx_quotes%rowtype; day date:=(now() at time zone 'Asia/Shanghai')::date; label text;
begin
 if not public.has_staff_access(array['admin']::text[]) then raise exception 'Forbidden' using errcode='42501';end if;
 if p_id is null or p_rate is null or p_rate !~ '^[0-9]{1,6}(\.[0-9]{1,8})?$' then raise exception 'Invalid rate' using errcode='22023';end if;
 if p_rate::numeric<=0 or p_reference_date is null or p_reference_date>day or p_reference_date<day-7 or p_source is distinct from 'Bank of Canada' then raise exception 'Invalid reference' using errcode='22023';end if;
 label:='Bank of Canada FXCNYCAD · reference '||p_reference_date::text;
 perform pg_catalog.pg_advisory_xact_lock(pg_catalog.hashtextextended(p_id::text,50));
 select * into existing from public.billing_fx_quotes where id=p_id;
 if found then
  if existing.cad_cny_rate<>p_rate or existing.source_name<>label or existing.value_date<>day or existing.is_demo then raise exception 'Request changed' using errcode='40001';end if;
  return existing.id;
 end if;
 insert into public.billing_fx_quotes(id,cad_cny_rate,value_date,quoted_at,source_name,is_demo) values(p_id,p_rate,day,now(),label,false);
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'billing_fx_quote',p_id,'INSERT',jsonb_build_object('source',label,'value_date',day));
 return p_id;
end;
$$;
revoke all on function public.register_ops_fx_reference(uuid,text,date,text) from public,anon;
grant execute on function public.register_ops_fx_reference(uuid,text,date,text) to authenticated;
-- END 050_manual_settlement_fx_registration.sql

-- START 051_manual_statement_publication.sql
-- Reviewed manual sources publish into the same immutable client statements and ledger.
-- No automatic publication, bank transfer, fabricated API snapshot or performance metrics.

alter table public.ops_source_packets drop constraint ops_source_packets_status_check;
alter table public.ops_source_packets add constraint ops_source_packets_status_check check(status in ('submitted','needs_correction','under_review','ready_for_publication','superseded','published'));
alter table public.monthly_client_statements alter column draft_id drop not null,alter column binding_id drop not null;
alter table public.monthly_client_statements add column manual_reconciliation_id uuid unique references public.ops_reconciliations(id);
alter table public.monthly_client_statements add constraint statement_source_kind check (
 (draft_id is not null and binding_id is not null and manual_reconciliation_id is null)
 or (draft_id is null and binding_id is null and manual_reconciliation_id is not null));
-- Share the account lock with manual preparation/review. Protect automatic and manual
-- publications from charging the same account/month through different source routes.
create function public.guard_statement_account_month() returns trigger language plpgsql security definer set search_path='' as $$
declare account uuid;org uuid;period date;
begin
 if NEW.manual_reconciliation_id is not null then
  select p.ad_account_id,p.organization_id,p.period into account,org,period from public.ops_reconciliations r join public.ops_source_packets p on p.id=r.packet_id where r.id=NEW.manual_reconciliation_id;
 else
  select b.ad_account_id,b.organization_id,NEW.month into account,org,period from public.ads_reporting_bindings b where b.id=NEW.binding_id;
 end if;
 if account is null or org is distinct from NEW.organization_id or period is distinct from NEW.month then raise exception 'Statement source scope mismatch' using errcode='23514';end if;
 perform 1 from public.ad_accounts where id=account for update;
 if exists(select 1 from public.monthly_ad_reports where ad_account_id=account and month=NEW.month and published_at is not null)
 or exists(select 1 from public.monthly_client_statements s left join public.ads_reporting_bindings b on b.id=s.binding_id left join public.ops_reconciliations r on r.id=s.manual_reconciliation_id left join public.ops_source_packets p on p.id=r.packet_id where s.month=NEW.month and coalesce(b.ad_account_id,p.ad_account_id)=account) then
 raise exception 'Account month already published' using errcode='23505';end if;
 return NEW;
end $$;
revoke all on function public.guard_statement_account_month() from public,anon,authenticated;
create trigger guard_statement_account_month before insert on public.monthly_client_statements for each row execute function public.guard_statement_account_month();

create function public.get_manual_publication(p_draft uuid) returns jsonb language plpgsql stable security definer set search_path='' as $$
declare r public.ops_reconciliations%rowtype;p public.ops_source_packets%rowtype;w public.client_wallets%rowtype;s public.monthly_client_statements%rowtype;balance numeric;held bigint;
begin
 if not public.has_staff_access(array['admin']::text[]) then raise exception 'Forbidden' using errcode='42501';end if;
 select * into r from public.ops_reconciliations where id=p_draft;
 select * into p from public.ops_source_packets where id=r.packet_id;
 if p.id is null then raise exception 'Draft unavailable' using errcode='22023';end if;
 select * into w from public.client_wallets where organization_id=p.organization_id and currency='CNY';
 select coalesce(sum(amount_minor),0) into balance from public.wallet_entries where wallet_id=w.id;
 held:=coalesce(public.refund_holds(w.id),0);
 select * into s from public.monthly_client_statements where manual_reconciliation_id=r.id;
 return jsonb_build_object('draftId',r.id,'organizationId',p.organization_id,'period',p.period,'status',r.status,'testRecord',exists(select 1 from public.organizations where id=p.organization_id and name='财务流程验收企业（虚构）'),'amountMinor',(r.ad_spend_cny_minor+r.fee_minor)::text,
 'walletOpen',w.id is not null,'balanceMinor',balance::text,'heldMinor',held::text,'availableMinor',greatest(0,balance-held)::text,'statementId',s.id);
end $$;

create function public.publish_manual_statement(p_draft uuid,p_summary text) returns uuid language plpgsql security definer set search_path='' as $$
declare r public.ops_reconciliations%rowtype;p public.ops_source_packets%rowtype;q public.billing_fx_quotes%rowtype;w public.client_wallets%rowtype;s public.monthly_client_statements%rowtype;a public.ad_accounts%rowtype;result uuid;balance numeric;total bigint;
begin
 if not public.has_staff_access(array['admin']::text[]) then raise exception 'Forbidden' using errcode='42501';end if;
 if p_summary is null or char_length(btrim(p_summary)) not between 3 and 2000 then raise exception 'Publication summary required' using errcode='22023';end if;
 select * into r from public.ops_reconciliations where id=p_draft;
 select * into p from public.ops_source_packets where id=r.packet_id;
 if p.id is null then raise exception 'Draft unavailable' using errcode='22023';end if;
 -- Wallet first, as in the existing publication/refund writers; then the source account.
 select * into w from public.client_wallets where organization_id=p.organization_id and currency='CNY' for update;
 if w.id is null then raise exception 'CNY wallet required' using errcode='P0002';end if;
 select * into a from public.ad_accounts where id=p.ad_account_id for update;
 select * into r from public.ops_reconciliations where id=p_draft for update;
 select * into p from public.ops_source_packets where id=r.packet_id for share;
 select * into s from public.monthly_client_statements where manual_reconciliation_id=r.id;
 if found then
  if s.summary_zh is distinct from btrim(p_summary) then raise exception 'Published statement is immutable' using errcode='40001';end if;
  return s.id;
 end if;
 if r.status<>'approved' or r.reviewed_by is null or r.reviewed_by=r.prepared_by or p.status<>'ready_for_publication'
 or a.organization_id is distinct from p.organization_id or p.source_currency<>'CAD'
 or exists(select 1 from public.ops_source_packets where ad_account_id=p.ad_account_id and period=p.period and version>p.version) then raise exception 'Current source and independent approval required' using errcode='23514';end if;
 select * into q from public.billing_fx_quotes where id=r.fx_quote_id;
 -- Publication uses the immutable rate already independently approved, not today's new rate.
 if q.id is null or q.is_demo or q.value_date is distinct from r.settlement_date or (q.quoted_at at time zone 'Asia/Shanghai')::date is distinct from r.settlement_date
 or r.reviewed_at<q.quoted_at or (r.reviewed_at at time zone 'Asia/Shanghai')::date is distinct from r.settlement_date
 or r.ad_spend_cny_minor<>round(p.source_amount_minor::numeric*q.cad_cny_rate::numeric,0)
 or r.fee_minor<>round(r.ad_spend_cny_minor::numeric*r.fee_basis_points/10000,0)
 or (r.fee_basis_points>0 and nullif(btrim(r.fee_agreement_reference),'') is null) then raise exception 'Locked settlement amounts invalid' using errcode='23514';end if;
 total:=r.ad_spend_cny_minor+r.fee_minor;
 if total>9999999999 then raise exception 'Settlement total invalid' using errcode='22023';end if;
 select coalesce(sum(amount_minor),0) into balance from public.wallet_entries where wallet_id=w.id;
 if balance-public.refund_holds(w.id)<total then raise exception 'Insufficient available balance' using errcode='P0003';end if;
 insert into public.monthly_client_statements(manual_reconciliation_id,organization_id,wallet_id,month,upstream_cny_minor,service_cny_minor,total_cny_minor,summary_zh,usage,published_by)
 values(r.id,p.organization_id,w.id,p.period,r.ad_spend_cny_minor,r.fee_minor,total,btrim(p_summary),
 jsonb_build_object('account_name',a.label,'since',p.period,'until',(p.period+interval '1 month'-interval '1 day')::date,'timezone',p.source_timezone,'coverage_kind','manual_cost_only','impressions',null,'clicks',null,'daily','[]'::jsonb),auth.uid()) returning id into result;
 update public.ops_source_packets set status='published' where id=p.id;
 if r.ad_spend_cny_minor>0 then insert into public.wallet_entries(wallet_id,organization_id,currency,kind,amount_minor,description,source_reference) values(w.id,w.organization_id,'CNY','ad_spend',-r.ad_spend_cny_minor,'月度广告及执行服务 / Monthly advertising and execution','monthly-statement:'||result::text);end if;
 if r.fee_minor>0 then insert into public.wallet_entries(wallet_id,organization_id,currency,kind,amount_minor,description,source_reference) values(w.id,w.organization_id,'CNY','service_fee',-r.fee_minor,'约定运营服务及其他费用 / Agreed operating and other fees','monthly-statement:'||result::text);end if;
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'monthly_client_statement',result,'INSERT',jsonb_build_object('manual_reconciliation_id',r.id,'source_packet_id',p.id,'total_cny_minor',total::text,'atomic_ledger_posting',true));
 return result;
end $$;
revoke all on function public.get_manual_publication(uuid),public.publish_manual_statement(uuid,text) from public,anon;
grant execute on function public.get_manual_publication(uuid),public.publish_manual_statement(uuid,text) to authenticated;

create function public.list_manual_statement_receipts(p_ids uuid[]) returns jsonb language plpgsql stable security definer set search_path='' as $$
begin
 if coalesce(array_length(p_ids,1),0)>100 then raise exception 'Too many drafts' using errcode='22023';end if;
 return coalesce((select jsonb_agg(jsonb_build_object('draft_id',s.manual_reconciliation_id,'id',s.id,'total_cny_minor',s.total_cny_minor::text)) from public.monthly_client_statements s where s.manual_reconciliation_id=any(p_ids) and public.has_ops_capability('finance.read',s.organization_id)),'[]'::jsonb);
end $$;
revoke all on function public.list_manual_statement_receipts(uuid[]) from public,anon;
grant execute on function public.list_manual_statement_receipts(uuid[]) to authenticated;
-- Approved manual costs remain committed when computing refundable funds.
create or replace function public.refund_committed(p_wallet uuid) returns bigint language sql stable security definer set search_path='' as $$
 select coalesce((select sum(d.total_cny_minor) from public.monthly_settlement_drafts d join public.client_wallets w on w.organization_id=d.organization_id and w.id=p_wallet join public.ads_reporting_bindings binding on binding.id=d.binding_id
 where exists(select 1 from public.monthly_settlement_reviews review where review.draft_id=d.id and review.decision='approved')
 and not exists(select 1 from public.agency_quote_lifecycle lifecycle where lifecycle.quote_id=d.quote_id and lifecycle.archived)
 and not exists(select 1 from public.monthly_client_statements s left join public.ads_reporting_bindings b on b.id=s.binding_id left join public.ops_reconciliations sr on sr.id=s.manual_reconciliation_id left join public.ops_source_packets sp on sp.id=sr.packet_id where s.month=d.month and coalesce(b.ad_account_id,sp.ad_account_id)=binding.ad_account_id)),0)::bigint+coalesce((select sum(r.ad_spend_cny_minor+r.fee_minor) from public.ops_reconciliations r join public.ops_source_packets p on p.id=r.packet_id join public.client_wallets w on w.organization_id=p.organization_id and w.id=p_wallet
 where r.status='approved' and p.status='ready_for_publication'
 and not exists(select 1 from public.ops_source_packets newer where newer.ad_account_id=p.ad_account_id and newer.period=p.period and newer.version>p.version)
 and not exists(select 1 from public.monthly_client_statements s left join public.ads_reporting_bindings b on b.id=s.binding_id left join public.ops_reconciliations sr on sr.id=s.manual_reconciliation_id left join public.ops_source_packets sp on sp.id=sr.packet_id where s.month=p.period and coalesce(b.ad_account_id,sp.ad_account_id)=p.ad_account_id)),0)::bigint
$$;
revoke all on function public.refund_committed(uuid) from public,anon,authenticated;

-- Keep manual procurement in the existing receipt allocation/reversal workflow.
alter function public.upstream_statement_amount(uuid) rename to upstream_automatic_statement_amount;
create function public.upstream_statement_amount(p_statement uuid) returns bigint language plpgsql stable security definer set search_path='' as $$
declare amount bigint;
begin
 select p.source_amount_minor into amount from public.monthly_client_statements s join public.ops_reconciliations r on r.id=s.manual_reconciliation_id join public.ops_source_packets p on p.id=r.packet_id where s.id=p_statement;
 if found then return amount;end if;
 return public.upstream_automatic_statement_amount(p_statement);
end $$;
revoke all on function public.upstream_statement_amount(uuid),public.upstream_automatic_statement_amount(uuid) from public,anon,authenticated;
-- Extend procurement totals without fabricating an automatic quote snapshot.
alter function public.get_upstream_reconciliation(date,uuid) rename to get_automatic_upstream_reconciliation;
create function public.get_upstream_reconciliation(p_month date,p_org uuid default null) returns jsonb language plpgsql stable security definer set search_path='' as $$
declare result jsonb;manual jsonb;totals jsonb;combined jsonb;cnt bigint;k text;
begin
 result:=public.get_automatic_upstream_reconciliation(p_month,p_org);
 select coalesce(jsonb_agg(jsonb_build_object('statement_id',s.id,'organization_id',s.organization_id,'organization_name',o.name,'month',s.month,'published_at',s.published_at,'account_name',s.usage->>'account_name',
 'quote_id',null,'quote_revision',null,'source_kind','manual','source_reference',p.source_reference,'source_revision',p.version,'draft_revision',r.revision,
 'source_cad_minor',p.source_amount_minor::text,'canada_fee_cad_minor','0','procurement_cad_minor',p.source_amount_minor::text,'procurement_cny_minor',s.upstream_cny_minor::text,'china_fee_cny_minor',s.service_cny_minor::text,'customer_transfer_cny_minor','0','agency_transfer_cny_minor','0','customer_charged_cny_minor',s.total_cny_minor::text)),'[]'::jsonb)
 into manual from public.monthly_client_statements s join public.ops_reconciliations r on r.id=s.manual_reconciliation_id join public.ops_source_packets p on p.id=r.packet_id join public.organizations o on o.id=s.organization_id where s.month=p_month and (p_org is null or s.organization_id=p_org);
 totals:=result->'totals';
 for k in select jsonb_object_keys(totals) loop
 totals:=jsonb_set(totals,array[k],to_jsonb(((totals->>k)::numeric+coalesce((select sum((v->>k)::numeric) from jsonb_array_elements(manual)v),0))::text));end loop;
 cnt:=(result->>'row_count')::bigint+jsonb_array_length(manual);
 select coalesce(jsonb_agg(v order by v->>'published_at' desc,v->>'statement_id' desc),'[]'::jsonb) into combined from (select v from jsonb_array_elements((result->'rows')||manual)v order by v->>'published_at' desc,v->>'statement_id' desc limit 200)x;
 return result||jsonb_build_object('row_count',cnt,'truncated',cnt>200,'totals',totals,'rows',combined);
end $$;
revoke all on function public.get_automatic_upstream_reconciliation(date,uuid),public.get_upstream_reconciliation(date,uuid) from public,anon;
grant execute on function public.get_upstream_reconciliation(date,uuid) to authenticated;
notify pgrst,'reload schema';
-- END 051_manual_statement_publication.sql

-- START 052_live_client_projects.sql
-- Connect dedicated client identities to existing versioned project collaboration.

create function public.get_client_project_scope() returns jsonb
language plpgsql stable security definer set search_path='' as $$
declare a public.live_access_accounts%rowtype; result jsonb;
begin
 if exists(select 1 from public.live_access_accounts where user_id=auth.uid()) then
  a:=public.require_live_account(true);
  if a.role<>'client' then raise exception 'Client access required' using errcode='42501';end if;
  select jsonb_build_array(jsonb_build_object('id',o.id,'name',o.name,'collaborate',true)) into result from public.organizations o where o.id=a.organization_id;
  return coalesce(result,'[]'::jsonb);
 end if;
 if auth.uid() is null or exists(select 1 from public.staff_members where user_id=auth.uid()) then raise exception 'Client access required' using errcode='42501';end if;
 select coalesce(jsonb_agg(jsonb_build_object('id',o.id,'name',o.name,'collaborate',m.role in ('owner','admin'))),'[]'::jsonb) into result from public.memberships m join public.organizations o on o.id=m.organization_id where m.user_id=auth.uid();
 return result;
end $$;
revoke all on function public.get_client_project_scope() from public,anon;
grant execute on function public.get_client_project_scope() to authenticated;
create policy live_client_projects on public.projects for select to authenticated using(public.has_live_client_access(organization_id));
create or replace function public.can_collaborate(p_organization_id uuid) returns boolean
language sql stable security definer set search_path='' as $$
 select not exists(select 1 from public.staff_members where user_id=auth.uid()) and
 case when exists(select 1 from public.live_access_accounts where user_id=auth.uid()) then public.has_live_client_access(p_organization_id)
 else exists(select 1 from public.memberships where user_id=auth.uid() and organization_id=p_organization_id and role in ('owner','admin')) end;
$$;
notify pgrst,'reload schema';
-- END 052_live_client_projects.sql

-- START 053_live_client_company_profiles.sql
-- Company records use the same authenticated scope as the client project workspace.

create or replace function public.get_my_company_profiles() returns table(id uuid,name text,legal_name text,registration_number text,country text,website text,status text)
language sql stable security definer set search_path='' as $$
 select o.id,o.name,p.legal_name,p.registration_number,p.country,p.website,p.status
 from jsonb_to_recordset(public.get_client_project_scope()) as scope(id uuid,name text,collaborate boolean)
 join public.organizations o on o.id=scope.id
 left join public.client_profiles p on p.organization_id=o.id;
$$;
-- Existing has_finance_access validates active dedicated clients and legacy finance grants.
-- The client_visible_contracts policy remains responsible for visibility and draft exclusion.
notify pgrst,'reload schema';
-- END 053_live_client_company_profiles.sql

-- START 054_investor_password_login.sql
-- Investor-only password sign-in. Existing credential/session gates and read-only roles remain intact.

create or replace function public.require_live_account(p_mfa boolean default true) returns public.live_access_accounts language plpgsql security definer set search_path='' as $$
declare a public.live_access_accounts%rowtype;u jsonb;sid uuid;started timestamptz;
begin
 select * into a from public.live_access_accounts where user_id=auth.uid();
 if not found or not a.active or not public.account_credential_session_valid() or (p_mfa and a.role not in ('client','investor') and coalesce(auth.jwt()->>'aal','')<>'aal2') then raise exception 'Account unavailable or verification required' using errcode='42501';end if;
 select to_jsonb(v) into u from auth.users v where v.id=a.user_id;
 if lower(u->>'email') is distinct from a.expected_email or nullif(u->>'email_confirmed_at','') is null or nullif(u->>'deleted_at','') is not null or coalesce(nullif(u->>'banned_until','')::timestamptz,'-infinity')>now() then raise exception 'Account unavailable' using errcode='42501';end if;
 if exists(select 1 from public.staff_members where user_id=a.user_id) or exists(select 1 from public.memberships where user_id=a.user_id) then raise exception 'Conflicting account grants' using errcode='42501';end if;
 begin sid:=(auth.jwt()->>'session_id')::uuid;exception when others then raise exception 'Fresh sign-in required' using errcode='42501';end;
 select s.created_at into started from auth.sessions s where s.id=sid and s.user_id=a.user_id;
 if started is null or started<a.session_after then raise exception 'Fresh sign-in required' using errcode='42501';end if;
 return a;
end $$;
notify pgrst, 'reload schema';
-- END 054_investor_password_login.sql

-- START 055_monthly_pricing_rates.sql
create table public.monthly_pricing_rates (
  revision bigint generated always as identity primary key,
  organization_id uuid references public.organizations(id),
  effective_month date not null check (extract(day from effective_month) = 1 and effective_month between date '2000-01-01' and date '9999-12-01'),
  canada_bps integer check (canada_bps between 0 and 10000),
  china_bps integer check (china_bps between 0 and 10000),
  transfer_bps integer check (transfer_bps between 0 and 10000),
  created_at timestamptz not null default now(),
  created_by uuid not null default auth.uid() references auth.users(id),
  check (organization_id is not null or (canada_bps is not null and china_bps is not null and transfer_bps is not null))
);

create index monthly_pricing_rates_lookup on public.monthly_pricing_rates
  (organization_id, effective_month desc, revision desc);

alter table public.monthly_pricing_rates enable row level security;
revoke all on public.monthly_pricing_rates from public, anon, authenticated;
grant select on public.monthly_pricing_rates to authenticated;
grant insert (organization_id, effective_month, canada_bps, china_bps, transfer_bps)
  on public.monthly_pricing_rates to authenticated;

create policy monthly_pricing_rates_read on public.monthly_pricing_rates for select to authenticated
  using ((select public.has_staff_access(array['admin']::text[])));
create policy monthly_pricing_rates_insert on public.monthly_pricing_rates for insert to authenticated
  with check ((select public.has_staff_access(array['admin']::text[])));
-- END 055_monthly_pricing_rates.sql

-- START 056_monthly_automation_jobs.sql
-- Explicit opt-in, leased background preparation. No review, publication or ledger rights.

create table public.monthly_automation_settings (
 binding_id uuid primary key references public.ads_reporting_bindings(id),
 enabled boolean not null default false, agreement text not null check(char_length(btrim(agreement)) between 3 and 1000),
 authorized_by uuid not null references auth.users(id), revision integer not null default 1,
 updated_at timestamptz not null default now()
);
create table public.monthly_automation_jobs (
 id uuid primary key default gen_random_uuid(),binding_id uuid not null references public.ads_reporting_bindings(id),
 month date not null check(extract(day from month)=1),settings_revision integer not null,
 agreement text not null,authorized_by uuid not null references auth.users(id),
 state text not null default 'pending' check(state in ('pending','running','retry','failed','prepared','cancelled')),
 attempts integer not null default 0, available_at timestamptz not null default now(),
 lease_token uuid,lease_until timestamptz,error_code text,
 source_id uuid references public.ads_reporting_snapshots(id),quote_id uuid references public.agency_quote_snapshots(id),draft_id uuid references public.monthly_settlement_drafts(id),
 created_at timestamptz not null default now(),updated_at timestamptz not null default now(),unique(binding_id,month)
);
alter table public.monthly_automation_settings enable row level security;
alter table public.monthly_automation_jobs enable row level security;
revoke all on public.monthly_automation_settings,public.monthly_automation_jobs from public,anon,authenticated,service_role;
grant select on public.monthly_automation_settings,public.monthly_automation_jobs to authenticated;
create policy automation_settings_admin on public.monthly_automation_settings for select to authenticated using(public.has_staff_access(array['admin']::text[]));
create policy automation_jobs_admin on public.monthly_automation_jobs for select to authenticated using(public.has_staff_access(array['admin']::text[]));
create function public.configure_monthly_automation(p_binding uuid,p_enabled boolean,p_agreement text) returns integer
language plpgsql security definer set search_path='' as $$
declare v integer;
begin
 if not public.has_staff_access(array['admin']::text[]) then raise exception 'Forbidden' using errcode='42501';end if;
 if p_agreement is null or char_length(btrim(p_agreement)) not between 3 and 1000 or p_enabled is null then raise exception 'Agreement required' using errcode='22023';end if;
 perform 1 from public.ads_reporting_bindings where id=p_binding and active for update;
 if not found then raise exception 'Active binding required' using errcode='22023';end if;
 insert into public.monthly_automation_settings(binding_id,enabled,agreement,authorized_by) values(p_binding,p_enabled,btrim(p_agreement),auth.uid())
 on conflict(binding_id) do update set enabled=excluded.enabled,agreement=excluded.agreement,authorized_by=excluded.authorized_by,revision=public.monthly_automation_settings.revision+1,updated_at=now() returning revision into v;
 update public.monthly_automation_jobs set state='cancelled',lease_token=null,lease_until=null,updated_at=now() where binding_id=p_binding and state in ('pending','running','retry','failed');
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'monthly_automation_setting',p_binding,'UPDATE',jsonb_build_object('enabled',p_enabled,'revision',v,'no_publication',true));
 return v;
end $$;
create function public.claim_monthly_automation(p_account text) returns jsonb
language plpgsql security definer set search_path='' as $$
declare j public.monthly_automation_jobs%rowtype;bound public.ads_reporting_bindings%rowtype;token uuid:=gen_random_uuid();r jsonb;
begin
 -- Grants, rather than forged staff JWTs, authorize the worker.
 insert into public.monthly_automation_jobs(binding_id,month,settings_revision,agreement,authorized_by)
 select b.id,date_trunc('month',now() at time zone s.timezone)::date-interval '1 month',c.revision,c.agreement,c.authorized_by
 from public.monthly_automation_settings c join public.ads_reporting_bindings b on b.id=c.binding_id
 join public.staff_members a on a.user_id=c.authorized_by and a.active and a.role='admin'
 join lateral(select timezone from public.ads_reporting_snapshots where account_id=b.account_id order by created_at desc limit 1)s on true
 where c.enabled and b.active and b.account_id=p_account on conflict(binding_id,month) do update set state='pending',settings_revision=excluded.settings_revision,agreement=excluded.agreement,authorized_by=excluded.authorized_by,attempts=0,available_at=now(),error_code=null where public.monthly_automation_jobs.state='cancelled';
 update public.monthly_automation_jobs set state='failed',error_code='attempts_exhausted',lease_token=null,lease_until=null where state='running' and lease_until<now() and attempts>=5;
 select q.* into j from public.monthly_automation_jobs q join public.monthly_automation_settings c on c.binding_id=q.binding_id and c.enabled and c.revision=q.settings_revision
 join public.ads_reporting_bindings b on b.id=q.binding_id and b.active and b.account_id=p_account
 join public.staff_members a on a.user_id=q.authorized_by and a.active and a.role='admin'
 where q.attempts<5 and q.available_at<=now() and (q.state in ('pending','retry') or (q.state='running' and q.lease_until<now()))
 order by q.month,q.created_at for update of q skip locked limit 1;
 if not found then return null;end if;
 update public.monthly_automation_jobs set state='running',attempts=attempts+1,lease_token=token,lease_until=now()+interval '5 minutes',updated_at=now() where id=j.id;
 select * into bound from public.ads_reporting_bindings where id=j.binding_id;
 select jsonb_build_object('id',j.id,'bindingId',bound.id,'organizationId',bound.organization_id,'accountId',bound.account_id,'month',to_char(j.month,'YYYY-MM'),'agreement',j.agreement,'leaseToken',token,
 'systemRate',(select to_jsonb(x) from (select revision,organization_id,effective_month,canada_bps,china_bps,transfer_bps from public.monthly_pricing_rates where organization_id is null and effective_month<=j.month order by effective_month desc,revision desc limit 1)x),
 'customerRate',(select to_jsonb(x) from (select revision,organization_id,effective_month,canada_bps,china_bps,transfer_bps from public.monthly_pricing_rates where organization_id=bound.organization_id and effective_month<=j.month order by effective_month desc,revision desc limit 1)x)) into r;
 return r;
end $$;
create function public.fail_monthly_automation(p_job uuid,p_lease uuid,p_code text) returns boolean
language plpgsql security definer set search_path='' as $$
begin
 if p_code not in ('source_unavailable','source_not_ready','reference_unavailable','scope_conflict','storage_unavailable') then raise exception 'Invalid error code' using errcode='22023';end if;
 update public.monthly_automation_jobs set state=case when attempts>=5 then 'failed' else 'retry' end,error_code=p_code,available_at=now()+make_interval(mins=>15*(2^least(attempts,5))::integer),lease_token=null,lease_until=null,updated_at=now()
 where id=p_job and state='running' and lease_token=p_lease and lease_until>now();
 return found;
end $$;
create function public.complete_monthly_automation(p_job uuid,p_lease uuid,p_report jsonb,p_snapshot jsonb) returns jsonb
language plpgsql security definer set search_path='' as $$
declare j public.monthly_automation_jobs%rowtype;b public.ads_reporting_bindings%rowtype;c public.monthly_automation_settings%rowtype;sid uuid;qid uuid;did uuid;resolved jsonb;cad bigint;rev integer;
begin
 select * into j from public.monthly_automation_jobs where id=p_job for update;
 if not found or j.state<>'running' or j.lease_token is distinct from p_lease or j.lease_until<=now() then raise exception 'Lease expired' using errcode='40001';end if;
 select * into c from public.monthly_automation_settings where binding_id=j.binding_id for share;
 select * into b from public.ads_reporting_bindings where id=j.binding_id for update;
 if not c.enabled or c.revision<>j.settings_revision or not b.active or not exists(select 1 from public.staff_members where user_id=j.authorized_by and active and role='admin') then raise exception 'Automation paused' using errcode='42501';end if;
 if exists(select 1 from public.monthly_settlement_drafts where binding_id=b.id and month=j.month) or exists(select 1 from public.monthly_client_statements where binding_id=b.id and month=j.month) or exists(select 1 from public.monthly_ad_reports where ad_account_id=b.ad_account_id and month=j.month and published_at is not null) then raise exception 'Existing draft requires investigation' using errcode='40001';end if;
 if p_report->>'version' is distinct from 'ads-readonly-v1' or p_report#>>'{account,id}' is distinct from b.account_id or p_report#>>'{account,currency_code}' is distinct from 'CAD'
 or p_report->>'since' is distinct from j.month::text or p_report->>'until' is distinct from (j.month+interval '1 month'-interval '1 day')::date::text
 or coalesce(p_report->>'rawSha256','') !~ '^[a-f0-9]{64}$' or jsonb_typeof(p_report->'rawResponses') is distinct from 'array' then raise exception 'Source mismatch' using errcode='22023';end if;
 insert into public.ads_reporting_snapshots(request_id,account_id,account_name,currency,timezone,since,until,check_status,daily_spend_micros,period_spend_micros,report,created_by)
 values(j.id,b.account_id,p_report#>>'{account,name}','CAD',p_report#>>'{account,timezone}',j.month,(p_report->>'until')::date,p_report->>'check',(p_report->>'dailySpendMicros')::numeric,(p_report->>'periodSpendMicros')::numeric,p_report,j.authorized_by) returning id into sid;
 resolved:=public.resolve_ads_month(sid);
 if resolved->>'ready' is distinct from 'true' then raise exception 'Incomplete source' using errcode='23514';end if;
 cad:=round((resolved->>'amount_micros')::numeric/10000,0)::bigint;
 if p_snapshot->>'calculationVersion' is distinct from 'two-agency-v1' or p_snapshot->>'status' is distinct from 'draft' or p_snapshot->>'rateMode' is distinct from 'automatic'
 or p_snapshot->>'sourceCadMinor' is distinct from cad::text or coalesce(p_snapshot->>'finalMinor','') !~ '^[0-9]{1,18}$'
 or p_snapshot#>>'{referenceProof,billingMonth}' is distinct from to_char(j.month,'YYYY-MM') or p_snapshot#>>'{referenceProof,policy}' is distinct from 'month_end_last_published'
 or p_snapshot#>>'{automation,bindingId}' is distinct from b.id::text or p_snapshot#>>'{automation,agreement}' is distinct from j.agreement then raise exception 'Quote mismatch' using errcode='22023';end if;
 -- Pin the actual immutable source ID, not a worker-generated placeholder.
 p_snapshot:=jsonb_set(p_snapshot,'{automation,sourceId}',to_jsonb(sid::text));
 insert into public.ads_source_handoffs(snapshot_id,binding_id,note,shared_by) values(sid,b.id,'Automatic monthly source; no customer publication.',j.authorized_by);
 perform pg_advisory_xact_lock(hashtextextended(b.organization_id::text||j.month::text,0));
 select coalesce(max(revision),0)+1 into rev from public.agency_quote_snapshots where organization_id=b.organization_id and period=j.month;
 insert into public.agency_quote_snapshots(organization_id,period,revision,request_id,request_fingerprint,private_snapshot,created_by)
 values(b.organization_id,j.month,rev,j.id,encode(sha256(convert_to(p_snapshot::text,'UTF8')),'hex'),p_snapshot,j.authorized_by) returning id into qid;
 insert into public.monthly_settlement_drafts(organization_id,binding_id,snapshot_id,quote_id,month,source_cad_minor,total_cny_minor,agreement_reference,note,prepared_by,coverage_kind,coverage_check_id)
 values(b.organization_id,b.id,sid,qid,j.month,cad,(p_snapshot->>'finalMinor')::bigint,j.agreement,'Automated preparation; independent review required.',j.authorized_by,resolved->>'coverage_kind',(resolved->>'coverage_check_id')::uuid) returning id into did;
 update public.monthly_automation_jobs set state='prepared',source_id=sid,quote_id=qid,draft_id=did,lease_token=null,lease_until=null,error_code=null,updated_at=now() where id=j.id;
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(j.authorized_by,'monthly_automation_job',j.id,'INSERT',jsonb_build_object('execution','background_worker','authorizing_admin',j.authorized_by,'draft_id',did,'no_publication',true,'no_ledger_posting',true));
 return jsonb_build_object('draftId',did,'quoteId',qid,'sourceId',sid);
end $$;
revoke all on function public.configure_monthly_automation(uuid,boolean,text),public.claim_monthly_automation(text),public.fail_monthly_automation(uuid,uuid,text),public.complete_monthly_automation(uuid,uuid,jsonb,jsonb) from public,anon,authenticated,service_role;
grant execute on function public.configure_monthly_automation(uuid,boolean,text) to authenticated;
grant execute on function public.claim_monthly_automation(text),public.fail_monthly_automation(uuid,uuid,text),public.complete_monthly_automation(uuid,uuid,jsonb,jsonb) to service_role;
notify pgrst,'reload schema';
-- END 056_monthly_automation_jobs.sql

-- START 057_monthly_automation_first_month.sql
-- Preview: a lower bound on automatic consumption months; no backfill or automatic opt-in.

alter table public.monthly_automation_settings add column first_month date
 check(first_month is null or (isfinite(first_month) and extract(day from first_month)=1));
-- NULL retains the historical behavior of existing settings. New settings require a first month.
create function public.configure_monthly_automation(p_binding uuid,p_enabled boolean,p_agreement text,p_first_month date) returns integer
language plpgsql security definer set search_path='' as $$
declare v integer;
begin
 if not public.has_staff_access(array['admin']::text[]) then raise exception 'Forbidden' using errcode='42501';end if;
 if p_agreement is null or char_length(btrim(p_agreement)) not between 3 and 1000 or p_enabled is null then raise exception 'Agreement required' using errcode='22023';end if;
 if p_first_month is not null and (not isfinite(p_first_month) or extract(day from p_first_month)<>1) then raise exception 'Invalid first month' using errcode='22023';end if;
 perform 1 from public.ads_reporting_bindings where id=p_binding and active for update;
 if not found then raise exception 'Active binding required' using errcode='22023';end if;
 if p_first_month is null and not exists(select 1 from public.monthly_automation_settings where binding_id=p_binding and first_month is null) then raise exception 'First month required' using errcode='22023';end if;
 insert into public.monthly_automation_settings(binding_id,enabled,agreement,authorized_by,first_month) values(p_binding,p_enabled,btrim(p_agreement),auth.uid(),p_first_month)
 on conflict(binding_id) do update set enabled=excluded.enabled,agreement=excluded.agreement,first_month=excluded.first_month,authorized_by=excluded.authorized_by,revision=public.monthly_automation_settings.revision+1,updated_at=now() returning revision into v;
 update public.monthly_automation_jobs set state='cancelled',lease_token=null,lease_until=null,updated_at=now() where binding_id=p_binding and state in ('pending','running','retry','failed');
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'monthly_automation_setting',p_binding,'UPDATE',jsonb_build_object('enabled',p_enabled,'revision',v,'first_month',p_first_month,'no_publication',true));
 return v;
end $$;
create or replace function public.configure_monthly_automation(p_binding uuid,p_enabled boolean,p_agreement text) returns integer
language plpgsql security definer set search_path='' as $$
declare first_date date;
begin
 if not public.has_staff_access(array['admin']::text[]) then raise exception 'Forbidden' using errcode='42501';end if;
 perform 1 from public.ads_reporting_bindings where id=p_binding for update;
 select first_month into first_date from public.monthly_automation_settings where binding_id=p_binding;
 return public.configure_monthly_automation(p_binding,p_enabled,p_agreement,first_date);
end $$;
create or replace function public.claim_monthly_automation(p_account text) returns jsonb
language plpgsql security definer set search_path='' as $$
declare j public.monthly_automation_jobs%rowtype;bound public.ads_reporting_bindings%rowtype;token uuid:=gen_random_uuid();r jsonb;
begin
 -- Grants, rather than forged staff JWTs, authorize the worker.
 insert into public.monthly_automation_jobs(binding_id,month,settings_revision,agreement,authorized_by)
 select b.id,date_trunc('month',now() at time zone s.timezone)::date-interval '1 month',c.revision,c.agreement,c.authorized_by
 from public.monthly_automation_settings c join public.ads_reporting_bindings b on b.id=c.binding_id
 join public.staff_members a on a.user_id=c.authorized_by and a.active and a.role='admin'
 join lateral(select timezone from public.ads_reporting_snapshots where account_id=b.account_id order by created_at desc limit 1)s on true
 where c.enabled and b.active and b.account_id=p_account and (c.first_month is null or (date_trunc('month',now() at time zone s.timezone)::date-interval '1 month')::date>=c.first_month) on conflict(binding_id,month) do update set state='pending',settings_revision=excluded.settings_revision,agreement=excluded.agreement,authorized_by=excluded.authorized_by,attempts=0,available_at=now(),error_code=null where public.monthly_automation_jobs.state='cancelled';
 update public.monthly_automation_jobs set state='failed',error_code='attempts_exhausted',lease_token=null,lease_until=null where state='running' and lease_until<now() and attempts>=5;
 select q.* into j from public.monthly_automation_jobs q join public.monthly_automation_settings c on c.binding_id=q.binding_id and c.enabled and c.revision=q.settings_revision
 join public.ads_reporting_bindings b on b.id=q.binding_id and b.active and b.account_id=p_account
 join public.staff_members a on a.user_id=q.authorized_by and a.active and a.role='admin'
 where (c.first_month is null or q.month>=c.first_month) and q.attempts<5 and q.available_at<=now() and (q.state in ('pending','retry') or (q.state='running' and q.lease_until<now()))
 order by q.month,q.created_at for update of q skip locked limit 1;
 if not found then return null;end if;
 update public.monthly_automation_jobs set state='running',attempts=attempts+1,lease_token=token,lease_until=now()+interval '5 minutes',updated_at=now() where id=j.id;
 select * into bound from public.ads_reporting_bindings where id=j.binding_id;
 select jsonb_build_object('id',j.id,'bindingId',bound.id,'organizationId',bound.organization_id,'accountId',bound.account_id,'month',to_char(j.month,'YYYY-MM'),'agreement',j.agreement,'leaseToken',token,
 'systemRate',(select to_jsonb(x) from (select revision,organization_id,effective_month,canada_bps,china_bps,transfer_bps from public.monthly_pricing_rates where organization_id is null and effective_month<=j.month order by effective_month desc,revision desc limit 1)x),
 'customerRate',(select to_jsonb(x) from (select revision,organization_id,effective_month,canada_bps,china_bps,transfer_bps from public.monthly_pricing_rates where organization_id=bound.organization_id and effective_month<=j.month order by effective_month desc,revision desc limit 1)x)) into r;
 return r;
end $$;
revoke all on function public.configure_monthly_automation(uuid,boolean,text,date) from public,anon,authenticated,service_role;
grant execute on function public.configure_monthly_automation(uuid,boolean,text,date) to authenticated;
notify pgrst,'reload schema';
-- END 057_monthly_automation_first_month.sql

-- START 058_account_billing_overview.sql
-- Read-only cross-month account status. No activation, preparation, publication or money writes.

create function public.get_account_billing_overview(p_org uuid) returns jsonb
language plpgsql stable security definer set search_path='' as $$
declare b record;first_date date;enabled boolean;tz text;current_month date;last_month date;next_month date;draft_month date;target date;gap boolean;flow jsonb;j jsonb;result jsonb:='[]'::jsonb;
begin
 if not public.has_ops_capability('finance.read',p_org) then raise exception 'Forbidden' using errcode='42501';end if;
 for b in select x.*,coalesce(a.label,x.account_id) label from public.ads_reporting_bindings x join public.ad_accounts a on a.id=x.ad_account_id where x.organization_id=p_org order by x.account_id loop
  first_date:=null;enabled:=false;tz:=null;current_month:=null;last_month:=null;next_month:=null;draft_month:=null;target:=null;gap:=false;flow:=null;j:=null;
  select c.first_month,c.enabled into first_date,enabled from public.monthly_automation_settings c where c.binding_id=b.id;
  select timezone into tz from public.ads_reporting_snapshots where account_id=b.account_id order by created_at desc,id desc limit 1;
  if tz is not null then current_month:=date_trunc('month',now() at time zone tz)::date;end if;
  select max(month) into last_month from public.monthly_client_statements where binding_id=b.id;
  -- The earliest missing month is either the first month or the successor of a published month.
  -- This avoids both skipping gaps and expanding decades of monthly dates.
  if first_date is not null and current_month is not null then
   select min(c.period) into next_month from (
    select first_date as period union select (s.month+interval '1 month')::date from public.monthly_client_statements s where s.binding_id=b.id and s.month>=first_date
   ) c where c.period>=first_date and c.period<current_month and not exists(select 1 from public.monthly_client_statements s where s.binding_id=b.id and s.month=c.period);
   gap:=coalesce(next_month is not null and last_month>next_month,false);
  end if;
  select min(d.month) into draft_month from public.monthly_settlement_drafts d where d.binding_id=b.id and not exists(select 1 from public.monthly_client_statements s where s.binding_id=b.id and s.month=d.month);
  target:=coalesce(next_month,draft_month,case when first_date is not null and current_month is not null then greatest(first_date,current_month) end);
  if target is not null then
   select value into flow from jsonb_array_elements(public.get_month_close_overview(p_org,target)->'accounts') where value->>'binding_id'=b.id::text;
  end if;
  select jsonb_build_object('month',q.month,'state',q.state) into j from public.monthly_automation_jobs q where q.binding_id=b.id order by q.month desc limit 1;
  result:=result||jsonb_build_array(jsonb_build_object('binding_id',b.id,'account_id',b.account_id,'account_label',b.label,'active',b.active,'first_month',first_date,'automatic',coalesce(enabled,false),'timezone',tz,'current_month',current_month,'last_published_month',last_month,'next_month',next_month,'gap',gap,'task_month',target,'flow',flow,'job',j));
 end loop;
 return jsonb_build_object('organization_id',p_org,'accounts',result);
end $$;
revoke all on function public.get_account_billing_overview(uuid) from public,anon,authenticated,service_role;
grant execute on function public.get_account_billing_overview(uuid) to authenticated;
notify pgrst,'reload schema';
-- END 058_account_billing_overview.sql

-- START 059_automatic_statement_release.sql
-- Preview-only explicit automatic publication authorization. No account is enabled by this migration.

create table public.monthly_auto_release_policies(
 binding_id uuid primary key references public.ads_reporting_bindings(id),enabled boolean not null default false,
 revision integer not null default 1,settings_revision integer not null,first_month date not null,
 canada_bps integer not null check(canada_bps between 0 and 10000),china_bps integer not null check(china_bps between 0 and 10000),transfer_bps integer not null check(transfer_bps between 0 and 10000),
 max_minor bigint not null check(max_minor between 1 and 9999999999),max_growth_bps integer not null check(max_growth_bps between 0 and 100000),
 agreement text not null check(char_length(btrim(agreement)) between 3 and 1000),authorized_by uuid not null references auth.users(id),authorized_at timestamptz not null default now()
);
create table public.monthly_auto_release_runs(
 id uuid primary key default gen_random_uuid(),job_id uuid not null unique references public.monthly_automation_jobs(id),binding_id uuid not null references public.ads_reporting_bindings(id),draft_id uuid not null unique references public.monthly_settlement_drafts(id),
 policy_revision integer not null,state text not null check(state in ('passed','blocked')),reason text,proof jsonb not null,created_at timestamptz not null default now()
);
alter table public.monthly_auto_release_policies enable row level security;
alter table public.monthly_auto_release_runs enable row level security;
revoke all on public.monthly_auto_release_policies,public.monthly_auto_release_runs from public,anon,authenticated,service_role;
grant select on public.monthly_auto_release_policies to authenticated;
create policy auto_policy_admin on public.monthly_auto_release_policies for select to authenticated using(public.has_staff_access(array['admin']::text[]));
create trigger immutable_auto_release_run before update or delete on public.monthly_auto_release_runs for each row execute function public.lock_posted_money();
alter table public.monthly_client_statements alter column published_by drop not null;
alter table public.monthly_client_statements add column publication_mode text not null default 'manual' check(publication_mode in ('manual','automatic_rules')),
 add column auto_release_id uuid unique references public.monthly_auto_release_runs(id),
 add constraint statement_publisher_identity check((publication_mode='manual' and published_by is not null and auto_release_id is null) or (publication_mode='automatic_rules' and published_by is null and auto_release_id is not null));
create function public.configure_monthly_auto_release(p_binding uuid,p_enabled boolean,p_canada integer,p_china integer,p_transfer integer,p_max bigint,p_growth integer,p_agreement text) returns integer
language plpgsql security definer set search_path='' as $$
declare c public.monthly_automation_settings%rowtype;v integer;
begin
 if not public.has_staff_access(array['admin']::text[]) then raise exception 'Forbidden' using errcode='42501';end if;
 perform 1 from public.ads_reporting_bindings where id=p_binding and active for update;
 if not found then raise exception 'Active binding required' using errcode='22023';end if;
 select * into c from public.monthly_automation_settings where binding_id=p_binding for share;
 if c.first_month is null or (p_enabled and not c.enabled) then raise exception 'Configure automatic preparation and first month first' using errcode='22023';end if;
 if p_enabled is null or p_agreement is null or char_length(btrim(p_agreement)) not between 3 and 1000 then raise exception 'Explicit authorization required' using errcode='22023';end if;
 insert into public.monthly_auto_release_policies(binding_id,enabled,settings_revision,first_month,canada_bps,china_bps,transfer_bps,max_minor,max_growth_bps,agreement,authorized_by)
 values(p_binding,p_enabled,c.revision,c.first_month,p_canada,p_china,p_transfer,p_max,p_growth,btrim(p_agreement),auth.uid())
 on conflict(binding_id) do update set enabled=excluded.enabled,settings_revision=excluded.settings_revision,first_month=excluded.first_month,canada_bps=excluded.canada_bps,china_bps=excluded.china_bps,transfer_bps=excluded.transfer_bps,max_minor=excluded.max_minor,max_growth_bps=excluded.max_growth_bps,agreement=excluded.agreement,authorized_by=excluded.authorized_by,authorized_at=now(),revision=public.monthly_auto_release_policies.revision+1 returning revision into v;
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'monthly_auto_release_policy',p_binding,'UPDATE',jsonb_build_object('enabled',p_enabled,'revision',v,'authorization','automatic_publication_and_prepaid_debit','max_minor',p_max::text,'max_growth_bps',p_growth,'canada_bps',p_canada,'china_bps',p_china,'transfer_bps',p_transfer,'settings_revision',c.revision,'agreement',btrim(p_agreement)));
 return v;
end $$;
create function public.post_monthly_statement_internal(p_draft uuid,p_summary text,p_expected jsonb,p_release uuid) returns uuid
language plpgsql security definer set search_path='' as $$
declare d public.monthly_settlement_drafts%rowtype;b public.ads_reporting_bindings%rowtype;q public.agency_quote_snapshots%rowtype;s public.ads_reporting_snapshots%rowtype;w public.client_wallets%rowtype;
 prior public.monthly_client_statements%rowtype;result uuid;upstream bigint;service bigint;total bigint;balance numeric;public_usage jsonb;effective jsonb;
begin
 if p_release is null then
  if not public.has_staff_access(array['admin']::text[]) then raise exception 'Forbidden' using errcode='42501';end if;
 elsif not exists(select 1 from public.monthly_auto_release_runs r join public.monthly_auto_release_policies p on p.binding_id=r.binding_id and p.revision=r.policy_revision and p.enabled where r.id=p_release and r.draft_id=p_draft and r.state='passed') then
  raise exception 'System release proof required' using errcode='42501';
 end if;
 if p_summary is null or char_length(btrim(p_summary)) not between 3 and 2000 or p_expected is null then raise exception 'Publication input required' using errcode='22023'; end if;
 select * into d from public.monthly_settlement_drafts where id=p_draft;
 if not found then raise exception 'Draft unavailable' using errcode='22023'; end if;
 -- All app money writers lock the wallet before recording entries.
 select * into w from public.client_wallets where organization_id=d.organization_id and currency='CNY' for update;
 if not found then raise exception 'CNY wallet required' using errcode='P0002'; end if;
 select * into d from public.monthly_settlement_drafts where id=p_draft for update;
 select * into q from public.agency_quote_snapshots where id=d.quote_id for update;
 if q.private_snapshot is distinct from p_expected then raise exception 'Quote changed' using errcode='40001'; end if;
 select * into prior from public.monthly_client_statements where draft_id=d.id;
 if found then
  if prior.summary_zh<>btrim(p_summary) then raise exception 'Published statement is immutable' using errcode='40001'; end if;
  return prior.id;
 end if;
 if p_release is null and not exists(select 1 from public.monthly_settlement_reviews where draft_id=d.id and decision='approved' and reviewed_by<>d.prepared_by) then raise exception 'Independent approval required' using errcode='23514'; end if;
 if exists(select 1 from public.agency_quote_lifecycle where quote_id=q.id and archived) then raise exception 'Quote archived' using errcode='40001'; end if;
 select * into b from public.ads_reporting_bindings where id=d.binding_id for share;
 if not found or not b.active or b.organization_id<>d.organization_id then raise exception 'Source access paused or changed' using errcode='40001'; end if;
 if exists(select 1 from public.monthly_client_statements where binding_id=b.id and month=d.month)
 or exists(select 1 from public.monthly_ad_reports where ad_account_id=b.ad_account_id and month=d.month and published_at is not null) then raise exception 'Account month already published' using errcode='23505'; end if;
 select * into s from public.ads_reporting_snapshots where id=d.snapshot_id;
 effective:=public.resolve_ads_month(s.id);
 if coalesce((effective->>'ready')::boolean,false) is not true then raise exception 'Monthly coverage incomplete or not verified' using errcode='23514';end if;
 s.check_status:='matched';s.daily_spend_micros:=(effective->>'amount_micros')::numeric;s.period_spend_micros:=s.daily_spend_micros;
 s.report:=s.report||jsonb_build_object('daily',effective->'daily','missingDates','[]'::jsonb,'endBoundary','exclusive');

 if d.coverage_check_id is distinct from (effective->>'coverage_check_id')::uuid then raise exception 'Coverage proof differs from preparation' using errcode='40001';end if;
 if s.account_id<>b.account_id or s.currency<>'CAD' or s.since<>d.month or s.until<>(s.since+interval '1 month'-interval '1 day')::date
 or s.check_status<>'matched' or s.period_spend_micros is null or s.period_spend_micros<>s.daily_spend_micros
 or s.report->'missingDates' is distinct from '[]'::jsonb or coalesce(s.report->>'endBoundary','') not in ('exclusive','last_day_label_verified')
 or not exists(select 1 from public.ads_source_handoffs where snapshot_id=s.id and binding_id=b.id) then raise exception 'Source is not ready' using errcode='23514'; end if;
 if q.organization_id<>d.organization_id or q.period<>d.month or q.private_snapshot->>'sourceCadMinor' is distinct from d.source_cad_minor::text
 or round(s.period_spend_micros/10000,0)::bigint<>d.source_cad_minor then raise exception 'Settlement source mismatch' using errcode='23514'; end if;
 if coalesce(q.private_snapshot->>'upstreamCnyMinor','') !~ '^[0-9]{1,10}$' or coalesce(q.private_snapshot->>'chinaFeeCnyMinor','') !~ '^[0-9]{1,10}$'
 or coalesce(q.private_snapshot->>'customerCostMinor','') !~ '^[0-9]{1,10}$' or coalesce(q.private_snapshot->>'finalMinor','') !~ '^[0-9]{1,10}$' then raise exception 'Quote totals invalid' using errcode='22023'; end if;
 upstream:=(q.private_snapshot->>'upstreamCnyMinor')::bigint;
 service:=(q.private_snapshot->>'chinaFeeCnyMinor')::bigint+(q.private_snapshot->>'customerCostMinor')::bigint;
 total:=(q.private_snapshot->>'finalMinor')::bigint;
 if total<>d.total_cny_minor or total<>upstream+service or total>9999999999 or service>9999999999 then raise exception 'Settlement totals invalid' using errcode='23514'; end if;
 select coalesce(sum(amount_minor),0) into balance from public.wallet_entries where wallet_id=w.id;
 if balance<total then raise exception 'Insufficient posted balance' using errcode='P0003'; end if;
 if exists(select 1 from jsonb_array_elements(s.report->'daily') v where coalesce(v->>'impressions','') !~ '^[0-9]{1,16}$' or coalesce(v->>'clicks','') !~ '^[0-9]{1,16}$') then raise exception 'Usage metrics invalid' using errcode='23514'; end if;
 -- Only public service-usage metrics are copied, never CAD cost, FX or upstream margins.
 select jsonb_build_object('account_name',s.account_name,'since',s.since,'until',s.until,'timezone',s.timezone,'coverage_kind',effective->>'coverage_kind',
 'impressions',sum((v->>'impressions')::numeric)::text,'clicks',sum((v->>'clicks')::numeric)::text,
 'daily',jsonb_agg(jsonb_build_object('date',v->>'date','impressions',v->>'impressions','clicks',v->>'clicks','origin',v->>'origin') order by v->>'date')) into public_usage
 from jsonb_array_elements(s.report->'daily') v;
 insert into public.monthly_client_statements(draft_id,organization_id,binding_id,wallet_id,month,upstream_cny_minor,service_cny_minor,total_cny_minor,summary_zh,usage,published_by,publication_mode,auto_release_id)
 values(d.id,d.organization_id,b.id,w.id,d.month,upstream,service,total,btrim(p_summary),public_usage,case when p_release is null then auth.uid() end,case when p_release is null then 'manual' else 'automatic_rules' end,p_release) returning id into result;
 if upstream>0 then insert into public.wallet_entries(wallet_id,organization_id,currency,kind,amount_minor,description,source_reference)
 values(w.id,w.organization_id,'CNY','ad_spend',-upstream,'月度广告及执行服务 / Monthly advertising and execution','monthly-statement:'||result::text); end if;
 if service>0 then insert into public.wallet_entries(wallet_id,organization_id,currency,kind,amount_minor,description,source_reference)
 values(w.id,w.organization_id,'CNY','service_fee',-service,'约定运营服务及其他费用 / Agreed operating and other fees','monthly-statement:'||result::text); end if;
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(case when p_release is null then auth.uid() end,'monthly_client_statement',result,'INSERT',jsonb_build_object('draft_id',d.id,'total_cny_minor',total::text,'atomic_ledger_posting',true,'execution',case when p_release is null then 'manual' else 'automatic_rules' end,'release_id',p_release));
 return result;
end $$;
create or replace function public.publish_monthly_statement(p_draft uuid,p_summary text,p_expected jsonb) returns uuid
language plpgsql security definer set search_path='' as $$
begin
 return public.post_monthly_statement_internal(p_draft,p_summary,p_expected,null);
end $$;
-- Serialize new billing disputes with wallet publication; later disputes remain normal post-publication cases.
create function public.lock_billing_dispute_wallet() returns trigger language plpgsql security definer set search_path='' as $$
begin
 if NEW.category='billing' or NEW.statement_id is not null then perform 1 from public.client_wallets where organization_id=NEW.organization_id and currency='CNY' for update;end if;
 return NEW;
end $$;
create trigger billing_dispute_wallet_lock before insert or update on public.service_requests for each row execute function public.lock_billing_dispute_wallet();
-- Source arrivals and review decisions serialize against the account/draft being released.
alter table public.ads_reporting_snapshots alter column created_at set default clock_timestamp();
create function public.lock_auto_release_source() returns trigger language plpgsql security definer set search_path='' as $$
begin
 perform 1 from public.ads_reporting_bindings where account_id=NEW.account_id for update;
 NEW.created_at:=clock_timestamp();
 return NEW;
end $$;
create trigger auto_release_source_lock before insert on public.ads_reporting_snapshots for each row execute function public.lock_auto_release_source();
create function public.reject_review_after_publication() returns trigger language plpgsql security definer set search_path='' as $$
begin
 perform 1 from public.monthly_settlement_drafts where id=NEW.draft_id for update;
 if exists(select 1 from public.monthly_client_statements where draft_id=NEW.draft_id) then raise exception 'Published statement cannot receive a new review' using errcode='40001';end if;
 return NEW;
end $$;
create trigger review_publication_guard before insert on public.monthly_settlement_reviews for each row execute function public.reject_review_after_publication();
create index auto_release_pending_jobs on public.monthly_automation_jobs(binding_id,month) where state='prepared';
create index auto_release_recent_runs on public.monthly_auto_release_runs(binding_id,created_at desc);
create index auto_release_month_sources on public.ads_reporting_snapshots(account_id,since,until,created_at desc);
create function public.release_automatic_month(p_account text,p_test_org uuid) returns jsonb
language plpgsql security definer set search_path='' as $$
declare b public.ads_reporting_bindings%rowtype;p public.monthly_auto_release_policies%rowtype;c public.monthly_automation_settings%rowtype;
 j public.monthly_automation_jobs%rowtype;d public.monthly_settlement_drafts%rowtype;q public.agency_quote_snapshots%rowtype;s public.ads_reporting_snapshots%rowtype;
 w public.client_wallets%rowtype;r uuid;statement uuid;reason text:='storage_error';proof jsonb:='[]'::jsonb;expected jsonb;ref jsonb;effective jsonb;
 cad bigint;ca bigint;upcad bigint;adcny bigint;upcny bigint;cn bigint;cost bigint;total bigint;previous bigint;available numeric;rate numeric;end_date date;key text;
begin
 select * into b from public.ads_reporting_bindings where account_id=p_account;
 if b.id is null then return jsonb_build_object('state','idle');end if;
 select * into p from public.monthly_auto_release_policies where binding_id=b.id;
 if p.binding_id is null or not p.enabled then return jsonb_build_object('state','disabled');end if;
 select * into j from public.monthly_automation_jobs x where x.binding_id=b.id and x.state='prepared' and not exists(select 1 from public.monthly_auto_release_runs v where v.job_id=x.id) order by x.month,x.created_at limit 1;
 if j.id is null then return jsonb_build_object('state','idle');end if;
 -- Wallet first, then binding/settings/policy: manual publication and refunds use the same money lock.
 select * into w from public.client_wallets where organization_id=b.organization_id and currency='CNY' for update;
 perform 1 from public.ads_reporting_bindings where id=b.id for share;
 select * into b from public.ads_reporting_bindings where id=b.id;
 select * into c from public.monthly_automation_settings where binding_id=b.id for share;
 select * into p from public.monthly_auto_release_policies where binding_id=b.id for share;
 select * into j from public.monthly_automation_jobs where id=j.id for update;
 if exists(select 1 from public.monthly_auto_release_runs where job_id=j.id) then return jsonb_build_object('state','idle');end if;
 begin
  reason:='authorization_changed';
  if b.id is null or c.binding_id is null or p.binding_id is null or not b.active or not c.enabled or not p.enabled or c.first_month is distinct from p.first_month or c.revision<>p.settings_revision or j.settings_revision<>c.revision or j.state<>'prepared'
   or j.created_at<p.authorized_at or j.month<p.first_month
   or not exists(select 1 from public.staff_members where user_id=p.authorized_by and active and role='admin')
   or not exists(select 1 from public.staff_members where user_id=j.authorized_by and active and role='admin') then raise exception 'Release blocked';end if;
  reason:='test_scope';
  if p_test_org is not null and (b.organization_id<>p_test_org or not exists(select 1 from public.organizations where id=p_test_org and name='财务流程验收企业（虚构）')) then raise exception 'Release blocked';end if;
  proof:=proof||jsonb_build_array('authorization');
  select * into d from public.monthly_settlement_drafts where id=j.draft_id for update;
  select * into q from public.agency_quote_snapshots where id=d.quote_id for update;
  select * into s from public.ads_reporting_snapshots where id=d.snapshot_id;
  reason:='scope_or_source';end_date:=(j.month+interval '1 month'-interval '1 day')::date;
  if d.id is null or d.binding_id<>b.id or d.organization_id<>b.organization_id or d.month<>j.month or d.quote_id<>j.quote_id or d.snapshot_id<>j.source_id
   or q.organization_id<>b.organization_id or q.period<>j.month or q.id is null or s.id is null or s.timezone is null or s.account_id<>p_account or s.currency<>'CAD' or s.since<>j.month or s.until<>end_date
   or end_date>=(now() at time zone s.timezone)::date
   or q.private_snapshot#>>'{automation,sourceId}' is distinct from s.id::text or q.private_snapshot#>>'{automation,bindingId}' is distinct from b.id::text
   or q.private_snapshot#>>'{automation,agreement}' is distinct from j.agreement then raise exception 'Release blocked';end if;
  effective:=public.resolve_ads_month(s.id);
  if effective->>'ready' is distinct from 'true' or coalesce(effective->>'coverage_kind','') not in ('complete_rows','aggregate_verified')
   or s.check_status<>'matched' or s.period_spend_micros is null or s.period_spend_micros<>s.daily_spend_micros
   or exists(select 1 from public.ads_reporting_snapshots newer where newer.account_id=p_account and newer.since=j.month and newer.until=end_date and newer.id<>s.id and newer.created_at>=s.created_at) then raise exception 'Release blocked';end if;
  reason:='reference_invalid';ref:=q.private_snapshot->'referenceProof';
  if coalesce(ref->>'date','') !~ '^\d{4}-\d{2}-\d{2}$' or nullif(ref->>'fetchedAt','') is null or ref->>'source' is distinct from 'Bank of Canada' or ref->>'series' is distinct from 'FXCNYCAD' or ref->>'policy' is distinct from 'month_end_last_published'
   or ref->>'billingMonth' is distinct from to_char(j.month,'YYYY-MM') or ref->>'rate' is distinct from q.private_snapshot->>'rate'
   or ref->>'date' is distinct from q.private_snapshot->>'referenceDate' or ref->>'sourceUrl' is distinct from ('https://www.bankofcanada.ca/valet/observations/FXCNYCAD/json?start_date='||j.month::text||'&end_date='||end_date::text)
   or ((ref->>'fetchedAt')::timestamptz at time zone 'America/Toronto')::date<=end_date or (ref->>'date')::date<j.month or (ref->>'date')::date>end_date or end_date-(ref->>'date')::date>7
   or coalesce(ref->>'rate','') !~ '^[0-9]{1,4}\.[0-9]{8}$' or (ref->>'rate')::numeric<=0
   or coalesce(ref->>'originalCnyCad','') !~ '^[0-9]{1,4}(\.[0-9]{1,12})?$' or (ref->>'originalCnyCad')::numeric<=0
   or round(1/(ref->>'originalCnyCad')::numeric,8)<>(ref->>'rate')::numeric or (ref->>'fetchedAt')::timestamptz>now()+interval '5 minutes' then raise exception 'Release blocked';end if;
  proof:=proof||jsonb_build_array('source_and_reference');
  reason:='rules_or_calculation';rate:=(ref->>'rate')::numeric;cad:=round(s.period_spend_micros/10000,0)::bigint;
  if q.private_snapshot->>'calculationVersion' is distinct from 'two-agency-v1' or q.private_snapshot->>'rateMode' is distinct from 'automatic'
   or q.private_snapshot->'canadaRule' is distinct from jsonb_build_object('mode','percentage','basis','platform_ad_spend','basisPoints',p.canada_bps,'fixedMinor','0','minimumMinor','0','waiveWhenZero',true)
   or q.private_snapshot->'chinaRule' is distinct from jsonb_build_object('mode','percentage','basis','upstream_total','basisPoints',p.china_bps,'fixedMinor','0','minimumMinor','0','waiveWhenZero',true)
   or q.private_snapshot->'transferRule' is distinct from jsonb_build_object('mode','markup','basisPoints',p.transfer_bps,'fixedMinor','0','bearer','customer','includedInRate',false) then raise exception 'Release blocked';end if;
  ca:=round(cad::numeric*p.canada_bps/10000,0)::bigint;upcad:=cad+ca;adcny:=round(cad*rate,0)::bigint;upcny:=round(upcad*rate,0)::bigint;
  cn:=round(upcny::numeric*p.china_bps/10000,0)::bigint;cost:=round(upcny::numeric*p.transfer_bps/10000,0)::bigint;total:=upcny+cn+cost;
  expected:=jsonb_build_object('sourceCadMinor',cad::text,'canadaFeeCadMinor',ca::text,'upstreamCadMinor',upcad::text,'adCnyMinor',adcny::text,'canadaFeeCnyMinor',(upcny-adcny)::text,'upstreamCnyMinor',upcny::text,'chinaFeeCnyMinor',cn::text,'totalCnyMinor',(upcny+cn)::text,'costMinor',cost::text,'customerCostMinor',cost::text,'agencyCostMinor','0','finalMinor',total::text);
  for key in select jsonb_object_keys(expected) loop if q.private_snapshot->key is distinct from expected->key then raise exception 'Release blocked';end if;end loop;
  if d.source_cad_minor<>cad or d.total_cny_minor<>total then raise exception 'Release blocked';end if;
  proof:=proof||jsonb_build_array('approved_rules_and_recalculation');
  reason:='conflict_or_dispute';
  if exists(select 1 from public.monthly_settlement_reviews where draft_id=d.id)
   or exists(select 1 from public.agency_quote_lifecycle where quote_id=q.id and archived)
   or exists(select 1 from public.monthly_settlement_drafts where binding_id=b.id and month=d.month and id<>d.id)
   or exists(select 1 from public.service_requests where organization_id=b.organization_id and (category='billing' or statement_id is not null) and status<>'resolved')
   or exists(select 1 from public.monthly_client_statements where binding_id=b.id and month=d.month)
   or exists(select 1 from public.monthly_ad_reports where ad_account_id=b.ad_account_id and month=d.month and published_at is not null) then raise exception 'Release blocked';end if;
  reason:='earlier_month_unsettled';
  if exists(select 1 from (select p.first_month as period union select (x.month+interval '1 month')::date from public.monthly_client_statements x where x.binding_id=b.id and x.month>=p.first_month) candidate where candidate.period<j.month and not exists(select 1 from public.monthly_client_statements x where x.binding_id=b.id and x.month=candidate.period)) then raise exception 'Release blocked';end if;
  proof:=proof||jsonb_build_array('no_conflict_dispute_or_gap');
  reason:='amount_limit';
  if total>p.max_minor then raise exception 'Release blocked';end if;
  select total_cny_minor into previous from public.monthly_client_statements where binding_id=b.id and month<j.month order by month desc limit 1;
  if previous is not null and ((previous=0 and total>0) or (previous>0 and abs(total-previous)::numeric*10000>previous::numeric*p.max_growth_bps)) then raise exception 'Release blocked';end if;
  proof:=proof||jsonb_build_array('amount_limits');
  reason:='insufficient_available_balance';
  if w.id is null then raise exception 'Release blocked';end if;
  available:=public.refund_available(w.id);
  if available<total then raise exception 'Release blocked';end if;
  proof:=proof||jsonb_build_array('available_prepaid_balance');
  insert into public.monthly_auto_release_runs(job_id,binding_id,draft_id,policy_revision,state,proof)
  values(j.id,b.id,d.id,p.revision,'passed',jsonb_build_object('version','automatic-release-v1','checks',proof,'source_id',s.id,'source_sha256',s.report->>'rawSha256','quote_id',q.id,'policy',to_jsonb(p),'calculated',expected,'reference',ref)) returning id into r;
  reason:='publication_conflict';
  statement:=public.post_monthly_statement_internal(d.id,
   (case when p_test_org is not null then '[ACCEPTANCE-TEST-NOT-PAYABLE] ' else '' end)||to_char(j.month,'YYYY-MM')||' 广告投放及执行服务、综合服务费。',q.private_snapshot,r);
  set constraints public.complete_monthly_statement_posting immediate;
  return jsonb_build_object('state','published','jobId',j.id,'draftId',d.id,'statementId',statement);
 exception when others then
  -- This subtransaction rolls back any partial statement, debit and passed proof before recording the exception.
  insert into public.monthly_auto_release_runs(job_id,binding_id,draft_id,policy_revision,state,reason,proof)
  values(j.id,b.id,j.draft_id,p.revision,'blocked',reason,jsonb_build_object('version','automatic-release-v1','completed_checks',proof,'no_publication',true,'no_debit',true)) on conflict(job_id) do nothing;
  insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(null,'monthly_auto_release_run',j.id,'INSERT',jsonb_build_object('execution','automatic_rules','outcome','manual_required','reason',reason));
  return jsonb_build_object('state','manual_required','jobId',j.id,'draftId',j.draft_id,'reason',reason);
 end;
end $$;
create function public.get_auto_release_state(p_binding uuid) returns jsonb language plpgsql stable security definer set search_path='' as $$
declare org uuid;
begin
 select organization_id into org from public.ads_reporting_bindings where id=p_binding;
 if org is null or not public.has_ops_capability('finance.read',org) then raise exception 'Forbidden' using errcode='42501';end if;
 return jsonb_build_object('policy',(select jsonb_build_object('enabled',enabled,'revision',revision,'max_minor',max_minor::text,'max_growth_bps',max_growth_bps,'canada_bps',canada_bps,'china_bps',china_bps,'transfer_bps',transfer_bps) from public.monthly_auto_release_policies where binding_id=p_binding),'runs',(select coalesce(jsonb_agg(t),'[]'::jsonb) from (select r.state,r.reason,r.draft_id,j.month from public.monthly_auto_release_runs r join public.monthly_automation_jobs j on j.id=r.job_id where r.binding_id=p_binding order by r.created_at desc limit 3)t));
end $$;
create or replace function public.list_monthly_statement_receipts(p_org uuid) returns jsonb language plpgsql stable security definer set search_path='' as $$
begin
 if not public.has_ops_capability('finance.read',p_org) then raise exception 'Forbidden' using errcode='42501';end if;
 return coalesce((select jsonb_agg(jsonb_build_object('id',id,'draft_id',draft_id,'month',month,'total_cny_minor',total_cny_minor::text,'published_at',published_at,'publication_mode',publication_mode,'auto_release_id',auto_release_id) order by published_at desc)
 from (select * from public.monthly_client_statements where organization_id=p_org order by published_at desc limit 50)s),'[]'::jsonb);
end $$;
create or replace function public.list_monthly_statement_receipts(p_org uuid,p_month date) returns jsonb language plpgsql stable security definer set search_path='' as $$
begin
 if p_month is null or extract(day from p_month)<>1 then raise exception 'First day required' using errcode='22023';end if;
 if not public.has_ops_capability('finance.read',p_org) then raise exception 'Forbidden' using errcode='42501';end if;
 return coalesce((select jsonb_agg(jsonb_build_object('id',id,'draft_id',draft_id,'month',month,'total_cny_minor',total_cny_minor::text,'published_at',published_at,'publication_mode',publication_mode,'auto_release_id',auto_release_id) order by published_at desc) from (select * from public.monthly_client_statements where organization_id=p_org and month=p_month order by published_at desc limit 50)s),'[]'::jsonb);
end $$;
revoke all on function public.post_monthly_statement_internal(uuid,text,jsonb,uuid),public.lock_billing_dispute_wallet(),public.lock_auto_release_source(),public.reject_review_after_publication(),public.configure_monthly_auto_release(uuid,boolean,integer,integer,integer,bigint,integer,text),public.release_automatic_month(text,uuid),public.get_auto_release_state(uuid) from public,anon,authenticated,service_role;
grant execute on function public.configure_monthly_auto_release(uuid,boolean,integer,integer,integer,bigint,integer,text),public.get_auto_release_state(uuid) to authenticated;
grant execute on function public.release_automatic_month(text,uuid) to service_role;
notify pgrst,'reload schema';
-- END 059_automatic_statement_release.sql

-- START 060_automatic_release_pricing_defaults.sql
-- Preview upgrade: one authoritative fee source and optional anomaly limits.

alter table public.monthly_auto_release_policies alter column max_minor drop not null,
 alter column max_growth_bps drop not null,add column rate_month date;

create function public.auto_release_effective_rates(p_org uuid,p_month date) returns jsonb
language plpgsql stable security definer set search_path='' as $$
declare s public.monthly_pricing_rates%rowtype;c public.monthly_pricing_rates%rowtype;v jsonb;
begin
 if p_month is null or extract(day from p_month)<>1 then raise exception 'Month required' using errcode='22023';end if;
 select * into s from public.monthly_pricing_rates where organization_id is null and effective_month<=p_month order by effective_month desc,revision desc limit 1;
 select * into c from public.monthly_pricing_rates where organization_id=p_org and effective_month<=p_month order by effective_month desc,revision desc limit 1;
 v:=jsonb_build_object('month',p_month,'canada_bps',coalesce(c.canada_bps,s.canada_bps,1500),'china_bps',coalesce(c.china_bps,s.china_bps,2000),'transfer_bps',coalesce(c.transfer_bps,s.transfer_bps,500),
 'sources',jsonb_build_object('canada',case when c.canada_bps is not null then 'customer' when s.canada_bps is not null then 'system' else 'default' end,'china',case when c.china_bps is not null then 'customer' when s.china_bps is not null then 'system' else 'default' end,'transfer',case when c.transfer_bps is not null then 'customer' when s.transfer_bps is not null then 'system' else 'default' end),
 'system_revision',s.revision,'customer_revision',c.revision);
 return v||jsonb_build_object('token',encode(sha256(convert_to(v::text,'UTF8')),'hex'));
end $$;
create function public.get_monthly_auto_release_rates(p_binding uuid) returns jsonb
language plpgsql stable security definer set search_path='' as $$
declare org uuid;first date;tz text;m date;
begin
 if not public.has_staff_access(array['admin']::text[]) then raise exception 'Forbidden' using errcode='42501';end if;
 select b.organization_id,c.first_month into org,first from public.ads_reporting_bindings b join public.monthly_automation_settings c on c.binding_id=b.id where b.id=p_binding and b.active;
 if org is null or first is null then raise exception 'Configure first month first' using errcode='22023';end if;
 select s.timezone into tz from public.ads_reporting_snapshots s join public.ads_reporting_bindings b on b.account_id=s.account_id where b.id=p_binding order by s.created_at desc limit 1;
 if tz is null then raise exception 'Account timezone required' using errcode='22023';end if;
 m:=greatest(first,date_trunc('month',now() at time zone tz)::date);
 return public.auto_release_effective_rates(org,m);
end $$;
create function public.configure_monthly_auto_release(p_binding uuid,p_enabled boolean,p_max bigint,p_growth integer,p_agreement text,p_rates_token text) returns integer
language plpgsql security definer set search_path='' as $$
declare c public.monthly_automation_settings%rowtype;r jsonb;v integer;
begin
 if not public.has_staff_access(array['admin']::text[]) then raise exception 'Forbidden' using errcode='42501';end if;
 perform 1 from public.ads_reporting_bindings where id=p_binding and active for update;
 if not found then raise exception 'Active binding required' using errcode='22023';end if;
 select * into c from public.monthly_automation_settings where binding_id=p_binding for share;
 if c.first_month is null or (p_enabled and not c.enabled) then raise exception 'Configure automatic preparation first' using errcode='22023';end if;
 if p_enabled is null or p_agreement is null or char_length(btrim(p_agreement)) not between 3 and 1000 then raise exception 'Explicit authorization required' using errcode='22023';end if;
 lock table public.monthly_pricing_rates in share mode;
 r:=public.get_monthly_auto_release_rates(p_binding);
 if p_rates_token is distinct from r->>'token' then raise exception 'Displayed rates changed; refresh before authorizing' using errcode='40001';end if;
 insert into public.monthly_auto_release_policies(binding_id,enabled,settings_revision,first_month,canada_bps,china_bps,transfer_bps,max_minor,max_growth_bps,agreement,authorized_by,rate_month)
 values(p_binding,p_enabled,c.revision,c.first_month,(r->>'canada_bps')::integer,(r->>'china_bps')::integer,(r->>'transfer_bps')::integer,p_max,p_growth,btrim(p_agreement),auth.uid(),(r->>'month')::date)
 on conflict(binding_id) do update set enabled=excluded.enabled,settings_revision=excluded.settings_revision,first_month=excluded.first_month,canada_bps=excluded.canada_bps,china_bps=excluded.china_bps,transfer_bps=excluded.transfer_bps,max_minor=excluded.max_minor,max_growth_bps=excluded.max_growth_bps,agreement=excluded.agreement,authorized_by=excluded.authorized_by,authorized_at=now(),rate_month=excluded.rate_month,revision=public.monthly_auto_release_policies.revision+1 returning revision into v;
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'monthly_auto_release_policy',p_binding,'UPDATE',jsonb_build_object('enabled',p_enabled,'revision',v,'authorization','automatic_publication_and_prepaid_debit','max_minor',p_max::text,'max_growth_bps',p_growth,'effective_rates',r,'agreement',btrim(p_agreement)));
 return v;
end $$;
-- Compatibility for older deployed clients: supplied fees can never override authoritative rates.
create or replace function public.configure_monthly_auto_release(p_binding uuid,p_enabled boolean,p_canada integer,p_china integer,p_transfer integer,p_max bigint,p_growth integer,p_agreement text) returns integer
language plpgsql security definer set search_path='' as $$
declare r jsonb;
begin
 r:=public.get_monthly_auto_release_rates(p_binding);
 if p_canada is distinct from (r->>'canada_bps')::integer or p_china is distinct from (r->>'china_bps')::integer or p_transfer is distinct from (r->>'transfer_bps')::integer then raise exception 'Fees must match authoritative pricing settings' using errcode='22023';end if;
 return public.configure_monthly_auto_release(p_binding,p_enabled,p_max,p_growth,p_agreement,r->>'token');
end $$;
create or replace function public.release_automatic_month(p_account text,p_test_org uuid) returns jsonb
language plpgsql security definer set search_path='' as $$
declare b public.ads_reporting_bindings%rowtype;p public.monthly_auto_release_policies%rowtype;c public.monthly_automation_settings%rowtype;
 j public.monthly_automation_jobs%rowtype;d public.monthly_settlement_drafts%rowtype;q public.agency_quote_snapshots%rowtype;s public.ads_reporting_snapshots%rowtype;
 w public.client_wallets%rowtype;r uuid;statement uuid;reason text:='storage_error';proof jsonb:='[]'::jsonb;expected jsonb;ref jsonb;effective jsonb;
 cad bigint;ca bigint;upcad bigint;adcny bigint;upcny bigint;cn bigint;cost bigint;total bigint;previous bigint;available numeric;rate numeric;end_date date;key text;
begin
 select * into b from public.ads_reporting_bindings where account_id=p_account;
 if b.id is null then return jsonb_build_object('state','idle');end if;
 select * into p from public.monthly_auto_release_policies where binding_id=b.id;
 if p.binding_id is null or not p.enabled then return jsonb_build_object('state','disabled');end if;
 select * into j from public.monthly_automation_jobs x where x.binding_id=b.id and x.state='prepared' and not exists(select 1 from public.monthly_auto_release_runs v where v.job_id=x.id) order by x.month,x.created_at limit 1;
 if j.id is null then return jsonb_build_object('state','idle');end if;
 -- Wallet first, then binding/settings/policy: manual publication and refunds use the same money lock.
 select * into w from public.client_wallets where organization_id=b.organization_id and currency='CNY' for update;
 perform 1 from public.ads_reporting_bindings where id=b.id for share;
 select * into b from public.ads_reporting_bindings where id=b.id;
 select * into c from public.monthly_automation_settings where binding_id=b.id for share;
 select * into p from public.monthly_auto_release_policies where binding_id=b.id for share;
 select * into j from public.monthly_automation_jobs where id=j.id for update;
 if exists(select 1 from public.monthly_auto_release_runs where job_id=j.id) then return jsonb_build_object('state','idle');end if;
 begin
  reason:='authorization_changed';
  if b.id is null or c.binding_id is null or p.binding_id is null or not b.active or not c.enabled or not p.enabled or c.first_month is distinct from p.first_month or c.revision<>p.settings_revision or j.settings_revision<>c.revision or j.state<>'prepared'
   or j.created_at<p.authorized_at or j.month<p.first_month
   or not exists(select 1 from public.staff_members where user_id=p.authorized_by and active and role='admin')
   or not exists(select 1 from public.staff_members where user_id=j.authorized_by and active and role='admin') then raise exception 'Release blocked';end if;
  reason:='test_scope';
  if p_test_org is not null and (b.organization_id<>p_test_org or not exists(select 1 from public.organizations where id=p_test_org and name='财务流程验收企业（虚构）')) then raise exception 'Release blocked';end if;
  proof:=proof||jsonb_build_array('authorization');
  select * into d from public.monthly_settlement_drafts where id=j.draft_id for update;
  select * into q from public.agency_quote_snapshots where id=d.quote_id for update;
  select * into s from public.ads_reporting_snapshots where id=d.snapshot_id;
  reason:='scope_or_source';end_date:=(j.month+interval '1 month'-interval '1 day')::date;
  if d.id is null or d.binding_id<>b.id or d.organization_id<>b.organization_id or d.month<>j.month or d.quote_id<>j.quote_id or d.snapshot_id<>j.source_id
   or q.organization_id<>b.organization_id or q.period<>j.month or q.id is null or s.id is null or s.timezone is null or s.account_id<>p_account or s.currency<>'CAD' or s.since<>j.month or s.until<>end_date
   or end_date>=(now() at time zone s.timezone)::date
   or q.private_snapshot#>>'{automation,sourceId}' is distinct from s.id::text or q.private_snapshot#>>'{automation,bindingId}' is distinct from b.id::text
   or q.private_snapshot#>>'{automation,agreement}' is distinct from j.agreement then raise exception 'Release blocked';end if;
  effective:=public.resolve_ads_month(s.id);
  if effective->>'ready' is distinct from 'true' or coalesce(effective->>'coverage_kind','') not in ('complete_rows','aggregate_verified')
   or s.check_status<>'matched' or s.period_spend_micros is null or s.period_spend_micros<>s.daily_spend_micros
   or exists(select 1 from public.ads_reporting_snapshots newer where newer.account_id=p_account and newer.since=j.month and newer.until=end_date and newer.id<>s.id and newer.created_at>=s.created_at) then raise exception 'Release blocked';end if;
  reason:='reference_invalid';ref:=q.private_snapshot->'referenceProof';
  if coalesce(ref->>'date','') !~ '^\d{4}-\d{2}-\d{2}$' or nullif(ref->>'fetchedAt','') is null or ref->>'source' is distinct from 'Bank of Canada' or ref->>'series' is distinct from 'FXCNYCAD' or ref->>'policy' is distinct from 'month_end_last_published'
   or ref->>'billingMonth' is distinct from to_char(j.month,'YYYY-MM') or ref->>'rate' is distinct from q.private_snapshot->>'rate'
   or ref->>'date' is distinct from q.private_snapshot->>'referenceDate' or ref->>'sourceUrl' is distinct from ('https://www.bankofcanada.ca/valet/observations/FXCNYCAD/json?start_date='||j.month::text||'&end_date='||end_date::text)
   or ((ref->>'fetchedAt')::timestamptz at time zone 'America/Toronto')::date<=end_date or (ref->>'date')::date<j.month or (ref->>'date')::date>end_date or end_date-(ref->>'date')::date>7
   or coalesce(ref->>'rate','') !~ '^[0-9]{1,4}\.[0-9]{8}$' or (ref->>'rate')::numeric<=0
   or coalesce(ref->>'originalCnyCad','') !~ '^[0-9]{1,4}(\.[0-9]{1,12})?$' or (ref->>'originalCnyCad')::numeric<=0
   or round(1/(ref->>'originalCnyCad')::numeric,8)<>(ref->>'rate')::numeric or (ref->>'fetchedAt')::timestamptz>now()+interval '5 minutes' then raise exception 'Release blocked';end if;
  proof:=proof||jsonb_build_array('source_and_reference');
  reason:='rates_changed';
  lock table public.monthly_pricing_rates in share mode;
  expected:=public.auto_release_effective_rates(b.organization_id,j.month);
  if (expected->>'canada_bps')::integer is distinct from p.canada_bps or (expected->>'china_bps')::integer is distinct from p.china_bps or (expected->>'transfer_bps')::integer is distinct from p.transfer_bps then raise exception 'Release blocked';end if;
  reason:='rules_or_calculation';rate:=(ref->>'rate')::numeric;cad:=round(s.period_spend_micros/10000,0)::bigint;
  if q.private_snapshot->>'calculationVersion' is distinct from 'two-agency-v1' or q.private_snapshot->>'rateMode' is distinct from 'automatic'
   or q.private_snapshot->'canadaRule' is distinct from jsonb_build_object('mode','percentage','basis','platform_ad_spend','basisPoints',p.canada_bps,'fixedMinor','0','minimumMinor','0','waiveWhenZero',true)
   or q.private_snapshot->'chinaRule' is distinct from jsonb_build_object('mode','percentage','basis','upstream_total','basisPoints',p.china_bps,'fixedMinor','0','minimumMinor','0','waiveWhenZero',true)
   or q.private_snapshot->'transferRule' is distinct from jsonb_build_object('mode','markup','basisPoints',p.transfer_bps,'fixedMinor','0','bearer','customer','includedInRate',false) then raise exception 'Release blocked';end if;
  ca:=round(cad::numeric*p.canada_bps/10000,0)::bigint;upcad:=cad+ca;adcny:=round(cad*rate,0)::bigint;upcny:=round(upcad*rate,0)::bigint;
  cn:=round(upcny::numeric*p.china_bps/10000,0)::bigint;cost:=round(upcny::numeric*p.transfer_bps/10000,0)::bigint;total:=upcny+cn+cost;
  expected:=jsonb_build_object('sourceCadMinor',cad::text,'canadaFeeCadMinor',ca::text,'upstreamCadMinor',upcad::text,'adCnyMinor',adcny::text,'canadaFeeCnyMinor',(upcny-adcny)::text,'upstreamCnyMinor',upcny::text,'chinaFeeCnyMinor',cn::text,'totalCnyMinor',(upcny+cn)::text,'costMinor',cost::text,'customerCostMinor',cost::text,'agencyCostMinor','0','finalMinor',total::text);
  for key in select jsonb_object_keys(expected) loop if q.private_snapshot->key is distinct from expected->key then raise exception 'Release blocked';end if;end loop;
  if d.source_cad_minor<>cad or d.total_cny_minor<>total then raise exception 'Release blocked';end if;
  proof:=proof||jsonb_build_array('approved_rules_and_recalculation');
  reason:='conflict_or_dispute';
  if exists(select 1 from public.monthly_settlement_reviews where draft_id=d.id)
   or exists(select 1 from public.agency_quote_lifecycle where quote_id=q.id and archived)
   or exists(select 1 from public.monthly_settlement_drafts where binding_id=b.id and month=d.month and id<>d.id)
   or exists(select 1 from public.service_requests where organization_id=b.organization_id and (category='billing' or statement_id is not null) and status<>'resolved')
   or exists(select 1 from public.monthly_client_statements where binding_id=b.id and month=d.month)
   or exists(select 1 from public.monthly_ad_reports where ad_account_id=b.ad_account_id and month=d.month and published_at is not null) then raise exception 'Release blocked';end if;
  reason:='earlier_month_unsettled';
  if exists(select 1 from (select p.first_month as period union select (x.month+interval '1 month')::date from public.monthly_client_statements x where x.binding_id=b.id and x.month>=p.first_month) candidate where candidate.period<j.month and not exists(select 1 from public.monthly_client_statements x where x.binding_id=b.id and x.month=candidate.period)) then raise exception 'Release blocked';end if;
  proof:=proof||jsonb_build_array('no_conflict_dispute_or_gap');
  reason:='amount_limit';
  if p.max_minor is not null and total>p.max_minor then raise exception 'Release blocked';end if;
  select total_cny_minor into previous from public.monthly_client_statements where binding_id=b.id and month<j.month order by month desc limit 1;
  if p.max_growth_bps is not null and previous is not null and ((previous=0 and total>0) or (previous>0 and abs(total-previous)::numeric*10000>previous::numeric*p.max_growth_bps)) then raise exception 'Release blocked';end if;
  proof:=proof||jsonb_build_array('amount_limits');
  reason:='insufficient_available_balance';
  if w.id is null then raise exception 'Release blocked';end if;
  available:=public.refund_available(w.id);
  if available<total then raise exception 'Release blocked';end if;
  proof:=proof||jsonb_build_array('available_prepaid_balance');
  insert into public.monthly_auto_release_runs(job_id,binding_id,draft_id,policy_revision,state,proof)
  values(j.id,b.id,d.id,p.revision,'passed',jsonb_build_object('version','automatic-release-v1','checks',proof,'source_id',s.id,'source_sha256',s.report->>'rawSha256','quote_id',q.id,'policy',to_jsonb(p),'calculated',expected,'reference',ref)) returning id into r;
  reason:='publication_conflict';
  statement:=public.post_monthly_statement_internal(d.id,
   (case when p_test_org is not null then '[ACCEPTANCE-TEST-NOT-PAYABLE] ' else '' end)||to_char(j.month,'YYYY-MM')||' 广告投放及执行服务、综合服务费。',q.private_snapshot,r);
  set constraints public.complete_monthly_statement_posting immediate;
  return jsonb_build_object('state','published','jobId',j.id,'draftId',d.id,'statementId',statement);
 exception when others then
  -- This subtransaction rolls back any partial statement, debit and passed proof before recording the exception.
  insert into public.monthly_auto_release_runs(job_id,binding_id,draft_id,policy_revision,state,reason,proof)
  values(j.id,b.id,j.draft_id,p.revision,'blocked',reason,jsonb_build_object('version','automatic-release-v1','completed_checks',proof,'no_publication',true,'no_debit',true)) on conflict(job_id) do nothing;
  insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(null,'monthly_auto_release_run',j.id,'INSERT',jsonb_build_object('execution','automatic_rules','outcome','manual_required','reason',reason));
  return jsonb_build_object('state','manual_required','jobId',j.id,'draftId',j.draft_id,'reason',reason);
 end;
end $$;
create or replace function public.get_auto_release_state(p_binding uuid) returns jsonb language plpgsql stable security definer set search_path='' as $$
declare org uuid;
begin
 select organization_id into org from public.ads_reporting_bindings where id=p_binding;
 if org is null or not public.has_ops_capability('finance.read',org) then raise exception 'Forbidden' using errcode='42501';end if;
 return jsonb_build_object('policy',(select jsonb_build_object('enabled',enabled,'revision',revision,'max_minor',max_minor::text,'max_growth_bps',max_growth_bps,'canada_bps',canada_bps,'china_bps',china_bps,'transfer_bps',transfer_bps) from public.monthly_auto_release_policies where binding_id=p_binding),'runs',(select coalesce(jsonb_agg(t),'[]'::jsonb) from (select r.state,r.reason,r.draft_id,j.month from public.monthly_auto_release_runs r join public.monthly_automation_jobs j on j.id=r.job_id where r.binding_id=p_binding order by r.created_at desc limit 3)t));
end $$;
revoke all on function public.auto_release_effective_rates(uuid,date),public.get_monthly_auto_release_rates(uuid),public.configure_monthly_auto_release(uuid,boolean,bigint,integer,text,text) from public,anon,authenticated,service_role;
grant execute on function public.get_monthly_auto_release_rates(uuid),public.configure_monthly_auto_release(uuid,boolean,bigint,integer,text,text) to authenticated;
notify pgrst,'reload schema';
-- END 060_automatic_release_pricing_defaults.sql

-- START 061_monthly_source_stabilization.sql
-- Preview: delayed repeated source verification; no account/global activation.

alter table public.monthly_automation_jobs add column verified_fingerprint text;
create table public.monthly_source_observations(id bigint generated always as identity primary key,job_id uuid not null references public.monthly_automation_jobs(id),fingerprint text not null,observed_at timestamptz not null default clock_timestamp(),raw_sha256 text not null,report jsonb not null);
create index monthly_source_observations_job on public.monthly_source_observations(job_id,id desc);
alter table public.monthly_source_observations enable row level security;
revoke all on public.monthly_source_observations from public,anon,authenticated,service_role;
create trigger immutable_monthly_observation before update or delete on public.monthly_source_observations for each row execute function public.lock_posted_money();
create function public.monthly_source_fingerprint(p jsonb) returns text language sql immutable set search_path='' as $$
 select encode(sha256(convert_to(jsonb_build_object('account',p->'account','since',p->'since','until',p->'until','check',p->'check','dailySpendMicros',p->'dailySpendMicros','periodSpendMicros',p->'periodSpendMicros','missingDates',p->'missingDates','startBoundary',p->'startBoundary','endBoundary',p->'endBoundary','daily',(select jsonb_agg(jsonb_build_object('date',x->>'date','spendMicros',x->>'spendMicros','impressions',x->>'impressions','clicks',x->>'clicks') order by x->>'date') from jsonb_array_elements(p->'daily')x))::text,'UTF8')),'hex')
$$;
create function public.monthly_source_rows_valid(p jsonb,p_month date) returns boolean language sql immutable set search_path='' as $$
 select coalesce(jsonb_typeof(p->'daily')='array' and coalesce(p->>'periodSpendMicros','') ~ '^[0-9]{1,30}$' and (select count(*)=extract(day from (p_month+interval '1 month'-interval '1 day')) and count(distinct x->>'date')=count(*) and bool_and((x->>'date')::date>=p_month and (x->>'date')::date<(p_month+interval '1 month')::date and coalesce(x->>'spendMicros','') ~ '^[0-9]{1,30}$') and sum((x->>'spendMicros')::numeric)=(p->>'periodSpendMicros')::numeric from jsonb_array_elements(p->'daily')x),false)
$$;
create function public.observe_monthly_source(p_job uuid,p_lease uuid,p_report jsonb) returns jsonb language plpgsql security definer set search_path='' as $$
declare j public.monthly_automation_jobs%rowtype;b public.ads_reporting_bindings%rowtype;last public.monthly_source_observations%rowtype;fp text;n integer;closed_at timestamptz;
begin
 select * into j from public.monthly_automation_jobs where id=p_job for update;
 if j.id is null or j.state<>'running' or j.lease_token is distinct from p_lease or j.lease_until<=now() then raise exception 'Lease expired' using errcode='40001';end if;
 select * into b from public.ads_reporting_bindings where id=j.binding_id;
 closed_at:=((j.month+interval '1 month')::timestamp at time zone (p_report#>>'{account,timezone}'));
 if not public.monthly_source_rows_valid(p_report,j.month) or closed_at is null or now()<closed_at+interval '6 hours' or p_report#>>'{account,id}' is distinct from b.account_id or p_report#>>'{account,currency_code}' is distinct from 'CAD'
 or p_report->>'since' is distinct from j.month::text or p_report->>'until' is distinct from (j.month+interval '1 month'-interval '1 day')::date::text
 or p_report->>'check' is distinct from 'matched' or p_report->>'dailySpendMicros' is distinct from p_report->>'periodSpendMicros' or nullif(p_report->>'periodSpendMicros','') is null
 or p_report->'missingDates' is distinct from '[]'::jsonb or jsonb_typeof(p_report->'daily') is distinct from 'array' or jsonb_array_length(p_report->'daily')=0 or coalesce(p_report->>'rawSha256','') !~ '^[a-f0-9]{64}$' then raise exception 'Complete closed source required' using errcode='22023';end if;
 fp:=public.monthly_source_fingerprint(p_report);
 select * into last from public.monthly_source_observations where job_id=j.id order by id desc limit 1;
 if last.id is not null and clock_timestamp()<last.observed_at+interval '12 hours' then
 update public.monthly_automation_jobs set state='retry',attempts=0,available_at=last.observed_at+interval '12 hours',error_code='source_stabilizing',lease_token=null,lease_until=null where id=j.id;
 return jsonb_build_object('state','awaiting_source','jobId',j.id);end if;
 insert into public.monthly_source_observations(job_id,fingerprint,raw_sha256,report) values(j.id,fp,p_report->>'rawSha256',p_report);
 if last.fingerprint=fp and last.observed_at<=clock_timestamp()-interval '12 hours' then
 update public.monthly_automation_jobs set verified_fingerprint=fp,error_code=null where id=j.id;
 return jsonb_build_object('state','stable','jobId',j.id);end if;
 select count(*) into n from public.monthly_source_observations where job_id=j.id;
 update public.monthly_automation_jobs set state=case when n>=5 then 'failed' else 'retry' end,attempts=case when n>=5 then 5 else 0 end,available_at=clock_timestamp()+interval '12 hours',error_code=case when n>=5 then 'source_not_stable' else 'source_stabilizing' end,verified_fingerprint=null,lease_token=null,lease_until=null,updated_at=now() where id=j.id;
 return jsonb_build_object('state',case when n>=5 then 'manual_required' else 'awaiting_source' end,'jobId',j.id,'reason',case when n>=5 then 'source_not_stable' else 'source_stabilizing' end);
end $$;
alter function public.complete_monthly_automation(uuid,uuid,jsonb,jsonb) rename to complete_monthly_automation_verified_core;
revoke all on function public.complete_monthly_automation_verified_core(uuid,uuid,jsonb,jsonb) from public,anon,authenticated,service_role;
create function public.complete_monthly_automation(p_job uuid,p_lease uuid,p_report jsonb,p_snapshot jsonb) returns jsonb language plpgsql security definer set search_path='' as $$
declare j public.monthly_automation_jobs%rowtype;
begin
 select * into j from public.monthly_automation_jobs where id=p_job for update;
 if j.verified_fingerprint is null or j.verified_fingerprint is distinct from public.monthly_source_fingerprint(p_report) then raise exception 'Repeated source verification required' using errcode='23514';end if;
 return public.complete_monthly_automation_verified_core(p_job,p_lease,p_report,p_snapshot);
end $$;
create table public.monthly_statement_rechecks(statement_id uuid primary key references public.monthly_client_statements(id),checked_at timestamptz,lease_token uuid,lease_until timestamptz,error_code text);
create table public.monthly_statement_differences(id uuid primary key default gen_random_uuid(),statement_id uuid not null references public.monthly_client_statements(id),fingerprint text not null,original_micros numeric not null,observed_micros numeric not null,report jsonb not null,created_at timestamptz not null default clock_timestamp(),unique(statement_id,fingerprint));
alter table public.monthly_statement_rechecks enable row level security;
alter table public.monthly_statement_differences enable row level security;
revoke all on public.monthly_statement_rechecks,public.monthly_statement_differences from public,anon,authenticated,service_role;
create trigger immutable_statement_difference before update or delete on public.monthly_statement_differences for each row execute function public.lock_posted_money();
create function public.claim_statement_recheck(p_account text) returns jsonb language plpgsql security definer set search_path='' as $$
declare s public.monthly_client_statements%rowtype;b public.ads_reporting_bindings%rowtype;t uuid:=gen_random_uuid();r uuid;
begin
 select * into b from public.ads_reporting_bindings where account_id=p_account and active;
 if b.id is null then return null;end if;
 insert into public.monthly_statement_rechecks(statement_id) select id from public.monthly_client_statements where binding_id=b.id and publication_mode='automatic_rules' and published_at>=now()-interval '90 days' on conflict do nothing;
 select x.statement_id into r from public.monthly_statement_rechecks x join public.monthly_client_statements y on y.id=x.statement_id where y.binding_id=b.id and (x.checked_at is null or x.checked_at<=now()-interval '24 hours') and (x.lease_until is null or x.lease_until<=now()) and y.published_at>=now()-interval '90 days' order by x.checked_at nulls first,y.month for update of x skip locked limit 1;
 if r is null then return null;end if;
 update public.monthly_statement_rechecks set lease_token=t,lease_until=now()+interval '5 minutes' where statement_id=r;
 select * into s from public.monthly_client_statements where id=r;
 return jsonb_build_object('statementId',r,'accountId',b.account_id,'month',to_char(s.month,'YYYY-MM'),'leaseToken',t);
end $$;
create function public.record_statement_recheck(p_statement uuid,p_lease uuid,p_report jsonb) returns jsonb language plpgsql security definer set search_path='' as $$
declare s public.monthly_client_statements%rowtype;d public.monthly_settlement_drafts%rowtype;old public.ads_reporting_snapshots%rowtype;r public.monthly_statement_rechecks%rowtype;fp text;amount numeric;
begin
 select * into s from public.monthly_client_statements where id=p_statement;
 perform 1 from public.client_wallets where id=s.wallet_id for update;
 select * into r from public.monthly_statement_rechecks where statement_id=p_statement for update;
 if r.statement_id is null or r.lease_token is distinct from p_lease or r.lease_until<=now() then raise exception 'Lease expired' using errcode='40001';end if;
 if p_report is null then update public.monthly_statement_rechecks set checked_at=now(),error_code='source_unavailable',lease_token=null,lease_until=null where statement_id=p_statement;return jsonb_build_object('state','unconfirmed');end if;
 select * into d from public.monthly_settlement_drafts where id=s.draft_id;
 select * into old from public.ads_reporting_snapshots where id=d.snapshot_id;
 if not public.monthly_source_rows_valid(p_report,s.month) or p_report#>>'{account,id}' is distinct from old.account_id or p_report#>>'{account,currency_code}' is distinct from old.currency or p_report#>>'{account,timezone}' is distinct from old.timezone or p_report->>'since' is distinct from old.since::text or p_report->>'until' is distinct from old.until::text or p_report->>'check' is distinct from 'matched' or p_report->>'dailySpendMicros' is distinct from p_report->>'periodSpendMicros' or nullif(p_report->>'periodSpendMicros','') is null or p_report->'missingDates' is distinct from '[]'::jsonb then raise exception 'Complete same-period source required' using errcode='22023';end if;
 fp:=public.monthly_source_fingerprint(p_report);amount:=(p_report->>'periodSpendMicros')::numeric;
 update public.monthly_statement_rechecks set checked_at=now(),error_code=null,lease_token=null,lease_until=null where statement_id=p_statement;
 if fp is distinct from public.monthly_source_fingerprint(old.report) then
 insert into public.monthly_statement_differences(statement_id,fingerprint,original_micros,observed_micros,report) values(p_statement,fp,old.period_spend_micros,amount,p_report) on conflict do nothing;
 return jsonb_build_object('state','manual_required','statementId',s.id,'reason','posted_source_changed');end if;
 return jsonb_build_object('state','idle');
end $$;
create function public.get_monthly_verification_state(p_binding uuid) returns jsonb language plpgsql stable security definer set search_path='' as $$
declare org uuid;
begin
 select organization_id into org from public.ads_reporting_bindings where id=p_binding;
 if org is null or not public.has_ops_capability('finance.read',org) then raise exception 'Forbidden' using errcode='42501';end if;
 return jsonb_build_object('monitoring',(select coalesce(jsonb_agg(t),'[]') from (select x.checked_at,x.error_code from public.monthly_statement_rechecks x join public.monthly_client_statements y on y.id=x.statement_id where y.binding_id=p_binding order by x.checked_at desc nulls last limit 3)t),'jobs',(select coalesce(jsonb_agg(t),'[]') from (select j.id,j.month,j.state,j.error_code,j.available_at,(select count(*) from public.monthly_source_observations o where o.job_id=j.id)::integer as reads from public.monthly_automation_jobs j where binding_id=p_binding order by month desc limit 3)t),'differences',(select coalesce(jsonb_agg(t),'[]') from (select x.id,x.statement_id,s.month,x.original_micros::text,x.observed_micros::text,x.created_at from public.monthly_statement_differences x join public.monthly_client_statements s on s.id=x.statement_id where s.binding_id=p_binding order by x.created_at desc limit 20)t));
end $$;
create or replace function public.claim_monthly_automation(p_account text) returns jsonb
language plpgsql security definer set search_path='' as $$
declare j public.monthly_automation_jobs%rowtype;bound public.ads_reporting_bindings%rowtype;token uuid:=gen_random_uuid();r jsonb;
begin
 -- Grants, rather than forged staff JWTs, authorize the worker.
 insert into public.monthly_automation_jobs(binding_id,month,settings_revision,agreement,authorized_by)
 select b.id,date_trunc('month',now() at time zone s.timezone)::date-interval '1 month',c.revision,c.agreement,c.authorized_by
 from public.monthly_automation_settings c join public.ads_reporting_bindings b on b.id=c.binding_id
 join public.staff_members a on a.user_id=c.authorized_by and a.active and a.role='admin'
 join lateral(select timezone from public.ads_reporting_snapshots where account_id=b.account_id order by created_at desc limit 1)s on true
 where c.enabled and b.active and b.account_id=p_account and now()>=(date_trunc('month',now() at time zone s.timezone) at time zone s.timezone)+interval '6 hours' and (c.first_month is null or (date_trunc('month',now() at time zone s.timezone)::date-interval '1 month')::date>=c.first_month) on conflict(binding_id,month) do update set state='pending',settings_revision=excluded.settings_revision,agreement=excluded.agreement,authorized_by=excluded.authorized_by,attempts=0,available_at=now(),error_code=null where public.monthly_automation_jobs.state='cancelled';
 update public.monthly_automation_jobs set state='failed',error_code='attempts_exhausted',lease_token=null,lease_until=null where state='running' and lease_until<now() and attempts>=5;
 select q.* into j from public.monthly_automation_jobs q join public.monthly_automation_settings c on c.binding_id=q.binding_id and c.enabled and c.revision=q.settings_revision
 join public.ads_reporting_bindings b on b.id=q.binding_id and b.active and b.account_id=p_account
 join public.staff_members a on a.user_id=q.authorized_by and a.active and a.role='admin'
 where (c.first_month is null or q.month>=c.first_month) and q.attempts<5 and q.available_at<=now() and (q.state in ('pending','retry') or (q.state='running' and q.lease_until<now()))
 order by q.month,q.created_at for update of q skip locked limit 1;
 if not found then return null;end if;
 update public.monthly_automation_jobs set state='running',attempts=attempts+1,lease_token=token,lease_until=now()+interval '5 minutes',updated_at=now() where id=j.id;
 select * into bound from public.ads_reporting_bindings where id=j.binding_id;
 select jsonb_build_object('id',j.id,'bindingId',bound.id,'organizationId',bound.organization_id,'accountId',bound.account_id,'month',to_char(j.month,'YYYY-MM'),'agreement',j.agreement,'leaseToken',token,
 'systemRate',(select to_jsonb(x) from (select revision,organization_id,effective_month,canada_bps,china_bps,transfer_bps from public.monthly_pricing_rates where organization_id is null and effective_month<=j.month order by effective_month desc,revision desc limit 1)x),
 'customerRate',(select to_jsonb(x) from (select revision,organization_id,effective_month,canada_bps,china_bps,transfer_bps from public.monthly_pricing_rates where organization_id=bound.organization_id and effective_month<=j.month order by effective_month desc,revision desc limit 1)x)) into r;
 return r;
end $$;
create or replace function public.release_automatic_month(p_account text,p_test_org uuid) returns jsonb
language plpgsql security definer set search_path='' as $$
declare b public.ads_reporting_bindings%rowtype;p public.monthly_auto_release_policies%rowtype;c public.monthly_automation_settings%rowtype;
 j public.monthly_automation_jobs%rowtype;d public.monthly_settlement_drafts%rowtype;q public.agency_quote_snapshots%rowtype;s public.ads_reporting_snapshots%rowtype;
 w public.client_wallets%rowtype;r uuid;statement uuid;reason text:='storage_error';proof jsonb:='[]'::jsonb;expected jsonb;ref jsonb;effective jsonb;
 cad bigint;ca bigint;upcad bigint;adcny bigint;upcny bigint;cn bigint;cost bigint;total bigint;previous bigint;available numeric;rate numeric;end_date date;key text;
begin
 select * into b from public.ads_reporting_bindings where account_id=p_account;
 if b.id is null then return jsonb_build_object('state','idle');end if;
 select * into p from public.monthly_auto_release_policies where binding_id=b.id;
 if p.binding_id is null or not p.enabled then return jsonb_build_object('state','disabled');end if;
 select * into j from public.monthly_automation_jobs x where x.binding_id=b.id and x.state='prepared' and not exists(select 1 from public.monthly_auto_release_runs v where v.job_id=x.id) order by x.month,x.created_at limit 1;
 if j.id is null then return jsonb_build_object('state','idle');end if;
 -- Wallet first, then binding/settings/policy: manual publication and refunds use the same money lock.
 select * into w from public.client_wallets where organization_id=b.organization_id and currency='CNY' for update;
 perform 1 from public.ads_reporting_bindings where id=b.id for share;
 select * into b from public.ads_reporting_bindings where id=b.id;
 select * into c from public.monthly_automation_settings where binding_id=b.id for share;
 select * into p from public.monthly_auto_release_policies where binding_id=b.id for share;
 select * into j from public.monthly_automation_jobs where id=j.id for update;
 if exists(select 1 from public.monthly_auto_release_runs where job_id=j.id) then return jsonb_build_object('state','idle');end if;
 begin
  reason:='authorization_changed';
  if b.id is null or c.binding_id is null or p.binding_id is null or not b.active or not c.enabled or not p.enabled or c.first_month is distinct from p.first_month or c.revision<>p.settings_revision or j.settings_revision<>c.revision or j.state<>'prepared'
   or j.created_at<p.authorized_at or j.month<p.first_month
   or not exists(select 1 from public.staff_members where user_id=p.authorized_by and active and role='admin')
   or not exists(select 1 from public.staff_members where user_id=j.authorized_by and active and role='admin') then raise exception 'Release blocked';end if;
  reason:='test_scope';
  if p_test_org is not null and (b.organization_id<>p_test_org or not exists(select 1 from public.organizations where id=p_test_org and name='财务流程验收企业（虚构）')) then raise exception 'Release blocked';end if;
  proof:=proof||jsonb_build_array('authorization');
  select * into d from public.monthly_settlement_drafts where id=j.draft_id for update;
  select * into q from public.agency_quote_snapshots where id=d.quote_id for update;
  select * into s from public.ads_reporting_snapshots where id=d.snapshot_id;
  reason:='scope_or_source';end_date:=(j.month+interval '1 month'-interval '1 day')::date;
  if d.id is null or d.binding_id<>b.id or d.organization_id<>b.organization_id or d.month<>j.month or d.quote_id<>j.quote_id or d.snapshot_id<>j.source_id
   or q.organization_id<>b.organization_id or q.period<>j.month or q.id is null or s.id is null or s.timezone is null or s.account_id<>p_account or s.currency<>'CAD' or s.since<>j.month or s.until<>end_date
   or end_date>=(now() at time zone s.timezone)::date
   or q.private_snapshot#>>'{automation,sourceId}' is distinct from s.id::text or q.private_snapshot#>>'{automation,bindingId}' is distinct from b.id::text
   or q.private_snapshot#>>'{automation,agreement}' is distinct from j.agreement then raise exception 'Release blocked';end if;
  effective:=public.resolve_ads_month(s.id);
  if effective->>'ready' is distinct from 'true' or coalesce(effective->>'coverage_kind','') not in ('complete_rows','aggregate_verified')
   or s.check_status<>'matched' or s.period_spend_micros is null or s.period_spend_micros<>s.daily_spend_micros
   or exists(select 1 from public.ads_reporting_snapshots newer where newer.account_id=p_account and newer.since=j.month and newer.until=end_date and newer.id<>s.id and newer.created_at>=s.created_at) then raise exception 'Release blocked';end if;
  reason:='source_verification_required';
  if j.verified_fingerprint is null or j.verified_fingerprint is distinct from public.monthly_source_fingerprint(s.report) then raise exception 'Release blocked';end if;
  reason:='posted_source_changed';
  if exists(select 1 from public.monthly_statement_differences x join public.monthly_client_statements y on y.id=x.statement_id where y.binding_id=b.id) then raise exception 'Release blocked';end if;
  reason:='reference_invalid';ref:=q.private_snapshot->'referenceProof';
  if coalesce(ref->>'date','') !~ '^\d{4}-\d{2}-\d{2}$' or nullif(ref->>'fetchedAt','') is null or ref->>'source' is distinct from 'Bank of Canada' or ref->>'series' is distinct from 'FXCNYCAD' or ref->>'policy' is distinct from 'month_end_last_published'
   or ref->>'billingMonth' is distinct from to_char(j.month,'YYYY-MM') or ref->>'rate' is distinct from q.private_snapshot->>'rate'
   or ref->>'date' is distinct from q.private_snapshot->>'referenceDate' or ref->>'sourceUrl' is distinct from ('https://www.bankofcanada.ca/valet/observations/FXCNYCAD/json?start_date='||j.month::text||'&end_date='||end_date::text)
   or ((ref->>'fetchedAt')::timestamptz at time zone 'America/Toronto')::date<=end_date or (ref->>'date')::date<j.month or (ref->>'date')::date>end_date or end_date-(ref->>'date')::date>7
   or coalesce(ref->>'rate','') !~ '^[0-9]{1,4}\.[0-9]{8}$' or (ref->>'rate')::numeric<=0
   or coalesce(ref->>'originalCnyCad','') !~ '^[0-9]{1,4}(\.[0-9]{1,12})?$' or (ref->>'originalCnyCad')::numeric<=0
   or round(1/(ref->>'originalCnyCad')::numeric,8)<>(ref->>'rate')::numeric or (ref->>'fetchedAt')::timestamptz>now()+interval '5 minutes' then raise exception 'Release blocked';end if;
  proof:=proof||jsonb_build_array('source_and_reference');
  reason:='rates_changed';
  lock table public.monthly_pricing_rates in share mode;
  expected:=public.auto_release_effective_rates(b.organization_id,j.month);
  if (expected->>'canada_bps')::integer is distinct from p.canada_bps or (expected->>'china_bps')::integer is distinct from p.china_bps or (expected->>'transfer_bps')::integer is distinct from p.transfer_bps then raise exception 'Release blocked';end if;
  reason:='rules_or_calculation';rate:=(ref->>'rate')::numeric;cad:=round(s.period_spend_micros/10000,0)::bigint;
  if q.private_snapshot->>'calculationVersion' is distinct from 'two-agency-v1' or q.private_snapshot->>'rateMode' is distinct from 'automatic'
   or q.private_snapshot->'canadaRule' is distinct from jsonb_build_object('mode','percentage','basis','platform_ad_spend','basisPoints',p.canada_bps,'fixedMinor','0','minimumMinor','0','waiveWhenZero',true)
   or q.private_snapshot->'chinaRule' is distinct from jsonb_build_object('mode','percentage','basis','upstream_total','basisPoints',p.china_bps,'fixedMinor','0','minimumMinor','0','waiveWhenZero',true)
   or q.private_snapshot->'transferRule' is distinct from jsonb_build_object('mode','markup','basisPoints',p.transfer_bps,'fixedMinor','0','bearer','customer','includedInRate',false) then raise exception 'Release blocked';end if;
  ca:=round(cad::numeric*p.canada_bps/10000,0)::bigint;upcad:=cad+ca;adcny:=round(cad*rate,0)::bigint;upcny:=round(upcad*rate,0)::bigint;
  cn:=round(upcny::numeric*p.china_bps/10000,0)::bigint;cost:=round(upcny::numeric*p.transfer_bps/10000,0)::bigint;total:=upcny+cn+cost;
  expected:=jsonb_build_object('sourceCadMinor',cad::text,'canadaFeeCadMinor',ca::text,'upstreamCadMinor',upcad::text,'adCnyMinor',adcny::text,'canadaFeeCnyMinor',(upcny-adcny)::text,'upstreamCnyMinor',upcny::text,'chinaFeeCnyMinor',cn::text,'totalCnyMinor',(upcny+cn)::text,'costMinor',cost::text,'customerCostMinor',cost::text,'agencyCostMinor','0','finalMinor',total::text);
  for key in select jsonb_object_keys(expected) loop if q.private_snapshot->key is distinct from expected->key then raise exception 'Release blocked';end if;end loop;
  if d.source_cad_minor<>cad or d.total_cny_minor<>total then raise exception 'Release blocked';end if;
  proof:=proof||jsonb_build_array('approved_rules_and_recalculation');
  reason:='conflict_or_dispute';
  if exists(select 1 from public.monthly_settlement_reviews where draft_id=d.id)
   or exists(select 1 from public.agency_quote_lifecycle where quote_id=q.id and archived)
   or exists(select 1 from public.monthly_settlement_drafts where binding_id=b.id and month=d.month and id<>d.id)
   or exists(select 1 from public.service_requests where organization_id=b.organization_id and (category='billing' or statement_id is not null) and status<>'resolved')
   or exists(select 1 from public.monthly_client_statements where binding_id=b.id and month=d.month)
   or exists(select 1 from public.monthly_ad_reports where ad_account_id=b.ad_account_id and month=d.month and published_at is not null) then raise exception 'Release blocked';end if;
  reason:='earlier_month_unsettled';
  if exists(select 1 from (select p.first_month as period union select (x.month+interval '1 month')::date from public.monthly_client_statements x where x.binding_id=b.id and x.month>=p.first_month) candidate where candidate.period<j.month and not exists(select 1 from public.monthly_client_statements x where x.binding_id=b.id and x.month=candidate.period)) then raise exception 'Release blocked';end if;
  proof:=proof||jsonb_build_array('no_conflict_dispute_or_gap');
  reason:='amount_limit';
  if p.max_minor is not null and total>p.max_minor then raise exception 'Release blocked';end if;
  select total_cny_minor into previous from public.monthly_client_statements where binding_id=b.id and month<j.month order by month desc limit 1;
  if p.max_growth_bps is not null and previous is not null and ((previous=0 and total>0) or (previous>0 and abs(total-previous)::numeric*10000>previous::numeric*p.max_growth_bps)) then raise exception 'Release blocked';end if;
  proof:=proof||jsonb_build_array('amount_limits');
  reason:='insufficient_available_balance';
  if w.id is null then raise exception 'Release blocked';end if;
  available:=public.refund_available(w.id);
  if available<total then raise exception 'Release blocked';end if;
  proof:=proof||jsonb_build_array('available_prepaid_balance');
  insert into public.monthly_auto_release_runs(job_id,binding_id,draft_id,policy_revision,state,proof)
  values(j.id,b.id,d.id,p.revision,'passed',jsonb_build_object('version','automatic-release-v1','checks',proof,'source_id',s.id,'source_sha256',s.report->>'rawSha256','quote_id',q.id,'policy',to_jsonb(p),'calculated',expected,'reference',ref)) returning id into r;
  reason:='publication_conflict';
  statement:=public.post_monthly_statement_internal(d.id,
   (case when p_test_org is not null then '[ACCEPTANCE-TEST-NOT-PAYABLE] ' else '' end)||to_char(j.month,'YYYY-MM')||' 广告投放及执行服务、综合服务费。',q.private_snapshot,r);
  set constraints public.complete_monthly_statement_posting immediate;
  return jsonb_build_object('state','published','jobId',j.id,'draftId',d.id,'statementId',statement);
 exception when others then
  -- This subtransaction rolls back any partial statement, debit and passed proof before recording the exception.
  insert into public.monthly_auto_release_runs(job_id,binding_id,draft_id,policy_revision,state,reason,proof)
  values(j.id,b.id,j.draft_id,p.revision,'blocked',reason,jsonb_build_object('version','automatic-release-v1','completed_checks',proof,'no_publication',true,'no_debit',true)) on conflict(job_id) do nothing;
  insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(null,'monthly_auto_release_run',j.id,'INSERT',jsonb_build_object('execution','automatic_rules','outcome','manual_required','reason',reason));
  return jsonb_build_object('state','manual_required','jobId',j.id,'draftId',j.draft_id,'reason',reason);
 end;
end $$;
create or replace function public.get_account_billing_overview(p_org uuid) returns jsonb
language plpgsql stable security definer set search_path='' as $$
declare b record;first_date date;enabled boolean;tz text;current_month date;last_month date;next_month date;draft_month date;target date;gap boolean;flow jsonb;j jsonb;result jsonb:='[]'::jsonb;
begin
 if not public.has_ops_capability('finance.read',p_org) then raise exception 'Forbidden' using errcode='42501';end if;
 for b in select x.*,coalesce(a.label,x.account_id) label from public.ads_reporting_bindings x join public.ad_accounts a on a.id=x.ad_account_id where x.organization_id=p_org order by x.account_id loop
  first_date:=null;enabled:=false;tz:=null;current_month:=null;last_month:=null;next_month:=null;draft_month:=null;target:=null;gap:=false;flow:=null;j:=null;
  select c.first_month,c.enabled into first_date,enabled from public.monthly_automation_settings c where c.binding_id=b.id;
  select timezone into tz from public.ads_reporting_snapshots where account_id=b.account_id order by created_at desc,id desc limit 1;
  if tz is not null then current_month:=date_trunc('month',now() at time zone tz)::date;end if;
  select max(month) into last_month from public.monthly_client_statements where binding_id=b.id;
  -- The earliest missing month is either the first month or the successor of a published month.
  -- This avoids both skipping gaps and expanding decades of monthly dates.
  if first_date is not null and current_month is not null then
   select min(c.period) into next_month from (
    select first_date as period union select (s.month+interval '1 month')::date from public.monthly_client_statements s where s.binding_id=b.id and s.month>=first_date
   ) c where c.period>=first_date and c.period<current_month and not exists(select 1 from public.monthly_client_statements s where s.binding_id=b.id and s.month=c.period);
   gap:=coalesce(next_month is not null and last_month>next_month,false);
  end if;
  select min(d.month) into draft_month from public.monthly_settlement_drafts d where d.binding_id=b.id and not exists(select 1 from public.monthly_client_statements s where s.binding_id=b.id and s.month=d.month);
  target:=coalesce(next_month,draft_month,case when first_date is not null and current_month is not null then greatest(first_date,current_month) end);
  if target is not null then
   select value into flow from jsonb_array_elements(public.get_month_close_overview(p_org,target)->'accounts') where value->>'binding_id'=b.id::text;
  end if;
  select jsonb_build_object('month',q.month,'state',q.state,'error_code',q.error_code) into j from public.monthly_automation_jobs q where q.binding_id=b.id order by q.month desc limit 1;
  result:=result||jsonb_build_array(jsonb_build_object('binding_id',b.id,'account_id',b.account_id,'account_label',b.label,'active',b.active,'first_month',first_date,'automatic',coalesce(enabled,false),'timezone',tz,'current_month',current_month,'last_published_month',last_month,'next_month',next_month,'gap',gap,'task_month',target,'flow',flow,'job',j));
 end loop;
 return jsonb_build_object('organization_id',p_org,'accounts',result);
end $$;
create or replace function public.get_auto_release_state(p_binding uuid) returns jsonb language plpgsql stable security definer set search_path='' as $$
declare org uuid;
begin
 select organization_id into org from public.ads_reporting_bindings where id=p_binding;
 if org is null or not public.has_ops_capability('finance.read',org) then raise exception 'Forbidden' using errcode='42501';end if;
 return jsonb_build_object('source_difference_count',(select count(*) from public.monthly_statement_differences x join public.monthly_client_statements y on y.id=x.statement_id where y.binding_id=p_binding),'policy',(select jsonb_build_object('enabled',enabled,'revision',revision,'max_minor',max_minor::text,'max_growth_bps',max_growth_bps,'canada_bps',canada_bps,'china_bps',china_bps,'transfer_bps',transfer_bps) from public.monthly_auto_release_policies where binding_id=p_binding),'runs',(select coalesce(jsonb_agg(t),'[]'::jsonb) from (select r.state,r.reason,r.draft_id,j.month from public.monthly_auto_release_runs r join public.monthly_automation_jobs j on j.id=r.job_id where r.binding_id=p_binding order by r.created_at desc limit 3)t));
end $$;
revoke all on function public.monthly_source_rows_valid(jsonb,date),public.monthly_source_fingerprint(jsonb),public.observe_monthly_source(uuid,uuid,jsonb),public.complete_monthly_automation(uuid,uuid,jsonb,jsonb),public.claim_statement_recheck(text),public.record_statement_recheck(uuid,uuid,jsonb),public.get_monthly_verification_state(uuid) from public,anon,authenticated,service_role;
grant execute on function public.observe_monthly_source(uuid,uuid,jsonb),public.complete_monthly_automation(uuid,uuid,jsonb,jsonb),public.claim_statement_recheck(text),public.record_statement_recheck(uuid,uuid,jsonb) to service_role;
grant execute on function public.get_monthly_verification_state(uuid) to authenticated;
notify pgrst,'reload schema';
-- END 061_monthly_source_stabilization.sql

-- START 062_monthly_statement_adjustments.sql
create table public.monthly_adjustment_drafts(id uuid primary key,binding_id uuid not null references public.ads_reporting_bindings(id),difference_id uuid not null references public.monthly_statement_differences(id),statement_id uuid not null references public.monthly_client_statements(id),amount_minor bigint not null,target_minor bigint not null,prior_adjustment_minor bigint not null,reference text not null check(char_length(btrim(reference)) between 3 and 1000),prepared_by uuid not null references auth.users(id),created_at timestamptz not null default clock_timestamp());
create table public.monthly_adjustment_reviews(draft_id uuid primary key references public.monthly_adjustment_drafts(id),decision text not null check(decision in ('approved','rejected')),note text not null check(char_length(btrim(note)) between 3 and 1000),reviewed_by uuid not null references auth.users(id),created_at timestamptz not null default clock_timestamp());
create table public.monthly_adjustment_publications(draft_id uuid primary key references public.monthly_adjustment_drafts(id),published_by uuid not null references auth.users(id),published_at timestamptz not null default clock_timestamp());
alter table public.monthly_adjustment_drafts enable row level security;alter table public.monthly_adjustment_reviews enable row level security;alter table public.monthly_adjustment_publications enable row level security;
revoke all on public.monthly_adjustment_drafts,public.monthly_adjustment_reviews,public.monthly_adjustment_publications from public,anon,authenticated,service_role;
create trigger immutable_adjustment_draft before update or delete on public.monthly_adjustment_drafts for each row execute function public.lock_posted_money();
create trigger immutable_adjustment_review before update or delete on public.monthly_adjustment_reviews for each row execute function public.lock_posted_money();
create trigger immutable_adjustment_publication before update or delete on public.monthly_adjustment_publications for each row execute function public.lock_posted_money();
create function public.monthly_difference_unresolved(p_id uuid) returns boolean language sql stable security definer set search_path='' as $$
 select not exists(select 1 from public.monthly_adjustment_drafts a join public.monthly_adjustment_publications p on p.draft_id=a.id join public.monthly_statement_differences x on x.id=a.difference_id where a.statement_id=(select statement_id from public.monthly_statement_differences where id=p_id) and x.created_at>=(select created_at from public.monthly_statement_differences where id=p_id))
$$;
create function public.prepare_monthly_adjustment(p_difference uuid,p_request uuid,p_reference text) returns uuid language plpgsql security definer set search_path='' as $$
declare x public.monthly_statement_differences%rowtype;s public.monthly_client_statements%rowtype;d public.monthly_settlement_drafts%rowtype;q jsonb;a public.monthly_adjustment_drafts%rowtype;cad numeric;ca numeric;up numeric;cn numeric;fee numeric;total bigint;prior bigint;
begin
 select * into x from public.monthly_statement_differences where id=p_difference;
 select * into s from public.monthly_client_statements where id=x.statement_id for update;
 if s.id is null or not public.has_ops_capability('finance.prepare',s.organization_id) then raise exception 'Forbidden' using errcode='42501';end if;
 if p_request is null or p_reference is null or char_length(btrim(p_reference)) not between 3 and 1000 then raise exception 'Adjustment evidence required' using errcode='22023';end if;
 select * into a from public.monthly_adjustment_drafts where id=p_request;
 if found then if a.difference_id=p_difference and a.prepared_by=auth.uid() and a.reference=btrim(p_reference) then return a.id;end if;raise exception 'Request differs' using errcode='40001';end if;
 if not public.monthly_difference_unresolved(x.id) or exists(select 1 from public.monthly_statement_differences where statement_id=s.id and created_at>x.created_at) then raise exception 'Difference resolved or superseded' using errcode='40001';end if;
 select * into d from public.monthly_settlement_drafts where id=s.draft_id;
 select private_snapshot into q from public.agency_quote_snapshots where id=d.quote_id;
 if s.publication_mode<>'automatic_rules' or q->>'calculationVersion' is distinct from 'two-agency-v1' then raise exception 'Supported original quote required' using errcode='22023';end if;
 cad:=round(x.observed_micros/10000,0);ca:=round(cad*(q#>>'{canadaRule,basisPoints}')::numeric/10000,0);up:=round((cad+ca)*(q->>'rate')::numeric,0);cn:=round(up*(q#>>'{chinaRule,basisPoints}')::numeric/10000,0);fee:=round(up*(q#>>'{transferRule,basisPoints}')::numeric/10000,0);total:=(up+cn+fee)::bigint;
 if total<0 or total>9999999999 then raise exception 'Adjustment amount invalid' using errcode='22023';end if;
 select coalesce(sum(z.amount_minor),0)::bigint into prior from public.monthly_adjustment_drafts z join public.monthly_adjustment_publications p on p.draft_id=z.id where z.statement_id=s.id;
 insert into public.monthly_adjustment_drafts(id,binding_id,difference_id,statement_id,amount_minor,target_minor,prior_adjustment_minor,reference,prepared_by) values(p_request,s.binding_id,x.id,s.id,total-s.total_cny_minor-prior,total,prior,btrim(p_reference),auth.uid());
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'monthly_adjustment',p_request,'INSERT',jsonb_build_object('statement_id',s.id,'amount_minor',(total-s.total_cny_minor-prior)::text,'no_posting',true));return p_request;
end $$;
create function public.review_monthly_adjustment(p_draft uuid,p_decision text,p_note text) returns void language plpgsql security definer set search_path='' as $$
declare a public.monthly_adjustment_drafts%rowtype;r public.monthly_adjustment_reviews%rowtype;org uuid;
begin
 select * into a from public.monthly_adjustment_drafts where id=p_draft for update;
 select organization_id into org from public.monthly_client_statements where id=a.statement_id;
 if org is null or not public.has_ops_capability('finance.review',org) or a.prepared_by=auth.uid() then raise exception 'Independent reviewer required' using errcode='42501';end if;
 if p_decision is null or p_decision not in ('approved','rejected') or p_note is null or char_length(btrim(p_note)) not between 3 and 1000 then raise exception 'Review required' using errcode='22023';end if;
 select * into r from public.monthly_adjustment_reviews where draft_id=a.id;
 if found then if r.reviewed_by=auth.uid() and r.decision=p_decision and r.note=btrim(p_note) then return;end if;raise exception 'Review immutable' using errcode='40001';end if;
 if exists(select 1 from public.monthly_adjustment_publications where draft_id=a.id) then raise exception 'Already published' using errcode='40001';end if;
 insert into public.monthly_adjustment_reviews(draft_id,decision,note,reviewed_by) values(a.id,p_decision,btrim(p_note),auth.uid());
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(auth.uid(),'monthly_adjustment_review',a.id,'INSERT',jsonb_build_object('decision',p_decision,'no_posting',true));
end $$;
create function public.publish_monthly_adjustment(p_draft uuid,p_test_org uuid) returns uuid language plpgsql security definer set search_path='' as $$
declare a public.monthly_adjustment_drafts%rowtype;s public.monthly_client_statements%rowtype;x public.monthly_statement_differences%rowtype;prior bigint;
begin
 if not public.has_staff_access(array['admin']::text[]) then raise exception 'Forbidden' using errcode='42501';end if;
 select * into a from public.monthly_adjustment_drafts where id=p_draft;
 select * into s from public.monthly_client_statements where id=a.statement_id;
 perform 1 from public.client_wallets where id=s.wallet_id for update;
 select * into s from public.monthly_client_statements where id=a.statement_id for update;
 select * into a from public.monthly_adjustment_drafts where id=p_draft for update;
 if a.id is null then raise exception 'Adjustment unavailable' using errcode='22023';end if;
 if exists(select 1 from public.monthly_adjustment_publications where draft_id=a.id) then return a.id;end if;
 if p_test_org is not null and (s.organization_id<>p_test_org or not exists(select 1 from public.organizations where id=p_test_org and name='财务流程验收企业（虚构）')) then raise exception 'Test scope required' using errcode='42501';end if;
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
create function public.list_monthly_adjustments(p_binding uuid) returns jsonb language plpgsql stable security definer set search_path='' as $$
declare org uuid;
begin
 select organization_id into org from public.ads_reporting_bindings where id=p_binding;
 if org is null or not public.has_ops_capability('finance.read',org) then raise exception 'Forbidden' using errcode='42501';end if;
 return jsonb_build_object('can_prepare',public.has_ops_capability('finance.prepare',org),'can_review',public.has_ops_capability('finance.review',org),'can_publish',public.has_staff_access(array['admin']::text[]),'items',(select coalesce(jsonb_agg(t),'[]') from (select a.id,a.difference_id,a.statement_id,a.amount_minor::text,a.target_minor::text,a.reference,a.prepared_by=auth.uid() as prepared_by_me,r.decision,p.published_at from public.monthly_adjustment_drafts a left join public.monthly_adjustment_reviews r on r.draft_id=a.id left join public.monthly_adjustment_publications p on p.draft_id=a.id where a.binding_id=p_binding order by a.created_at desc limit 30)t));
end $$;
create function public.get_client_statement_adjustments(p_statement uuid) returns jsonb language plpgsql stable security definer set search_path='' as $$
declare org uuid;
begin
 select organization_id into org from public.monthly_client_statements where id=p_statement;
 if org is null or not public.has_finance_access(org) then raise exception 'Forbidden' using errcode='42501';end if;
 return (select coalesce(jsonb_agg(t),'[]') from (select a.id,a.statement_id,a.amount_minor::text,p.published_at from public.monthly_adjustment_drafts a join public.monthly_adjustment_publications p on p.draft_id=a.id where a.statement_id=p_statement order by p.published_at)t);
end $$;
alter table public.monthly_statement_differences add column baseline_id uuid;
-- No financial history is altered: existing NULL baseline values use the statement ID in the dedup index.
alter table public.monthly_statement_differences drop constraint monthly_statement_differences_statement_id_fingerprint_key;
create unique index monthly_difference_baseline_unique on public.monthly_statement_differences(statement_id,coalesce(baseline_id,statement_id),fingerprint);
create or replace function public.record_statement_recheck(p_statement uuid,p_lease uuid,p_report jsonb) returns jsonb language plpgsql security definer set search_path='' as $$
declare s public.monthly_client_statements%rowtype;d public.monthly_settlement_drafts%rowtype;old public.ads_reporting_snapshots%rowtype;r public.monthly_statement_rechecks%rowtype;fp text;amount numeric;baseline jsonb;epoch uuid;
begin
 select * into s from public.monthly_client_statements where id=p_statement;
 perform 1 from public.client_wallets where id=s.wallet_id for update;
 select * into r from public.monthly_statement_rechecks where statement_id=p_statement for update;
 if r.statement_id is null or r.lease_token is distinct from p_lease or r.lease_until<=now() then raise exception 'Lease expired' using errcode='40001';end if;
 if p_report is null then update public.monthly_statement_rechecks set checked_at=now(),error_code='source_unavailable',lease_token=null,lease_until=null where statement_id=p_statement;return jsonb_build_object('state','unconfirmed');end if;
 select * into d from public.monthly_settlement_drafts where id=s.draft_id;
 select * into old from public.ads_reporting_snapshots where id=d.snapshot_id;
 if not public.monthly_source_rows_valid(p_report,s.month) or p_report#>>'{account,id}' is distinct from old.account_id or p_report#>>'{account,currency_code}' is distinct from old.currency or p_report#>>'{account,timezone}' is distinct from old.timezone or p_report->>'since' is distinct from old.since::text or p_report->>'until' is distinct from old.until::text or p_report->>'check' is distinct from 'matched' or p_report->>'dailySpendMicros' is distinct from p_report->>'periodSpendMicros' or nullif(p_report->>'periodSpendMicros','') is null or p_report->'missingDates' is distinct from '[]'::jsonb then raise exception 'Complete same-period source required' using errcode='22023';end if;
 fp:=public.monthly_source_fingerprint(p_report);amount:=(p_report->>'periodSpendMicros')::numeric;
 update public.monthly_statement_rechecks set checked_at=now(),error_code=null,lease_token=null,lease_until=null where statement_id=p_statement;
 select z.report,a.id into baseline,epoch from public.monthly_adjustment_drafts a join public.monthly_adjustment_publications p on p.draft_id=a.id join public.monthly_statement_differences z on z.id=a.difference_id where a.statement_id=s.id order by p.published_at desc limit 1;
 if fp is distinct from public.monthly_source_fingerprint(coalesce(baseline,old.report)) then
 insert into public.monthly_statement_differences(statement_id,fingerprint,original_micros,observed_micros,report,baseline_id) values(p_statement,fp,coalesce((baseline->>'periodSpendMicros')::numeric,old.period_spend_micros),amount,p_report,coalesce(epoch,s.id)) on conflict do nothing;
 return jsonb_build_object('state','manual_required','statementId',s.id,'reason','posted_source_changed');end if;
 return jsonb_build_object('state','idle');
end $$;
create or replace function public.release_automatic_month(p_account text,p_test_org uuid) returns jsonb
language plpgsql security definer set search_path='' as $$
declare b public.ads_reporting_bindings%rowtype;p public.monthly_auto_release_policies%rowtype;c public.monthly_automation_settings%rowtype;
 j public.monthly_automation_jobs%rowtype;d public.monthly_settlement_drafts%rowtype;q public.agency_quote_snapshots%rowtype;s public.ads_reporting_snapshots%rowtype;
 w public.client_wallets%rowtype;r uuid;statement uuid;reason text:='storage_error';proof jsonb:='[]'::jsonb;expected jsonb;ref jsonb;effective jsonb;
 cad bigint;ca bigint;upcad bigint;adcny bigint;upcny bigint;cn bigint;cost bigint;total bigint;previous bigint;available numeric;rate numeric;end_date date;key text;
begin
 select * into b from public.ads_reporting_bindings where account_id=p_account;
 if b.id is null then return jsonb_build_object('state','idle');end if;
 select * into p from public.monthly_auto_release_policies where binding_id=b.id;
 if p.binding_id is null or not p.enabled then return jsonb_build_object('state','disabled');end if;
 select * into j from public.monthly_automation_jobs x where x.binding_id=b.id and x.state='prepared' and not exists(select 1 from public.monthly_auto_release_runs v where v.job_id=x.id) order by x.month,x.created_at limit 1;
 if j.id is null then return jsonb_build_object('state','idle');end if;
 -- Wallet first, then binding/settings/policy: manual publication and refunds use the same money lock.
 select * into w from public.client_wallets where organization_id=b.organization_id and currency='CNY' for update;
 perform 1 from public.ads_reporting_bindings where id=b.id for share;
 select * into b from public.ads_reporting_bindings where id=b.id;
 select * into c from public.monthly_automation_settings where binding_id=b.id for share;
 select * into p from public.monthly_auto_release_policies where binding_id=b.id for share;
 select * into j from public.monthly_automation_jobs where id=j.id for update;
 if exists(select 1 from public.monthly_auto_release_runs where job_id=j.id) then return jsonb_build_object('state','idle');end if;
 begin
  reason:='authorization_changed';
  if b.id is null or c.binding_id is null or p.binding_id is null or not b.active or not c.enabled or not p.enabled or c.first_month is distinct from p.first_month or c.revision<>p.settings_revision or j.settings_revision<>c.revision or j.state<>'prepared'
   or j.created_at<p.authorized_at or j.month<p.first_month
   or not exists(select 1 from public.staff_members where user_id=p.authorized_by and active and role='admin')
   or not exists(select 1 from public.staff_members where user_id=j.authorized_by and active and role='admin') then raise exception 'Release blocked';end if;
  reason:='test_scope';
  if p_test_org is not null and (b.organization_id<>p_test_org or not exists(select 1 from public.organizations where id=p_test_org and name='财务流程验收企业（虚构）')) then raise exception 'Release blocked';end if;
  proof:=proof||jsonb_build_array('authorization');
  select * into d from public.monthly_settlement_drafts where id=j.draft_id for update;
  select * into q from public.agency_quote_snapshots where id=d.quote_id for update;
  select * into s from public.ads_reporting_snapshots where id=d.snapshot_id;
  reason:='scope_or_source';end_date:=(j.month+interval '1 month'-interval '1 day')::date;
  if d.id is null or d.binding_id<>b.id or d.organization_id<>b.organization_id or d.month<>j.month or d.quote_id<>j.quote_id or d.snapshot_id<>j.source_id
   or q.organization_id<>b.organization_id or q.period<>j.month or q.id is null or s.id is null or s.timezone is null or s.account_id<>p_account or s.currency<>'CAD' or s.since<>j.month or s.until<>end_date
   or end_date>=(now() at time zone s.timezone)::date
   or q.private_snapshot#>>'{automation,sourceId}' is distinct from s.id::text or q.private_snapshot#>>'{automation,bindingId}' is distinct from b.id::text
   or q.private_snapshot#>>'{automation,agreement}' is distinct from j.agreement then raise exception 'Release blocked';end if;
  effective:=public.resolve_ads_month(s.id);
  if effective->>'ready' is distinct from 'true' or coalesce(effective->>'coverage_kind','') not in ('complete_rows','aggregate_verified')
   or s.check_status<>'matched' or s.period_spend_micros is null or s.period_spend_micros<>s.daily_spend_micros
   or exists(select 1 from public.ads_reporting_snapshots newer where newer.account_id=p_account and newer.since=j.month and newer.until=end_date and newer.id<>s.id and newer.created_at>=s.created_at) then raise exception 'Release blocked';end if;
  reason:='source_verification_required';
  if j.verified_fingerprint is null or j.verified_fingerprint is distinct from public.monthly_source_fingerprint(s.report) then raise exception 'Release blocked';end if;
  reason:='posted_source_changed';
  if exists(select 1 from public.monthly_statement_differences x join public.monthly_client_statements y on y.id=x.statement_id where y.binding_id=b.id and public.monthly_difference_unresolved(x.id)) then raise exception 'Release blocked';end if;
  reason:='reference_invalid';ref:=q.private_snapshot->'referenceProof';
  if coalesce(ref->>'date','') !~ '^\d{4}-\d{2}-\d{2}$' or nullif(ref->>'fetchedAt','') is null or ref->>'source' is distinct from 'Bank of Canada' or ref->>'series' is distinct from 'FXCNYCAD' or ref->>'policy' is distinct from 'month_end_last_published'
   or ref->>'billingMonth' is distinct from to_char(j.month,'YYYY-MM') or ref->>'rate' is distinct from q.private_snapshot->>'rate'
   or ref->>'date' is distinct from q.private_snapshot->>'referenceDate' or ref->>'sourceUrl' is distinct from ('https://www.bankofcanada.ca/valet/observations/FXCNYCAD/json?start_date='||j.month::text||'&end_date='||end_date::text)
   or ((ref->>'fetchedAt')::timestamptz at time zone 'America/Toronto')::date<=end_date or (ref->>'date')::date<j.month or (ref->>'date')::date>end_date or end_date-(ref->>'date')::date>7
   or coalesce(ref->>'rate','') !~ '^[0-9]{1,4}\.[0-9]{8}$' or (ref->>'rate')::numeric<=0
   or coalesce(ref->>'originalCnyCad','') !~ '^[0-9]{1,4}(\.[0-9]{1,12})?$' or (ref->>'originalCnyCad')::numeric<=0
   or round(1/(ref->>'originalCnyCad')::numeric,8)<>(ref->>'rate')::numeric or (ref->>'fetchedAt')::timestamptz>now()+interval '5 minutes' then raise exception 'Release blocked';end if;
  proof:=proof||jsonb_build_array('source_and_reference');
  reason:='rates_changed';
  lock table public.monthly_pricing_rates in share mode;
  expected:=public.auto_release_effective_rates(b.organization_id,j.month);
  if (expected->>'canada_bps')::integer is distinct from p.canada_bps or (expected->>'china_bps')::integer is distinct from p.china_bps or (expected->>'transfer_bps')::integer is distinct from p.transfer_bps then raise exception 'Release blocked';end if;
  reason:='rules_or_calculation';rate:=(ref->>'rate')::numeric;cad:=round(s.period_spend_micros/10000,0)::bigint;
  if q.private_snapshot->>'calculationVersion' is distinct from 'two-agency-v1' or q.private_snapshot->>'rateMode' is distinct from 'automatic'
   or q.private_snapshot->'canadaRule' is distinct from jsonb_build_object('mode','percentage','basis','platform_ad_spend','basisPoints',p.canada_bps,'fixedMinor','0','minimumMinor','0','waiveWhenZero',true)
   or q.private_snapshot->'chinaRule' is distinct from jsonb_build_object('mode','percentage','basis','upstream_total','basisPoints',p.china_bps,'fixedMinor','0','minimumMinor','0','waiveWhenZero',true)
   or q.private_snapshot->'transferRule' is distinct from jsonb_build_object('mode','markup','basisPoints',p.transfer_bps,'fixedMinor','0','bearer','customer','includedInRate',false) then raise exception 'Release blocked';end if;
  ca:=round(cad::numeric*p.canada_bps/10000,0)::bigint;upcad:=cad+ca;adcny:=round(cad*rate,0)::bigint;upcny:=round(upcad*rate,0)::bigint;
  cn:=round(upcny::numeric*p.china_bps/10000,0)::bigint;cost:=round(upcny::numeric*p.transfer_bps/10000,0)::bigint;total:=upcny+cn+cost;
  expected:=jsonb_build_object('sourceCadMinor',cad::text,'canadaFeeCadMinor',ca::text,'upstreamCadMinor',upcad::text,'adCnyMinor',adcny::text,'canadaFeeCnyMinor',(upcny-adcny)::text,'upstreamCnyMinor',upcny::text,'chinaFeeCnyMinor',cn::text,'totalCnyMinor',(upcny+cn)::text,'costMinor',cost::text,'customerCostMinor',cost::text,'agencyCostMinor','0','finalMinor',total::text);
  for key in select jsonb_object_keys(expected) loop if q.private_snapshot->key is distinct from expected->key then raise exception 'Release blocked';end if;end loop;
  if d.source_cad_minor<>cad or d.total_cny_minor<>total then raise exception 'Release blocked';end if;
  proof:=proof||jsonb_build_array('approved_rules_and_recalculation');
  reason:='conflict_or_dispute';
  if exists(select 1 from public.monthly_settlement_reviews where draft_id=d.id)
   or exists(select 1 from public.agency_quote_lifecycle where quote_id=q.id and archived)
   or exists(select 1 from public.monthly_settlement_drafts where binding_id=b.id and month=d.month and id<>d.id)
   or exists(select 1 from public.service_requests where organization_id=b.organization_id and (category='billing' or statement_id is not null) and status<>'resolved')
   or exists(select 1 from public.monthly_client_statements where binding_id=b.id and month=d.month)
   or exists(select 1 from public.monthly_ad_reports where ad_account_id=b.ad_account_id and month=d.month and published_at is not null) then raise exception 'Release blocked';end if;
  reason:='earlier_month_unsettled';
  if exists(select 1 from (select p.first_month as period union select (x.month+interval '1 month')::date from public.monthly_client_statements x where x.binding_id=b.id and x.month>=p.first_month) candidate where candidate.period<j.month and not exists(select 1 from public.monthly_client_statements x where x.binding_id=b.id and x.month=candidate.period)) then raise exception 'Release blocked';end if;
  proof:=proof||jsonb_build_array('no_conflict_dispute_or_gap');
  reason:='amount_limit';
  if p.max_minor is not null and total>p.max_minor then raise exception 'Release blocked';end if;
  select total_cny_minor into previous from public.monthly_client_statements where binding_id=b.id and month<j.month order by month desc limit 1;
  if p.max_growth_bps is not null and previous is not null and ((previous=0 and total>0) or (previous>0 and abs(total-previous)::numeric*10000>previous::numeric*p.max_growth_bps)) then raise exception 'Release blocked';end if;
  proof:=proof||jsonb_build_array('amount_limits');
  reason:='insufficient_available_balance';
  if w.id is null then raise exception 'Release blocked';end if;
  available:=public.refund_available(w.id);
  if available<total then raise exception 'Release blocked';end if;
  proof:=proof||jsonb_build_array('available_prepaid_balance');
  insert into public.monthly_auto_release_runs(job_id,binding_id,draft_id,policy_revision,state,proof)
  values(j.id,b.id,d.id,p.revision,'passed',jsonb_build_object('version','automatic-release-v1','checks',proof,'source_id',s.id,'source_sha256',s.report->>'rawSha256','quote_id',q.id,'policy',to_jsonb(p),'calculated',expected,'reference',ref)) returning id into r;
  reason:='publication_conflict';
  statement:=public.post_monthly_statement_internal(d.id,
   (case when p_test_org is not null then '[ACCEPTANCE-TEST-NOT-PAYABLE] ' else '' end)||to_char(j.month,'YYYY-MM')||' 广告投放及执行服务、综合服务费。',q.private_snapshot,r);
  set constraints public.complete_monthly_statement_posting immediate;
  return jsonb_build_object('state','published','jobId',j.id,'draftId',d.id,'statementId',statement);
 exception when others then
  -- This subtransaction rolls back any partial statement, debit and passed proof before recording the exception.
  insert into public.monthly_auto_release_runs(job_id,binding_id,draft_id,policy_revision,state,reason,proof)
  values(j.id,b.id,j.draft_id,p.revision,'blocked',reason,jsonb_build_object('version','automatic-release-v1','completed_checks',proof,'no_publication',true,'no_debit',true)) on conflict(job_id) do nothing;
  insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(null,'monthly_auto_release_run',j.id,'INSERT',jsonb_build_object('execution','automatic_rules','outcome','manual_required','reason',reason));
  return jsonb_build_object('state','manual_required','jobId',j.id,'draftId',j.draft_id,'reason',reason);
 end;
end $$;
create or replace function public.get_auto_release_state(p_binding uuid) returns jsonb language plpgsql stable security definer set search_path='' as $$
declare org uuid;
begin
 select organization_id into org from public.ads_reporting_bindings where id=p_binding;
 if org is null or not public.has_ops_capability('finance.read',org) then raise exception 'Forbidden' using errcode='42501';end if;
 return jsonb_build_object('source_difference_count',(select count(*) from public.monthly_statement_differences x join public.monthly_client_statements y on y.id=x.statement_id where y.binding_id=p_binding and public.monthly_difference_unresolved(x.id)),'policy',(select jsonb_build_object('enabled',enabled,'revision',revision,'max_minor',max_minor::text,'max_growth_bps',max_growth_bps,'canada_bps',canada_bps,'china_bps',china_bps,'transfer_bps',transfer_bps) from public.monthly_auto_release_policies where binding_id=p_binding),'runs',(select coalesce(jsonb_agg(t),'[]'::jsonb) from (select r.state,r.reason,r.draft_id,j.month from public.monthly_auto_release_runs r join public.monthly_automation_jobs j on j.id=r.job_id where r.binding_id=p_binding order by r.created_at desc limit 3)t));
end $$;
create or replace function public.get_monthly_verification_state(p_binding uuid) returns jsonb language plpgsql stable security definer set search_path='' as $$
declare org uuid;
begin
 select organization_id into org from public.ads_reporting_bindings where id=p_binding;
 if org is null or not public.has_ops_capability('finance.read',org) then raise exception 'Forbidden' using errcode='42501';end if;
 return jsonb_build_object('monitoring',(select coalesce(jsonb_agg(t),'[]') from (select x.checked_at,x.error_code from public.monthly_statement_rechecks x join public.monthly_client_statements y on y.id=x.statement_id where y.binding_id=p_binding order by x.checked_at desc nulls last limit 3)t),'jobs',(select coalesce(jsonb_agg(t),'[]') from (select j.id,j.month,j.state,j.error_code,j.available_at,(select count(*) from public.monthly_source_observations o where o.job_id=j.id)::integer as reads from public.monthly_automation_jobs j where binding_id=p_binding order by month desc limit 3)t),'differences',(select coalesce(jsonb_agg(t),'[]') from (select x.id,x.statement_id,s.month,not public.monthly_difference_unresolved(x.id) as resolved,x.original_micros::text,x.observed_micros::text,x.created_at from public.monthly_statement_differences x join public.monthly_client_statements s on s.id=x.statement_id where s.binding_id=p_binding order by x.created_at desc limit 20)t));
end $$;
revoke all on function public.monthly_difference_unresolved(uuid),public.prepare_monthly_adjustment(uuid,uuid,text),public.review_monthly_adjustment(uuid,text,text),public.publish_monthly_adjustment(uuid,uuid),public.list_monthly_adjustments(uuid),public.get_client_statement_adjustments(uuid) from public,anon,authenticated,service_role;
grant execute on function public.prepare_monthly_adjustment(uuid,uuid,text),public.review_monthly_adjustment(uuid,text,text),public.publish_monthly_adjustment(uuid,uuid),public.list_monthly_adjustments(uuid),public.get_client_statement_adjustments(uuid) to authenticated;
notify pgrst,'reload schema';
-- END 062_monthly_statement_adjustments.sql

-- START 063_api_monthly_billing_readiness.sql
-- Preview upgrade after 062: API-consumption billing; invoices are not a prerequisite.
-- No account authorization, execution flags, balances or published records change.

create function public.monthly_source_window_ready(p_month date,p_timezone text,p_now timestamptz)
returns boolean language sql stable strict set search_path='' as $$
 select p_now>=(((p_month+interval '1 month')::timestamp at time zone p_timezone)+interval '12 hours')
$$;
revoke all on function public.monthly_source_window_ready(date,text,timestamptz) from public,anon,authenticated,service_role;

create or replace function public.observe_monthly_source(p_job uuid,p_lease uuid,p_report jsonb) returns jsonb language plpgsql security definer set search_path='' as $$
declare j public.monthly_automation_jobs%rowtype;b public.ads_reporting_bindings%rowtype;last public.monthly_source_observations%rowtype;fp text;n integer;closed_at timestamptz;
begin
 select * into j from public.monthly_automation_jobs where id=p_job for update;
 if j.id is null or j.state<>'running' or j.lease_token is distinct from p_lease or j.lease_until<=now() then raise exception 'Lease expired' using errcode='40001';end if;
 select * into b from public.ads_reporting_bindings where id=j.binding_id;
 closed_at:=((j.month+interval '1 month')::timestamp at time zone (p_report#>>'{account,timezone}'));
 if not public.monthly_source_rows_valid(p_report,j.month) or closed_at is null or not public.monthly_source_window_ready(j.month,p_report#>>'{account,timezone}',now()) or p_report#>>'{account,id}' is distinct from b.account_id or p_report#>>'{account,currency_code}' is distinct from 'CAD'
 or p_report->>'since' is distinct from j.month::text or p_report->>'until' is distinct from (j.month+interval '1 month'-interval '1 day')::date::text
 or p_report->>'check' is distinct from 'matched' or p_report->>'dailySpendMicros' is distinct from p_report->>'periodSpendMicros' or nullif(p_report->>'periodSpendMicros','') is null
 or p_report->'missingDates' is distinct from '[]'::jsonb or jsonb_typeof(p_report->'daily') is distinct from 'array' or jsonb_array_length(p_report->'daily')=0 or coalesce(p_report->>'rawSha256','') !~ '^[a-f0-9]{64}$' then raise exception 'Complete closed source required' using errcode='22023';end if;
 fp:=public.monthly_source_fingerprint(p_report);
 select * into last from public.monthly_source_observations where job_id=j.id order by id desc limit 1;
 if last.id is not null and clock_timestamp()<last.observed_at+interval '12 hours' then
 update public.monthly_automation_jobs set state='retry',attempts=0,available_at=last.observed_at+interval '12 hours',error_code='source_stabilizing',lease_token=null,lease_until=null where id=j.id;
 return jsonb_build_object('state','awaiting_source','jobId',j.id);end if;
 insert into public.monthly_source_observations(job_id,fingerprint,raw_sha256,report) values(j.id,fp,p_report->>'rawSha256',p_report);
 if last.fingerprint=fp and last.observed_at<=clock_timestamp()-interval '12 hours' then
 update public.monthly_automation_jobs set verified_fingerprint=fp,error_code=null where id=j.id;
 return jsonb_build_object('state','stable','jobId',j.id);end if;
 select count(*) into n from public.monthly_source_observations where job_id=j.id;
 update public.monthly_automation_jobs set state=case when n>=5 then 'failed' else 'retry' end,attempts=case when n>=5 then 5 else 0 end,available_at=clock_timestamp()+interval '12 hours',error_code=case when n>=5 then 'source_not_stable' else 'source_stabilizing' end,verified_fingerprint=null,lease_token=null,lease_until=null,updated_at=now() where id=j.id;
 return jsonb_build_object('state',case when n>=5 then 'manual_required' else 'awaiting_source' end,'jobId',j.id,'reason',case when n>=5 then 'source_not_stable' else 'source_stabilizing' end);
end $$;

create or replace function public.claim_monthly_automation(p_account text) returns jsonb
language plpgsql security definer set search_path='' as $$
declare j public.monthly_automation_jobs%rowtype;bound public.ads_reporting_bindings%rowtype;token uuid:=gen_random_uuid();r jsonb;
begin
 -- Grants, rather than forged staff JWTs, authorize the worker.
 insert into public.monthly_automation_jobs(binding_id,month,settings_revision,agreement,authorized_by)
 select b.id,date_trunc('month',now() at time zone s.timezone)::date-interval '1 month',c.revision,c.agreement,c.authorized_by
 from public.monthly_automation_settings c join public.ads_reporting_bindings b on b.id=c.binding_id
 join public.staff_members a on a.user_id=c.authorized_by and a.active and a.role='admin'
 join lateral(select timezone from public.ads_reporting_snapshots where account_id=b.account_id order by created_at desc limit 1)s on true
 where c.enabled and b.active and b.account_id=p_account and public.monthly_source_window_ready((date_trunc('month',now() at time zone s.timezone)::date-interval '1 month')::date,s.timezone,now()) and (c.first_month is null or (date_trunc('month',now() at time zone s.timezone)::date-interval '1 month')::date>=c.first_month) on conflict(binding_id,month) do update set state='pending',settings_revision=excluded.settings_revision,agreement=excluded.agreement,authorized_by=excluded.authorized_by,attempts=0,available_at=now(),error_code=null where public.monthly_automation_jobs.state='cancelled';
 update public.monthly_automation_jobs set state='failed',error_code='attempts_exhausted',lease_token=null,lease_until=null where state='running' and lease_until<now() and attempts>=5;
 select q.* into j from public.monthly_automation_jobs q join public.monthly_automation_settings c on c.binding_id=q.binding_id and c.enabled and c.revision=q.settings_revision
 join public.ads_reporting_bindings b on b.id=q.binding_id and b.active and b.account_id=p_account
 join public.staff_members a on a.user_id=q.authorized_by and a.active and a.role='admin'
 where public.monthly_source_window_ready(q.month,(select timezone from public.ads_reporting_snapshots where account_id=b.account_id order by created_at desc limit 1),now()) and (c.first_month is null or q.month>=c.first_month) and q.attempts<5 and q.available_at<=now() and (q.state in ('pending','retry') or (q.state='running' and q.lease_until<now()))
 order by q.month,q.created_at for update of q skip locked limit 1;
 if not found then return null;end if;
 update public.monthly_automation_jobs set state='running',attempts=attempts+1,lease_token=token,lease_until=now()+interval '5 minutes',updated_at=now() where id=j.id;
 select * into bound from public.ads_reporting_bindings where id=j.binding_id;
 select jsonb_build_object('id',j.id,'bindingId',bound.id,'organizationId',bound.organization_id,'accountId',bound.account_id,'month',to_char(j.month,'YYYY-MM'),'agreement',j.agreement,'leaseToken',token,
 'systemRate',(select to_jsonb(x) from (select revision,organization_id,effective_month,canada_bps,china_bps,transfer_bps from public.monthly_pricing_rates where organization_id is null and effective_month<=j.month order by effective_month desc,revision desc limit 1)x),
 'customerRate',(select to_jsonb(x) from (select revision,organization_id,effective_month,canada_bps,china_bps,transfer_bps from public.monthly_pricing_rates where organization_id=bound.organization_id and effective_month<=j.month order by effective_month desc,revision desc limit 1)x)) into r;
 return r;
end $$;
-- END 063_api_monthly_billing_readiness.sql

-- START 064_authorized_preview_billing_accounts.sql
-- Preview only after 063. Explicit owner-authorized real-source/test-ledger accounts.
-- No balances, receipts, authorization flags or account bindings are modified on apply.

create function public.preview_billing_test_org(p_org uuid) returns boolean
language sql stable security definer set search_path='' as $$
 select exists(select 1 from public.ads_reporting_bindings b where b.organization_id=p_org and b.active and b.account_id in
 ('adacct_6ae4e89a73fc819f9ea4f671c68c849a','adacct_6b07cca2f6988197b787d60f3cd6b35e'))
$$;
revoke all on function public.preview_billing_test_org(uuid) from public,anon;
grant execute on function public.preview_billing_test_org(uuid) to authenticated,service_role;
create function public.list_preview_billing_test_companies(p_legacy uuid) returns jsonb
language sql stable security definer set search_path='' as $$
 select coalesce(jsonb_agg(jsonb_build_object('id',id,'name',name) order by name),'[]'::jsonb)
 from public.organizations where (public.preview_billing_test_org(id) or (id=p_legacy and name='财务流程验收企业（虚构）')) and public.has_ops_capability('finance.read',id)
$$;
revoke all on function public.list_preview_billing_test_companies(uuid) from public,anon,service_role;
grant execute on function public.list_preview_billing_test_companies(uuid) to authenticated;
create function public.open_preview_test_wallet(p_org uuid) returns uuid
language plpgsql security definer set search_path='' as $$
declare wallet uuid;receiver uuid;actor uuid:=auth.uid();
begin
 if not public.has_ops_capability('finance.prepare',p_org) or not exists(select 1 from public.staff_members where user_id=actor and active and role='admin')
 or not public.preview_billing_test_org(p_org) then raise exception 'Authorized test organization required' using errcode='42501';end if;
 select id into receiver from public.collection_accounts where active and account_number='TEST-NOT-PAYABLE-001' and verification_reference='FICTIONAL-TEST-ONLY-001' order by created_at,id limit 1 for share;
 if receiver is null then raise exception 'Configure a nonpayable test receiver first' using errcode='23514';end if;
 insert into public.client_wallets(organization_id,currency) values(p_org,'CNY') on conflict(organization_id,currency) do nothing;
 select id into wallet from public.client_wallets where organization_id=p_org and currency='CNY' for update;
 if exists(select 1 from public.wallet_collection_accounts where wallet_id=wallet and collection_account_id<>receiver) then raise exception 'Existing receiving assignment requires manual investigation' using errcode='40001';end if;
 insert into public.wallet_collection_accounts(wallet_id,collection_account_id,agreement_reference,assigned_by)
 values(wallet,receiver,'FICTIONAL-TEST-AGREEMENT',actor) on conflict(wallet_id) do nothing;
 insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes)
 values(actor,'preview_test_wallet',wallet,'INSERT',jsonb_build_object('organization_id',p_org,'test_only',true,'no_credit',true));
 return wallet;
end $$;
revoke all on function public.open_preview_test_wallet(uuid) from public,anon,service_role;
grant execute on function public.open_preview_test_wallet(uuid) to authenticated;

create or replace function public.publish_monthly_adjustment(p_draft uuid,p_test_org uuid) returns uuid language plpgsql security definer set search_path='' as $$
declare a public.monthly_adjustment_drafts%rowtype;s public.monthly_client_statements%rowtype;x public.monthly_statement_differences%rowtype;prior bigint;
begin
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

create or replace function public.release_automatic_month(p_account text,p_test_org uuid) returns jsonb
language plpgsql security definer set search_path='' as $$
declare b public.ads_reporting_bindings%rowtype;p public.monthly_auto_release_policies%rowtype;c public.monthly_automation_settings%rowtype;
 j public.monthly_automation_jobs%rowtype;d public.monthly_settlement_drafts%rowtype;q public.agency_quote_snapshots%rowtype;s public.ads_reporting_snapshots%rowtype;
 w public.client_wallets%rowtype;r uuid;statement uuid;reason text:='storage_error';proof jsonb:='[]'::jsonb;expected jsonb;ref jsonb;effective jsonb;
 cad bigint;ca bigint;upcad bigint;adcny bigint;upcny bigint;cn bigint;cost bigint;total bigint;previous bigint;available numeric;rate numeric;end_date date;key text;
begin
 select * into b from public.ads_reporting_bindings where account_id=p_account;
 if b.id is null then return jsonb_build_object('state','idle');end if;
 select * into p from public.monthly_auto_release_policies where binding_id=b.id;
 if p.binding_id is null or not p.enabled then return jsonb_build_object('state','disabled');end if;
 select * into j from public.monthly_automation_jobs x where x.binding_id=b.id and x.state='prepared' and not exists(select 1 from public.monthly_auto_release_runs v where v.job_id=x.id) order by x.month,x.created_at limit 1;
 if j.id is null then return jsonb_build_object('state','idle');end if;
 -- Wallet first, then binding/settings/policy: manual publication and refunds use the same money lock.
 select * into w from public.client_wallets where organization_id=b.organization_id and currency='CNY' for update;
 perform 1 from public.ads_reporting_bindings where id=b.id for share;
 select * into b from public.ads_reporting_bindings where id=b.id;
 select * into c from public.monthly_automation_settings where binding_id=b.id for share;
 select * into p from public.monthly_auto_release_policies where binding_id=b.id for share;
 select * into j from public.monthly_automation_jobs where id=j.id for update;
 if exists(select 1 from public.monthly_auto_release_runs where job_id=j.id) then return jsonb_build_object('state','idle');end if;
 begin
  reason:='authorization_changed';
  if b.id is null or c.binding_id is null or p.binding_id is null or not b.active or not c.enabled or not p.enabled or c.first_month is distinct from p.first_month or c.revision<>p.settings_revision or j.settings_revision<>c.revision or j.state<>'prepared'
   or j.created_at<p.authorized_at or j.month<p.first_month
   or not exists(select 1 from public.staff_members where user_id=p.authorized_by and active and role='admin')
   or not exists(select 1 from public.staff_members where user_id=j.authorized_by and active and role='admin') then raise exception 'Release blocked';end if;
  reason:='test_scope';
  if p_test_org is not null and (not exists(select 1 from public.organizations where id=p_test_org and name='财务流程验收企业（虚构）') or (b.organization_id<>p_test_org and not public.preview_billing_test_org(b.organization_id))) then raise exception 'Release blocked';end if;
  proof:=proof||jsonb_build_array('authorization');
  select * into d from public.monthly_settlement_drafts where id=j.draft_id for update;
  select * into q from public.agency_quote_snapshots where id=d.quote_id for update;
  select * into s from public.ads_reporting_snapshots where id=d.snapshot_id;
  reason:='scope_or_source';end_date:=(j.month+interval '1 month'-interval '1 day')::date;
  if d.id is null or d.binding_id<>b.id or d.organization_id<>b.organization_id or d.month<>j.month or d.quote_id<>j.quote_id or d.snapshot_id<>j.source_id
   or q.organization_id<>b.organization_id or q.period<>j.month or q.id is null or s.id is null or s.timezone is null or s.account_id<>p_account or s.currency<>'CAD' or s.since<>j.month or s.until<>end_date
   or end_date>=(now() at time zone s.timezone)::date
   or q.private_snapshot#>>'{automation,sourceId}' is distinct from s.id::text or q.private_snapshot#>>'{automation,bindingId}' is distinct from b.id::text
   or q.private_snapshot#>>'{automation,agreement}' is distinct from j.agreement then raise exception 'Release blocked';end if;
  effective:=public.resolve_ads_month(s.id);
  if effective->>'ready' is distinct from 'true' or coalesce(effective->>'coverage_kind','') not in ('complete_rows','aggregate_verified')
   or s.check_status<>'matched' or s.period_spend_micros is null or s.period_spend_micros<>s.daily_spend_micros
   or exists(select 1 from public.ads_reporting_snapshots newer where newer.account_id=p_account and newer.since=j.month and newer.until=end_date and newer.id<>s.id and newer.created_at>=s.created_at) then raise exception 'Release blocked';end if;
  reason:='source_verification_required';
  if j.verified_fingerprint is null or j.verified_fingerprint is distinct from public.monthly_source_fingerprint(s.report) then raise exception 'Release blocked';end if;
  reason:='posted_source_changed';
  if exists(select 1 from public.monthly_statement_differences x join public.monthly_client_statements y on y.id=x.statement_id where y.binding_id=b.id and public.monthly_difference_unresolved(x.id)) then raise exception 'Release blocked';end if;
  reason:='reference_invalid';ref:=q.private_snapshot->'referenceProof';
  if coalesce(ref->>'date','') !~ '^\d{4}-\d{2}-\d{2}$' or nullif(ref->>'fetchedAt','') is null or ref->>'source' is distinct from 'Bank of Canada' or ref->>'series' is distinct from 'FXCNYCAD' or ref->>'policy' is distinct from 'month_end_last_published'
   or ref->>'billingMonth' is distinct from to_char(j.month,'YYYY-MM') or ref->>'rate' is distinct from q.private_snapshot->>'rate'
   or ref->>'date' is distinct from q.private_snapshot->>'referenceDate' or ref->>'sourceUrl' is distinct from ('https://www.bankofcanada.ca/valet/observations/FXCNYCAD/json?start_date='||j.month::text||'&end_date='||end_date::text)
   or ((ref->>'fetchedAt')::timestamptz at time zone 'America/Toronto')::date<=end_date or (ref->>'date')::date<j.month or (ref->>'date')::date>end_date or end_date-(ref->>'date')::date>7
   or coalesce(ref->>'rate','') !~ '^[0-9]{1,4}\.[0-9]{8}$' or (ref->>'rate')::numeric<=0
   or coalesce(ref->>'originalCnyCad','') !~ '^[0-9]{1,4}(\.[0-9]{1,12})?$' or (ref->>'originalCnyCad')::numeric<=0
   or round(1/(ref->>'originalCnyCad')::numeric,8)<>(ref->>'rate')::numeric or (ref->>'fetchedAt')::timestamptz>now()+interval '5 minutes' then raise exception 'Release blocked';end if;
  proof:=proof||jsonb_build_array('source_and_reference');
  reason:='rates_changed';
  lock table public.monthly_pricing_rates in share mode;
  expected:=public.auto_release_effective_rates(b.organization_id,j.month);
  if (expected->>'canada_bps')::integer is distinct from p.canada_bps or (expected->>'china_bps')::integer is distinct from p.china_bps or (expected->>'transfer_bps')::integer is distinct from p.transfer_bps then raise exception 'Release blocked';end if;
  reason:='rules_or_calculation';rate:=(ref->>'rate')::numeric;cad:=round(s.period_spend_micros/10000,0)::bigint;
  if q.private_snapshot->>'calculationVersion' is distinct from 'two-agency-v1' or q.private_snapshot->>'rateMode' is distinct from 'automatic'
   or q.private_snapshot->'canadaRule' is distinct from jsonb_build_object('mode','percentage','basis','platform_ad_spend','basisPoints',p.canada_bps,'fixedMinor','0','minimumMinor','0','waiveWhenZero',true)
   or q.private_snapshot->'chinaRule' is distinct from jsonb_build_object('mode','percentage','basis','upstream_total','basisPoints',p.china_bps,'fixedMinor','0','minimumMinor','0','waiveWhenZero',true)
   or q.private_snapshot->'transferRule' is distinct from jsonb_build_object('mode','markup','basisPoints',p.transfer_bps,'fixedMinor','0','bearer','customer','includedInRate',false) then raise exception 'Release blocked';end if;
  ca:=round(cad::numeric*p.canada_bps/10000,0)::bigint;upcad:=cad+ca;adcny:=round(cad*rate,0)::bigint;upcny:=round(upcad*rate,0)::bigint;
  cn:=round(upcny::numeric*p.china_bps/10000,0)::bigint;cost:=round(upcny::numeric*p.transfer_bps/10000,0)::bigint;total:=upcny+cn+cost;
  expected:=jsonb_build_object('sourceCadMinor',cad::text,'canadaFeeCadMinor',ca::text,'upstreamCadMinor',upcad::text,'adCnyMinor',adcny::text,'canadaFeeCnyMinor',(upcny-adcny)::text,'upstreamCnyMinor',upcny::text,'chinaFeeCnyMinor',cn::text,'totalCnyMinor',(upcny+cn)::text,'costMinor',cost::text,'customerCostMinor',cost::text,'agencyCostMinor','0','finalMinor',total::text);
  for key in select jsonb_object_keys(expected) loop if q.private_snapshot->key is distinct from expected->key then raise exception 'Release blocked';end if;end loop;
  if d.source_cad_minor<>cad or d.total_cny_minor<>total then raise exception 'Release blocked';end if;
  proof:=proof||jsonb_build_array('approved_rules_and_recalculation');
  reason:='conflict_or_dispute';
  if exists(select 1 from public.monthly_settlement_reviews where draft_id=d.id)
   or exists(select 1 from public.agency_quote_lifecycle where quote_id=q.id and archived)
   or exists(select 1 from public.monthly_settlement_drafts where binding_id=b.id and month=d.month and id<>d.id)
   or exists(select 1 from public.service_requests where organization_id=b.organization_id and (category='billing' or statement_id is not null) and status<>'resolved')
   or exists(select 1 from public.monthly_client_statements where binding_id=b.id and month=d.month)
   or exists(select 1 from public.monthly_ad_reports where ad_account_id=b.ad_account_id and month=d.month and published_at is not null) then raise exception 'Release blocked';end if;
  reason:='earlier_month_unsettled';
  if exists(select 1 from (select p.first_month as period union select (x.month+interval '1 month')::date from public.monthly_client_statements x where x.binding_id=b.id and x.month>=p.first_month) candidate where candidate.period<j.month and not exists(select 1 from public.monthly_client_statements x where x.binding_id=b.id and x.month=candidate.period)) then raise exception 'Release blocked';end if;
  proof:=proof||jsonb_build_array('no_conflict_dispute_or_gap');
  reason:='amount_limit';
  if p.max_minor is not null and total>p.max_minor then raise exception 'Release blocked';end if;
  select total_cny_minor into previous from public.monthly_client_statements where binding_id=b.id and month<j.month order by month desc limit 1;
  if p.max_growth_bps is not null and previous is not null and ((previous=0 and total>0) or (previous>0 and abs(total-previous)::numeric*10000>previous::numeric*p.max_growth_bps)) then raise exception 'Release blocked';end if;
  proof:=proof||jsonb_build_array('amount_limits');
  reason:='insufficient_available_balance';
  if w.id is null then raise exception 'Release blocked';end if;
  available:=public.refund_available(w.id);
  if available<total then raise exception 'Release blocked';end if;
  proof:=proof||jsonb_build_array('available_prepaid_balance');
  insert into public.monthly_auto_release_runs(job_id,binding_id,draft_id,policy_revision,state,proof)
  values(j.id,b.id,d.id,p.revision,'passed',jsonb_build_object('version','automatic-release-v1','checks',proof,'source_id',s.id,'source_sha256',s.report->>'rawSha256','quote_id',q.id,'policy',to_jsonb(p),'calculated',expected,'reference',ref)) returning id into r;
  reason:='publication_conflict';
  statement:=public.post_monthly_statement_internal(d.id,
   (case when p_test_org is not null then '[ACCEPTANCE-TEST-NOT-PAYABLE] ' else '' end)||to_char(j.month,'YYYY-MM')||' 广告投放及执行服务、综合服务费。',q.private_snapshot,r);
  set constraints public.complete_monthly_statement_posting immediate;
  return jsonb_build_object('state','published','jobId',j.id,'draftId',d.id,'statementId',statement);
 exception when others then
  -- This subtransaction rolls back any partial statement, debit and passed proof before recording the exception.
  insert into public.monthly_auto_release_runs(job_id,binding_id,draft_id,policy_revision,state,reason,proof)
  values(j.id,b.id,j.draft_id,p.revision,'blocked',reason,jsonb_build_object('version','automatic-release-v1','completed_checks',proof,'no_publication',true,'no_debit',true)) on conflict(job_id) do nothing;
  insert into public.audit_events(actor_id,entity_type,entity_id,operation,changes) values(null,'monthly_auto_release_run',j.id,'INSERT',jsonb_build_object('execution','automatic_rules','outcome','manual_required','reason',reason));
  return jsonb_build_object('state','manual_required','jobId',j.id,'draftId',j.draft_id,'reason',reason);
 end;
end $$;
notify pgrst,'reload schema';
-- END 064_authorized_preview_billing_accounts.sql

-- START 065_partner_automatic_settlement.sql
-- Preview worker only. Authorizes calculation/approval, never transfers or verifies payment.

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
-- END 065_partner_automatic_settlement.sql

-- START 066_unified_account_provisioning.sql
-- Unified account entry UI; existing identities and grants are not migrated.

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
-- END 066_unified_account_provisioning.sql

-- START 067_china_service_commission_basis.sql
-- Additional per-assignment commission basis; do not reinterpret old service/total records.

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
-- END 067_china_service_commission_basis.sql

-- START 068_partner_wait_default.sql
-- Change only the default for future assignments; never update existing terms or commissions.

alter table public.partner_assignments alter column wait_days set default 15;
-- END 068_partner_wait_default.sql

-- START 069_partner_legacy_commission_coexistence.sql
-- Approved manual earned commissions remain manual and do not block independent automatic items.
-- Pending review and all unallocated approved deductions still block automatic settlement.

do $$declare definition text;old text;begin
 select pg_get_functiondef('public.run_partner_automation(uuid)'::regprocedure) into definition;
 old:='status=''pending'' or (status=''approved'' and approval_mode<>''automatic_rules'')';
 if position(old in definition)=0 then raise exception 'Unexpected partner automation guard version';end if;
 definition:=replace(definition,old,'status=''pending'' or (status=''approved'' and kind=''adjustment'')');
 execute definition;
end $$;
notify pgrst,'reload schema';
-- END 069_partner_legacy_commission_coexistence.sql

-- START 070_receipt_operator_trace.sql
-- Internal, receipt-scoped attribution. No changes to approvals or posted money.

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
-- END 070_receipt_operator_trace.sql

-- Refresh the Data API schema only after the full transaction succeeds.
notify pgrst, 'reload schema';
commit;
