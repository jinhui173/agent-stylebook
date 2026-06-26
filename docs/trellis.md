# Trellis Integration

`agent-stylebook` complements Trellis. It should not replace Trellis workflow or project specs.

If you keep multiple profile layers, read `profile.local.md` first and then the most specific overlay that matches the current task, such as `profile.work.md` or `profile.personal.md`.

## Responsibility Split

| Layer | Purpose |
| --- | --- |
| Current user instruction | Immediate intent and overrides. |
| `.trellis/tasks` | Current task requirements, PRD, research, and state. |
| `.trellis/spec` | Project-specific engineering rules and long-term repository knowledge. |
| `agent-stylebook` | User-specific preferences, workflow habits, boundaries, UI taste, and reusable business-context maps. |
| General judgment | Fallback when no local rule exists. |

## Recommended Read Order

1. Current user instruction.
2. Active Trellis task, if available.
3. `.trellis/workflow.md`.
4. Relevant `.trellis/spec` files.
5. `agent-stylebook` profile sections relevant to the task.

## Examples

UI task:

- Read current task requirements.
- Read frontend project specs.
- Read the active profile stack if a work or personal overlay applies.
- Read `profile.local.md` UI section if present.
- Read `references/ui-style.md`.

Backend task:

- Read current task requirements.
- Read backend project specs.
- Read the active profile stack if a work or personal overlay applies.
- Read development and boundary preferences from `profile.local.md`.
- Read `references/development-rules.md`.

Profile update task:

- Read `references/learning-policy.md`.
- Read `profile.local.md`.
- Add candidates or stable rules according to confirmation level.

## Conflict Handling

If Trellis project specs conflict with the profile:

- Follow the current user instruction first.
- Otherwise follow Trellis project specs.
- Record a profile candidate only when the conflict suggests the user's preference should change.

Project-specific lessons belong in `.trellis/spec`, not in `profile.local.md`.

If the work reveals a stable reusable preference, propose a profile candidate for the
active overlay after completion.

## No Trellis Fallback

When Trellis is not available, follow SDD (Spec-Driven Development):

1. Clarify the spec and target outcome first.
2. Map the relevant business line or call chain if it helps reduce context.
3. Implement the smallest coherent change.
4. Verify before finishing.
5. Capture durable lessons in the profile or reference files.

SDD is the default fallback. Trellis still wins whenever a Trellis task or spec exists.

Reusable business-context maps should live in `profile.local.md` only when they are
cross-project, stable, and useful for repeated navigation.
