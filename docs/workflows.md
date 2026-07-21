# Workflows

`agent-stylebook` is designed as a workflow-first profile, not a raw memory dump.
The skill starts by routing the request to a small working loop, then loads only
the profile sections and references needed for that loop.

## Core Loop

1. Classify the request: UI, backend, full-stack, business tracing, publishing, or profile maintenance.
2. Load the active profile stack.
3. Load the one reference file that matches the work.
4. Trace business context when the work is repeated or cross-layer.
5. Execute the smallest coherent change or produce the requested analysis.
6. Verify the outcome.
7. Propose profile updates only for durable preferences.

## Workflow Types

| Workflow | Primary reference | Use when |
| --- | --- | --- |
| UI | `references/ui-style.md` | Building or polishing pages, components, interactions, layouts, or visual styles |
| Backend | `references/development-rules.md` | Implementing, fixing, testing, reviewing, or refactoring APIs, jobs, and services |
| Initialization | `references/initialization.md` | Generating safe project guidance, frontend token baselines, or a Codex skill skeleton |
| Full-stack | `references/business-context.md` | A workflow crosses UI, API, service, and data layers |
| Profile maintenance | `references/learning-policy.md` | Remembering or refining stable preferences |
| Trellis collaboration | `references/trellis-integration.md` | A Trellis project already owns task/spec flow |
| Workflow design | `references/workflow-patterns.md` | The user wants a repeatable operating model |

## Trellis Mode

When a project has Trellis:

- Trellis owns task lifecycle, PRD, project specs, and task context.
- `agent-stylebook` owns personal preferences, boundaries, and reusable user habits.
- Project-specific lessons go to `.trellis/spec` or `.trellis/tasks`.
- Cross-project user habits become profile candidates.

## SDD Fallback

When Trellis is not available, use SDD:

1. Clarify the spec.
2. Trace the useful business line or call chain.
3. Implement narrowly.
4. Verify behavior.
5. Save only durable user preferences as candidates.

## Context Strategy

- Prefer `references/task-router.md` as the first read.
- Use `references/workflow-patterns.md` only when the user asks for workflow, process, or stronger operating model.
- Avoid loading all references by default.
- Use business maps to avoid rereading broad code areas.
- Stop gathering context when the implementation boundary is clear enough to act safely.

## UI Delivery

For UI work, resolve decisions in this order: current user request, project design system, active profile, then the default UI delivery baseline. Inspect the existing entry point, components, tokens, icons, and responsive conventions before editing.

Complete the states the workflow needs, then check overflow, overlap, focus, spacing, and responsive behavior. When browser tooling exists, use desktop and mobile screenshots to verify the rendered result instead of relying only on source inspection.

## Initialization Delivery

Initialization scans only evidence from the target repository and defaults to preview. Project mode writes `.agent-stylebook/` guides and only creates `AGENTS.md` when it is absent; existing project guidance needs the explicit `-UpdateAgents` managed-block option. Skill mode creates a compact, valid skill skeleton from an explicit name and description.
