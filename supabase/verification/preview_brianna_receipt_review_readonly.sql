-- PREVIEW ONLY: inspect the existing fictional Brianna receipt. No writes.
-- Confirm project ziijwwbcpuynkaxsbdvg in the dashboard. Do not create another receipt.
begin read only;
set local statement_timeout='15s';
with receipt as (
 select id,status,prepared_by,reviewed_by,amount_minor
 from public.bank_receipts
 where id='e600c0c1-a2f2-4016-8a84-0f5287616d45'::uuid
 and bank_reference='FICTIONAL-TEST-BRIANNA-20261128-001'
), posting as (
 select count(*) n,coalesce(sum(amount_minor),0) amount
 from public.wallet_entries
 where source_reference='bank-receipt:e600c0c1-a2f2-4016-8a84-0f5287616d45'
)
select
 (select count(*)=1 from receipt) as receipt_found,
 coalesce((select status='credited' from receipt),false) as credited,
 coalesce((select reviewed_by is not null and reviewed_by<>prepared_by from receipt),false) as different_preparer_and_reviewer,
 coalesce((select amount_minor=1000000 from receipt),false) as expected_test_amount,
 (select n=1 from posting) as exactly_one_posting,
 coalesce((select posting.amount=receipt.amount_minor from posting cross join receipt),false) as posting_matches_receipt;
rollback;
