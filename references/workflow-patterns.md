# Workflow Patterns

Use this reference when the user asks for a repeatable workflow, a stronger operating model, or a workflow-first version of the profile.

## Goal

Turn the user's profile into a small set of reusable working loops instead of a pile of preferences.
Load one workflow pattern, then load only the profile and reference sections needed by that pattern.

## Universal Loop

1. Intake: identify the request type, target layer, risk, and expected output.
2. Context route: read the task router, active profile stack, and only the relevant references.
3. Business trace: for repeated or cross-layer work, map the entry point, call chain, owner files, and boundary.
4. Execute: make the smallest coherent change or produce the requested analysis.
5. Verify: run the relevant checks or explain why they are unavailable.
6. Refine memory: propose a candidate rule only when a durable preference appeared.

## Frontend Workflow

1. Read UI style, boundaries, and active profile `UI Style`; resolve user, project, profile, and baseline precedence.
2. Inspect the screen entry point, shared components, icon library, design tokens, responsive conventions, and product type.
3. Implement the smallest coherent surface that satisfies the workflow, reusing project patterns and making required loading, empty, error, disabled, and interactive states complete.
4. Check responsive behavior, overflow, spacing, contrast, focus visibility, and interaction states.
5. Run the closest frontend checks; when browser tooling is available, inspect desktop and mobile screenshots for layout, overlap, and asset rendering.
6. Propose a UI preference candidate only if the preference is reusable.

## Initialization Workflow

1. Read initialization and boundary guidance, then inspect the target root for manifests, documentation, design-token evidence, UI libraries, and existing `AGENTS.md`.
2. Run `scripts/initialize.ps1` in preview mode and report the planned files, detected facts, and unresolved items.
3. Use `-Apply` only for the agreed target. Preserve existing generated files unless the user explicitly selects `-Force`.
4. Leave existing `AGENTS.md` untouched by default; use `-UpdateAgents` only for the marked Agent Stylebook block.
5. Verify the generated files are complete, private profiles are absent, and existing design-token sources were not duplicated.

## Backend Workflow

1. Read development rules, boundaries, and active profile `Development Rules`.
2. Trace the handler, service, repository, job, or event chain needed for the task.
3. Preserve existing layering and error-handling conventions.
4. Run the closest lint, type-check, unit, integration, or targeted verification command.
5. Record project-specific discoveries in Trellis/spec or task notes, not the personal profile.

## Full-Stack Workflow

1. Read business context, development rules, UI style when relevant, and active business maps.
2. Start from the user action or API contract.
3. Trace UI -> API -> service -> domain -> repository -> side effects.
4. Mark boundaries before editing: validation, transaction, permission, cache, payment, inventory, notification, or audit.
5. Implement at the narrowest layer that owns the behavior.
6. Verify both contract and visible behavior when the toolchain allows it.

## Profile Maintenance Workflow

1. Classify the observed preference as stable, candidate, conflict, or task-only.
2. Choose the narrowest layer: base, work, personal, or scope-specific overlay.
3. Write a short actionable rule, not a raw quote or conversation log.
4. Ask before promoting a candidate unless the user explicitly said to remember or save it.
5. Keep publishable files free of private preferences.

## Trellis And SDD

- In Trellis projects, Trellis owns task flow, project specs, and task context.
- `agent-stylebook` owns user preferences, working habits, and reusable profile maps.
- Without Trellis, use SDD: clarify the spec, trace the useful call chain, implement narrowly, verify, and propose durable profile updates.

## Context Budget Rules

- Load `references/task-router.md` first.
- Load exactly one primary workflow pattern unless the task is explicitly cross-layer.
- Load profile sections, not whole profiles, when the structure allows it.
- Prefer business maps and specs over rereading broad code areas.
- Stop loading context once the boundary is clear enough to act safely.
