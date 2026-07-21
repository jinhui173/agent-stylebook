# Task Router

Use this reference first when deciding what to load.

## Universal Order

1. Current explicit user instruction.
2. Active Trellis task, PRD, research, or project spec.
3. Request type router below.
4. Active profile stack.
5. General engineering judgment.

## Request Types

| Request | Load first | Then | Output |
| --- | --- | --- | --- |
| Memory or profile update | `references/learning-policy.md`, `references/profile-schema.md`, active profile stack | candidate/conflict sections | compact candidate or saved rule |
| UI or frontend work | `references/ui-style.md`, `references/boundaries.md`, active profile `UI Style` | project entry points, components, tokens, layout, task/spec | feature-complete UI change with responsive and visual verification when available |
| Implementation, bug fix, refactor, or review | `references/development-rules.md`, `references/boundaries.md`, active profile `Development Rules` | relevant code, task/spec | smallest coherent change or evidence-backed findings, verify |
| Project or skill initialization | `references/initialization.md`, `references/boundaries.md` | target manifests, docs, design tokens, UI dependencies, and existing `AGENTS.md` | preview first, then safe generated project guidance or skill skeleton |
| Business-line tracing | `references/business-context.md`, active profile `Business Context Maps` | task/spec notes, code path | call chain, boundaries, files |
| Workflow design or stronger operating model | `references/workflow-patterns.md`, active profile `Workflow Preferences` | task/spec, business map when useful | reusable workflow loop |
| Trellis planning or workflow | `references/trellis-integration.md`, active profile `Workflow Preferences` | `.trellis/workflow.md`, `.trellis/spec/`, `.trellis/tasks/` | phase-aware plan or execution |
| Install or publish | `docs/installation.md`, `docs/publishing.md`, `scripts/check-consistency.ps1` | `scripts/build-release.ps1`, `scripts/install.ps1` | clean install or release steps |
| No Trellis available | active profile stack, `references/business-context.md` as needed | SDD | smallest coherent change and verification |

## Ask Or Act

| Situation | Ask | Proceed |
| --- | --- | --- |
| Scope changes the result materially | Yes | No |
| Multiple valid UI directions exist | Yes | Existing design system or explicit spec already points to one |
| Action is destructive, publishes, or migrates data | Yes | Reversible or read-only work |
| Preference looks one-off or task-specific | Yes | Repeated, explicit, or reusable preference |

## Short Recipes

- UI: load `references/ui-style.md`, `references/boundaries.md`, and the active `UI Style`; inspect the existing design system before editing; match product density and control patterns; verify workflow states, overflow, and responsive behavior.
- Initialization: load `references/initialization.md` and `references/boundaries.md`; inspect the target and run `scripts/initialize.ps1` without `-Apply`; preserve existing docs unless the user explicitly chooses the managed update path.
- Backend: load `references/development-rules.md`, `references/boundaries.md`, and the active `Development Rules`; search helpers first; make the smallest coherent change; verify behavior.
- Full-stack: load `references/business-context.md`, the active `Business Context Maps`, and the relevant Trellis task or spec; trace the business line before editing; update the map if the path is stable.
- Workflow-first: load `references/workflow-patterns.md`; pick one loop, then load only the profile sections and references that loop requires.

## Active Profile Stack

- Read `profile.local.md` first.
- Then read the most specific matching overlay: `profile.work.md`, `profile.personal.md`, or `profile.<scope>.local.md`.
- Keep overlays private.
- Do not let an overlay override the current explicit user instruction or a project spec.

## Self-Refinement

After a task, if a reusable preference emerged, propose a `Candidate Rules` entry for the narrowest matching profile layer.
Do not silently save it unless the user explicitly asked to remember or save the rule.
