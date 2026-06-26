# Business Context Maps

This guide explains how to keep a compact call-chain map for a business line so
future work can find code faster and keep boundaries clear.

## When To Use It

- The same workflow keeps coming back.
- The code path crosses multiple layers.
- You need a reliable starting point before implementation or review.
- You want the map to survive across tasks.

## What To Record

- Business line name.
- Trigger or user intent.
- Entry point.
- Call chain.
- Files or modules.
- Data objects and state changes.
- Boundary or invariant.
- Side effects.
- Last verified date.
- Notes.

## Suggested Format

```md
## <Business line>

- Trigger:
- Entry point:
- Call chain:
- Files:
- Data objects:
- Boundaries:
- Side effects:
- Tests or checks:
- Last verified:
- Notes:
```

## Keeping It Fresh

- Update the map when the entry point changes.
- Update the map when the boundary changes.
- Mark it stale if you are not sure it still matches the code.
- Prefer one short map per stable business line.

## How It Fits With The Rest

- `profile.local.md`: personal workflow and navigation preferences.
- `profile.work.md` or `profile.personal.md`: context-specific navigation preferences when the same business line behaves differently across environments.
- `.trellis/tasks`: task-specific trace notes and research.
- `.trellis/spec`: project-specific long-term knowledge.
- `references/business-context.md`: Codex-facing instructions for building and using the map.

Keep reusable, cross-project maps in `profile.local.md`; keep project-only trace notes in the active Trellis task or spec.

## Example Maps

Use these as starting shapes. Replace controller, service, and repository names with the real ones from the current repo.

| Business line | Trigger | Entry point | Call chain | Boundary | Last verified | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| Login auth | User logs in | `AuthController.login` | login page -> auth controller -> auth service -> user repository -> token issuer -> permission cache | session, token, and role boundary | 2026-06-26 | Start here for 401s, expired tokens, or permission bugs |
| Product detail query | User opens a detail page | `ProductQueryController.detail` | detail page -> query API -> read service -> product repository -> stock cache -> pricing service | read-only path and cache freshness | 2026-06-26 | Good for missing fields or slow detail pages |
| Consignment publish | User submits a publish form | `ConsignmentController.create` | form -> validation -> consignment service -> media service -> repository -> approval queue | validation, idempotency, moderation | 2026-06-26 | Good for multi-step write flows |
| Order submit | User clicks submit | `OrderController.submit` | checkout page -> order application service -> inventory check -> payment adapter -> order repository -> notification | payment and inventory side effects | 2026-06-26 | Use for duplicate-submit or retry bugs |
| Workflow approval | Approver approves a task | `TaskController.approve` | task list -> workflow service -> BPM engine -> task repository -> audit log -> notification | workflow state and audit trail | 2026-06-26 | Useful for audit-heavy approval flows |
