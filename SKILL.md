---
name: agent-stylebook
description: "Record and apply a user's long-term development profile, scoped profile overlays, UI preferences, code quality rules, business-context call-chain maps, behavior boundaries, Trellis collaboration habits, and profile update candidates. Use when the user asks to work according to their habits for frontend, backend, or full-stack tasks; remember preferences; update stable rules; switch between work/personal stylebooks; design UI in their style; trace business lines or call chains; enforce personal development standards; or coordinate personal preferences with Trellis project specs and tasks."
---

# agent-stylebook

Use this skill to follow a user's stable development profile without loading raw chat history. Treat the profile as a compact rulebook layered on top of current instructions, Trellis task context, and project specs.

## Context Routing

Read only the sections needed for the current task:

- First choose the active profile stack using `references/profile-schema.md`: base `profile.local.md`, then an optional scoped overlay such as `profile.work.md`, `profile.personal.md`, or `profile.<scope>.local.md` when the task or user names that scope.
- UI work: `references/ui-style.md`, `references/boundaries.md`, and the `UI Style` section from the active profile stack.
- Coding work: `references/development-rules.md`, `references/boundaries.md`, and the `Development Rules` section from the active profile stack.
- Business tracing: `references/business-context.md`, the `Business Context Maps` section from the active profile stack, and any project-specific Trellis task or spec notes for the workflow being mapped.
- Planning or workflow questions: `references/trellis-integration.md` and the `Workflow Preferences` section from the active profile stack.
- Profile updates: `references/learning-policy.md`, `references/profile-schema.md`, and the candidate/conflict sections from the active profile stack.

This skill is Codex-native, but the profile model is portable. Other tools can reuse the same rules manually through their own memory or prompt systems.
It works for frontend-only, backend-only, and full-stack users alike.

## Profile Layers

Keep these layers separate:

- `profile.local.md`: private base profile shared across contexts.
- `profile.work.md` / `profile.personal.md`: optional private overlays for common work or personal contexts.
- `profile.<scope>.local.md`: optional private overlay for a specific company, client, team, or project group.
- `.trellis/spec`: project-specific rules and conventions.
- `.trellis/tasks`: current task context, PRDs, and research.
- `references/business-context.md`: reusable call-chain mapping guidance.
- `Business Context Maps` in the active profile stack: reusable business-line traces and code-finding notes.

This applies to frontend-only, backend-only, and full-stack workflows.

If no Trellis exists, use the profile plus the business-context map as the main
context-reduction tools, then fall back to SDD.
That applies whether the task is frontend, backend, or cross-layer.

## Default Without Trellis

If no Trellis task, workflow, or project spec is available, default to SDD
(Spec-Driven Development):

1. Clarify the spec and expected outcome first.
2. Record the smallest useful call chain or behavior map.
3. Implement the smallest coherent change from that spec.
4. Verify the result before reporting completion.
5. Save durable lessons back into `profile.local.md` or the appropriate reference.

Use SDD as the fallback development model, but keep Trellis higher priority whenever
Trellis context exists.

## Learning Rules

Only promote durable preferences into `profile.local.md` when they are explicit,
repeated, or clearly reusable. Keep session-only observations out of the long-term
profile. When a new preference conflicts with an older one, record the conflict
instead of silently overwriting history.

At the end of implementation, review, or planning work, run a short self-refinement
check. If the session revealed a reusable preference, propose a `Candidate Rules`
entry for the active profile stack. Do not update private profiles silently unless
the user explicitly asked the agent to remember or save that rule.

## Publishing Rule

Keep the public skill generic and reusable. Do not store private user data, raw chat
logs, secrets, or personal names in the publishable files.

## Quick Start

1. Read `references/profile-schema.md` to understand the profile structure.
2. Build the active profile stack:
   - Read `profile.local.md` if it exists.
   - If the user or repo context names a scope, read the matching overlay if it exists: `profile.work.md`, `profile.personal.md`, or `profile.<scope>.local.md`.
   - If no private profile exists, read `profile.template.md` only as a blank profile model.
3. Load only the reference files needed for the request:
   - `references/ui-style.md` for UI, frontend design, layout, color, interaction, or visual polish.
   - `references/development-rules.md` for implementation, refactoring, debugging, review, tests, or quality.
   - `references/boundaries.md` for permissions, scope, confirmation, git, destructive actions, or safety.
   - `references/learning-policy.md` when the user asks to remember something or when a stable preference may need to be recorded.
   - `references/trellis-integration.md` when working inside a Trellis-managed project.

## Priority Order

Resolve conflicts in this order:

1. Current explicit user instruction.
2. Current task requirements, PRD, research, or active task context.
3. Project rules from `.trellis/spec/`, repository docs, or existing code patterns.
4. User profile rules from `profile.local.md`.
5. General engineering judgment.

When rules conflict, follow the higher-priority source. If the conflict suggests a stable preference changed, record it as a profile update candidate instead of silently rewriting the profile.

Within the same priority level, a scoped overlay wins over the base profile. For
example, `profile.work.md` can narrow or override `profile.local.md` during work
tasks, but current user instructions and project specs still win.

## Operating Workflow

1. Classify the request as discussion, planning, implementation, review, or profile maintenance.
2. Load the smallest useful profile context, starting with the relevant sections instead of the whole profile when possible.
3. If the project uses Trellis, let Trellis govern workflow and project specs; use this skill for user-specific preferences.
4. Before implementation, mention only high-impact profile assumptions that affect the work.
5. During implementation, prefer existing project patterns and the user's stable quality bar.
6. During review or finish, check whether any new user preference should become a profile candidate.
7. When packaging or publishing this skill, run `scripts/check-consistency.ps1` if it is available.

## Learning Workflow

Do not save raw conversation text. Extract stable, reusable rules.

Create or update a candidate when:

- The user says "remember this", "always do this", "from now on", "this is my rule", or an equivalent phrase in another language.
- The same preference appears repeatedly across tasks.
- The user corrects behavior in a way that should prevent future mistakes.

Promote a candidate to a stable rule only when:

- The user explicitly confirms it, or
- The rule has appeared repeatedly and does not conflict with project specs or newer user instructions.

Keep profile updates short, specific, and actionable.

## Self-Refinement Output

When a task reveals durable user preference, output a compact proposal instead of
silently editing memory:

```md
Profile update candidate:
- Scope: base | work | personal | <scope>
- Section: Stable Rules | UI Style | Development Rules | Workflow Preferences | Boundaries | Business Context Maps
- Candidate: <short actionable rule>
- Evidence: <brief reason, no raw chat log>
- Needs confirmation: yes/no
```

If the user says to save it, add it to the selected private profile. If the rule
is project-specific, put it in `.trellis/spec` or the task notes instead.

## Publishing Rule

Keep this skill publishable. Do not put private user preferences into the public skill. Store private preferences in `profile.local.md`, which should remain local. Distribute `profile.template.md` as the reusable starter profile.
