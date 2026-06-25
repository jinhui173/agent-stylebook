# Trellis Integration

`agent-stylebook` complements Trellis. It should not replace Trellis workflow or project specs.

## Responsibility Split

| Layer | Purpose |
| --- | --- |
| Current user instruction | Immediate intent and overrides. |
| `.trellis/tasks` | Current task requirements, PRD, research, and state. |
| `.trellis/spec` | Project-specific engineering rules and long-term repository knowledge. |
| `agent-stylebook` | User-specific preferences, workflow habits, boundaries, and UI taste. |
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
- Read `profile.local.md` UI section if present.
- Read `references/ui-style.md`.

Backend task:

- Read current task requirements.
- Read backend project specs.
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
