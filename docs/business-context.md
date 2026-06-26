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
- `.trellis/tasks`: task-specific trace notes and research.
- `.trellis/spec`: project-specific long-term knowledge.
- `references/business-context.md`: Codex-facing instructions for building and using the map.

Keep reusable, cross-project maps in `profile.local.md`; keep project-only trace notes in the active Trellis task or spec.

## Example

```md
## Order submit

- Trigger: User clicks submit
- Entry point: `OrderController.submit`
- Call chain: controller -> service -> domain -> repository -> payment gateway
- Files: `order-controller.ts`, `order-service.ts`, `order-repository.ts`
- Boundaries: payment and inventory side effects
- Tests or checks: submit flow test, payment sandbox test
- Last verified: 2026-06-26
- Notes: Start here when tracing checkout flow
```
