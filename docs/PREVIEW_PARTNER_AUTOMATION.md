# Preview agent commission and settlement automation

Owner authorization: 2026-11-28. Preview only. No payment gateway, bank instruction or automatic payment confirmation.

## Installation and activation

1. Apply `supabase/migrations/065_partner_automatic_settlement.sql` to the existing **Preview** database, after query 66 / migration 064. Suggested saved SQL query: **67 代理佣金与结算自动批准**. This creates no agents, assignments, money, commissions, settlements or enabled policies.
2. Deploy the Preview branch. In 代理与佣金 → 代理账号管理, verify active agent identity, agreement and client assignments; configure 自动核算与批准授权 with first eligible statement month, optional CNY limits, and explicit authorization basis. Saving authority does not turn on the worker.
3. Set `PARTNER_AUTOMATION_ENABLED=true` for **Preview / preview/tenant-isolation only**, then redeploy that branch. Production remains disabled. Existing `MONTHLY_AUTOMATION_ENABLED=true`, reporting configuration, `CRON_SECRET` and the Preview monthly-preparation cron are reused. No additional cron or secret is needed.
4. Every existing worker invocation processes at most one enabled agent, least recently checked first, and at most 25 eligible new statements. Check saved execution status and staff home exceptions. This batch is for current small-scale acceptance, not a high-volume throughput commitment.

Do not run the regenerated new-project bootstrap against an existing database. No SQL, environment variable or hosted authorization has been applied automatically by this development work.

## Rules and evidence

- Default off globally and per agent; AAL2 administrator authorization. No fake employee identity: system rows have `approval_mode=automatic_rules`, null human actors and immutable policy/assignment/calculation proof. Each policy revision retains an immutable authorization snapshot.
- Require active verified dedicated agent, active authorizing admin, exact current identity/agreement/assignment snapshot, authorized Preview test organizations and acceptance-labelled statements. Current Preview scope is the existing fictional company plus the two owner-approved advertisers from migration 064. Real advertiser data may be read; the financial ledger is test-only.
- Eligibility starts at the configured month **and** the authorization save time. Previously issued statements and manual pending/approved/rejected commission records are never silently converted. Reauthorization intentionally leaves previously unprocessed older bills for staff; inspect them explicitly.
- Require published, confirmed-receipt-backed customer bills, no open customer refund/billing dispute, no source difference or adjustment record for the bill. Commission base/rate/waiting period comes from the uniquely effective client-agent assignment; percentage rounding is half-up in integer minor units. Zero commissions do not generate financial rows.
- Current version conservatively sends **any** statement source difference/adjustment to staff, even if customer-side correction has been posted: it does not invent an automatic commission correction. Pending review records and unallocated approved deductions block automatic settlement. Approved positive manual earned commissions remain in their manual workflow and do not block unrelated automatic items; they are never silently included in an automatic settlement.
- One automatic settlement per agent per closed Beijing calendar month (unless a prior one was explicitly rejected). Aggregate approved system commissions from that or earlier statement months only when waiting dates have elapsed. Later arrivals carry forward. Optional per-commission and per-settlement caps are enforced atomically. No positive eligible total means no settlement.
- Repeat or simultaneous ticks cannot duplicate commission or settlement membership. The existing unique statement commission index remains, and a shared transaction advisory lock serializes manual partner actions, policy changes and workers. Customer wallet locks serialize with refunds, bill publication and source/dispute changes.
- A new refund/dispute, assignment change or source adjustment after auto approval blocks offline payment preparation for the automatic settlement and requires staff exception handling. Existing payment recording and independent verification are preserved. Payment execution is still **manual and offline**; no worker calls payment_record/payment_verify or marks paid. Cancellation and already-paid history remain auditable.
- Exceptions roll back the agent's current batch, save a bounded per-agent status and audit entry, and appear in staff home attention. The next agent is not starved. No raw exception text or credentials are returned to the browser/cron response. Retry after lost responses checks authoritative rows; no blind duplicate posting.

## Acceptance

Local PGlite fixtures use only fictional records. Tests check opt-in and role gates, receipt support, amount caps, billing disputes, rollback, exact integer calculations, actor attribution, idempotence, assignment changes, scope, immutable history, client/agent isolation and retained independent offline payment verification.

`node scripts/verify-partner-automation.mjs` uses an isolated, networkless PostgreSQL 17 container and five simultaneous connections. It asserts one approved commission, one approved unpaid settlement/item, no human actor spoofing, no payment records and no wallet balance change. Local checks do not establish hosted installation or successful hosted scheduling.

## Legacy coexistence correction

Saved query **71 历史已批准佣金不阻断自动核算** (`069_partner_legacy_commission_coexistence.sql`) narrows an overly broad guard that treated all approved manual commissions as exceptions. It changes no stored amounts, wait dates, agreements, authorizations or payment states. The next scheduled check refreshes the prior exception status; no reauthorization is needed. Pending records and approved/pending deductions continue to block, preventing overpayment.
