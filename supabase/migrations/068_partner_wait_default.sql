-- Change only the default for future assignments; never update existing terms or commissions.
begin;
alter table public.partner_assignments alter column wait_days set default 15;
commit;
