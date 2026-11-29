# Customer rate change / renewed automatic-release consent audit

Vancouver date: 2026-11-28. Read-only product audit; no hosted database/configuration writes or behavior changes.

## Confirmed

- `060_automatic_release_pricing_defaults.sql`, `auto_release_effective_rates`: customer > system > built-in 1500/2000/500 basis points, per field, using the statement month and effective-month rules.
- `get_monthly_auto_release_rates` displays rates for max(first settlement month, current account-local month). A future-effective rate is not necessarily the displayed/current authorization rate yet.
- `configure_monthly_auto_release` rejects stale displayed-rate tokens and saves exact authoritative rates, authorization time, author and revised consent. It does not reprice drafts, cancel jobs or clear release attempts.
- `063_api_monthly_billing_readiness.sql`, `claim_monthly_automation`: newly claimed tasks retrieve effective customer/system pricing for the job's month. Existing jobs are unique per binding/month and only explicitly cancelled jobs are requeued by the insert conflict branch.
- `064_authorized_preview_billing_accounts.sql`, `release_automatic_month`: authoritative effective rates must match authorized rates; quote rules and integer recalculation must also match. No mismatch causes a debit.

## Important boundary

The release function rejects jobs created before the latest policy authorization (`j.created_at < p.authorized_at`), including running or prepared tasks. Renewing consent therefore does **not** make an existing task use the new consent, even before considering old quote contents.

A blocked attempt creates a persistent `monthly_auto_release_runs` row. The worker selects only prepared jobs without such a row. Saving consent does not remove or invalidate that row, so an already-blocked job is not automatically retried. Its month needs explicit exception handling through the existing manual workflow; do not delete history or regenerate duplicate statements to work around it.

Thus the stated design is implemented for **new tasks created after renewed consent**. It is not automatic recovery/repricing of in-flight or previously blocked jobs. Already-published statements remain immutable; future-effective pricing does not retroactively change an older billing month.

## Executed local tests

`tests/monthly-source-stabilization-database.test.ts` adds three scenarios against migrations through 064:

1. Initially authorize defaults, replace customer rates with 10%/15%/3%, renew consent **before job creation**, then prepare/publish once at the new rates. CAD100 at fixture FX1 gives CNY129.80; balance decreases exactly once from 1000.00 to 870.20.
2. Prepare an old-rate task, change rates and renew consent: `manual_required / authorization_changed`, no statement and no debit.
3. Let a task block on changed rates, then renew consent: later release returns idle without silently retrying the blocked task, still no statement.

Together with existing automatic-release API tests: 20 passed. Fictional local database fixtures only; not hosted acceptance. No production or Preview runtime code was changed in this audit.
