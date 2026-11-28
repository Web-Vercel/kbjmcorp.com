# Unified account creation and identity configuration

Owner authorization: 2026-11-28. Preview only.

## Entries

- External business accounts: client, agent, investor. Agent creation and existing-user registration use the existing dedicated agreement/identity functions, not single-company client grants. Agent pause/enable controls now appear in the same external account list; assignments, commission terms and automation authorization remain in agent management.
- Internal accounts: administrator, finance preparer, finance reviewer, advertising operations, sales. The form shows only relevant fields. Finance duties are assigned to China, advertising operations to Canada, following the existing role model. Initial provisioning grants one selected duty only and leaves the staff identity paused. Administrator provisioning requires explicit extra consent.
- Sales retain the pre-existing company-scoped `sales` access model, sign-in behavior and permissions; putting sales in the internal management category does not silently convert it to a privileged staff operator. Sales require their assigned company and receive no administrator, preparation or review role.
- Existing accounts must not be recreated. Registration of an already-existing but unconfigured Auth user requires its exact UUID and verified email. The interface does not enumerate the entire Auth user directory. Existing client, agent and staff identities cannot be converted through these initial-registration forms. Existing staff duties are still adjusted through the personnel responsibilities entry.
- Investors keep their current all-business read-only permission. The existing schema still needs a registration organization for their identity; that field does not narrow or expand their established visibility.

## Install

Apply `supabase/migrations/066_unified_account_provisioning.sql` to Preview after saved query 67. Suggested saved query name: **68 统一账号创建与人员授权**. This creates an empty staff display-profile table and guarded provisioning/state RPCs. No accounts, grants, financial records or activations are seeded. No new environment variables are needed. Never run the complete new-project bootstrap against an existing database.

Internal account creation checks the new RPC is available before invoking the Auth Admin SDK. Missing setup prevents Auth creation. Successful creation provisions access paused. If Auth creation succeeds but authorization is uncertain, return its UUID for recovery through the existing-user form; do not create another Auth user. Passwords are cleared from forms and never stored in application tables or audit data.

## Guards

AAL2 administrator and Preview API guard; independent verification consent; 16-character password minimum; server-derived unit mappings; verified matching Auth email; no existing staff/client/agent/membership collision; explicit administrator confirmation. State changes cannot pause the current administrator, alter a role, remove MFA or delete history. Shared advisory serialization prevents simultaneous admins pausing each other into a zero-admin state. State changes enforce an existing credential-session cutoff, so old sessions stay invalid even after re-enabling.

New profiles supply display names to the existing administrator-only managed account listing. Profile reads and writes remain restricted; role-scoped external identities never receive staff profile notes.

## Verification

UI tests cover all internal/external choices, agent-specific fields and dedicated endpoint, administrator consent, assigned-company sales and existing-user forms. API tests cover guards, setup checks before Auth writes, paused provisioning, partial-result recovery and state-only changes. Database tests cover exact duty grants, no finance review escalation, incompatible identity rejection, default pause, explicit activation and fresh sessions, stale versions, self protection and unchanged financial records.

`node scripts/verify-internal-account-provisioning.mjs` uses an isolated networkless PostgreSQL 17 container and simultaneous requests by two admins to pause each other. Exactly one succeeds and one is rejected; at least one active administrator remains, with no financial records created. Local checks do not establish hosted installation or account creation.
