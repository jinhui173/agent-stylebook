# Business Context

Use this reference when tracing an existing business line, locating code paths, or building a call-chain map for a mature system.

## Goal

Keep a compact, reusable map of how a business object or workflow moves through the system.
This reduces context loading for later full-stack work and helps keep code boundaries clear.

## When To Create A Map

- The workflow appears in more than one task.
- You need to trace the same business line repeatedly.
- The code path spans multiple layers or services.
- You want a shared starting point before implementation or review.

## What To Capture

- Business line name.
- User intent or trigger.
- Entry points: UI actions, routes, handlers, jobs, events, schedulers, or API endpoints.
- Call chain: controller or handler -> service -> domain -> repository -> external systems.
- Data objects, state changes, and side effects.
- Boundaries and invariants.
- Important files, classes, functions, or modules.
- Open questions and follow-ups.

## Common Flow Shapes

- UI flow: view -> route -> controller -> application service -> domain -> repository -> external adapter
- Job flow: scheduler -> job -> service -> domain -> repository -> notification or external adapter
- Event flow: publisher -> event -> consumer -> handler -> service -> domain -> repository
- Query flow: view or API -> query handler -> read model -> repository or cache -> response

## How To Work

1. Start from the user-facing action.
2. Trace one hop at a time.
3. Stop at the first stable boundary unless the task needs deeper detail.
4. Record only the path that is relevant to the current business line.
5. Update the map when code changes the flow.

## Update Rules

- Add a new row when a new business line appears.
- Revise a row when the entry point or boundary changes.
- Keep the map short; prefer one row per stable business line.
- Mark the map stale if you are not confident the flow is current.

## Storage Guidance

- Store project-specific maps in the active Trellis task or project spec.
- Store reusable navigation preferences in `profile.local.md`.
- Store context-specific navigation preferences in `profile.work.md`, `profile.personal.md`, or another scoped overlay when the same business line behaves differently across contexts.
- Store reusable, cross-project call-chain maps in `profile.local.md` only when they are stable.
- Do not store raw chat logs, secrets, or giant code dumps.

## Map Template

| Business line | Trigger | Entry point | Call chain | Boundary | Last verified | Notes |
| --- | --- | --- | --- | --- | --- | --- |

## Example Maps

Use these as starting shapes. Replace controller, service, and repository names with the real ones from the current repo.

| Business line | Trigger | Entry point | Call chain | Boundary | Last verified | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| Login auth | User logs in | `AuthController.login` | login page -> auth controller -> auth service -> user repository -> token issuer -> permission cache | session, token, and role boundary | 2026-06-26 | Start here for 401s, expired tokens, or permission bugs |
| Product detail query | User opens a detail page | `ProductQueryController.detail` | detail page -> query API -> read service -> product repository -> stock cache -> pricing service | read-only path and cache freshness | 2026-06-26 | Good for missing fields or slow detail pages |
| Consignment publish | User submits a publish form | `ConsignmentController.create` | form -> validation -> consignment service -> media service -> repository -> approval queue | validation, idempotency, moderation | 2026-06-26 | Good for multi-step write flows |
| Order submit | User clicks submit | `OrderController.submit` | checkout page -> order application service -> inventory check -> payment adapter -> order repository -> notification | payment and inventory side effects | 2026-06-26 | Use for duplicate-submit or retry bugs |
| Workflow approval | Approver approves a task | `TaskController.approve` | task list -> workflow service -> BPM engine -> task repository -> audit log -> notification | workflow state and audit trail | 2026-06-26 | Useful for audit-heavy approval flows |

## Full-Stack Trace Example

Use this when you want to understand the whole path before changing code:

1. Start from the user action: "Submit order".
2. Identify the entry point: UI button -> route -> controller.
3. Trace the write path: controller -> service -> domain -> repository.
4. Mark boundaries: validation, transaction, payment, inventory, and notification.
5. Record the files and modules that own each hop.
6. Verify the map against code before implementing the change.

## Copyable Template

Use this format when starting a new business-line map:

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

## Trace Output Format

When you finish tracing a business line, write a short conclusion like this:

- Summary:
- Entry points:
- Call chain:
- Files:
- Boundaries:
- Risks:
- Verification:
- Next step:

## Code-Finding Workflow

When you need to find code fast:

1. Start from the business line name.
2. Find the entry point from the map.
3. Walk the chain hop by hop.
4. Stop once the boundary is clear enough to work safely.
5. Use the map to narrow the search scope before reading implementation files.

Keep the map short. Prefer one stable business line per table row rather than one giant narrative.
