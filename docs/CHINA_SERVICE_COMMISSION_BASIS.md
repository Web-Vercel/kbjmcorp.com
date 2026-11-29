# China service fee commission basis

Owner authorization: 2026-11-28 Vancouver. Preview only.

Apply `supabase/migrations/067_china_service_commission_basis.sql` to the existing Preview database after saved queries 67 and 68. Suggested saved query name: **69 中国服务费独立计佣口径**. It adds `china_service` as a third assignment basis, without changing any existing assignments, commissions, authorizations or posted bills. No new environment variable is required. Never run the complete new-project bootstrap on an existing database.

## Independent per-company choices

- `service`: unchanged published `service_cny_minor`, including the customer's cross-border charges. Explicit UI label: 账单服务费（含客户承担的跨境费用）.
- `total`: unchanged published total. Kept for existing agreements and history.
- `china_service`: 中国服务费（不含跨境费用）. Read `chinaFeeCnyMinor` from the immutable quote pinned through this published statement's settlement draft. Do not use current system/customer pricing or recompute from today's percentages. Advertising cost, Canadian management fees and cross-border charges are excluded.

The new basis verifies quote/draft organization and month, original statement upstream amount, final total and `China fee + customer cross-border charge = published service fee`. Missing, malformed or inconsistent detail fails closed; it never falls back to total, legacy service fees or a fabricated zero.

Both manual commission preparation and automatic rule approval use one private database helper. Percentage rounding and integer minor-unit arithmetic remain unchanged. Agents can have different bases, percentages and waiting periods for different client enterprises/effective periods. Published commission base, basis and percentage remain immutable; old records are not reinterpreted. Newly adding or changing assignments requires reconfirming the agent's automation authorization under the existing snapshot guard.

## Hosted next step

After query 69 and a Ready Preview deployment, add Brianna's assignment with **中国服务费（不含跨境费用）**, the separately agreed commission percentage, effective month and waiting days. Keep the fictional company's existing assignment untouched. Verify both company agreements, then save the agent's automatic approval authorization and separately enable the Preview worker if desired. No hosted agreement or flag is changed by this code update.

## Local validation

A single agent serves two fictional companies at 5%: legacy service fee CNY250 yields CNY12.50, China-only CNY200 yields CNY10, cross-border CNY50 excluded. Manual and automatic calculation match; both system-approved items can aggregate CNY22.50; when the old CNY12.50 item is already human-approved under a 30-day agreement, it remains manual and only the new CNY10 item enters the automatic settlement, without a payment. Later customer pricing changes do not alter the pinned published basis. Missing and inconsistent fee detail blocks manual preparation and creates an automation exception. UI/API tests cover explicit basis choice/labels and prohibit browser-supplied base overrides. A networkless PostgreSQL17 concurrency check verifies the new basis under five simultaneous workers with no duplicate settlement or payment.

## Default waiting period

New assignment forms and validated API requests default to **15 calendar days**, for every basis. Explicit customer-agent terms take precedence, including existing 30-day agreements. Saved query **70 新建计佣默认等待15天** (`068_partner_wait_default.sql`) changes only the database insert default; it does not update existing assignments or commission eligibility dates. No runtime flag is required.
