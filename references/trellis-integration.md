# Trellis Integration

Use this reference inside Trellis-managed projects.

## Responsibility Split

- `agent-stylebook`: user-specific preferences, scoped profile overlays, behavior boundaries, UI taste, quality bar, business-context maps, and profile learning.
- `.trellis/workflow.md`: phase flow, task lifecycle, and required next actions.
- `.trellis/spec/`: project-specific engineering conventions and long-term repository knowledge.
- `.trellis/tasks/`: task-specific PRD, research, context manifests, and execution state.
- `.trellis/workspace/`: session history and cross-session work records.

## Read Order In Trellis Projects

1. Current user instruction.
2. Active Trellis task, if one exists.
3. `.trellis/workflow.md` for required phase behavior.
4. Relevant `.trellis/spec/` files.
5. `agent-stylebook` profile sections relevant to the work.

If Trellis and the profile conflict, Trellis project specs win unless the current user explicitly overrides them.

## During Planning

- Use the profile to reduce low-value questions.
- Ask only preference questions that materially affect the plan.
- Persist task-specific decisions to the Trellis task, not the personal profile.
- Persist reusable call-chain maps in the profile only when they are cross-project and stable.
- Persist context-specific preferences to the narrowest matching profile overlay.

## During Implementation

- Follow Trellis-required pre-development reading and quality checks.
- Use the profile to guide autonomy, UI taste, refactoring boundaries, and final reporting.
- Do not replace Trellis context manifests or specs with private profile rules.
- If the work reveals a stable reusable preference, propose a profile candidate for the active overlay after completion.

## During Finish

- If a lesson is project-specific, update `.trellis/spec/`.
- If a lesson is user-specific and cross-project, propose or record a `agent-stylebook` profile candidate.
- If a lesson only describes what happened, record it in the workspace journal if the user asks for session wrap-up.
