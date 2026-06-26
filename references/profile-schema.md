# Profile Schema

The user profile is a compact, structured rulebook. It should help future agents act consistently without loading raw conversation history.

## Files

- `profile.local.md`: private user profile. Read it when present. Do not publish private contents.
- `profile.template.md`: public starter template. Use it only when no private profile exists or when helping a new user initialize their own profile.
- `references/*.md`: public operating rules for this skill.

## Sections

- `Stable Rules`: confirmed long-term rules that should be followed across projects.
- `UI Style`: reusable design taste, layout preferences, component preferences, and visual dislikes.
- `Development Rules`: coding style, refactoring boundaries, testing standards, and quality expectations.
- `Workflow Preferences`: how the user wants planning, questions, progress updates, and final reports handled.
- `Boundaries`: actions that require confirmation, actions that are forbidden, git preferences, and privacy rules.
- `Business Context Maps`: reusable call-chain traces, entry points, boundaries, and code-finding notes for repeating business lines.
- `Candidate Rules`: inferred or newly stated preferences that are not stable yet.
- `Conflict Notes`: old and new rules that conflict, with the chosen resolution.

## Rule Format

Write rules as short action statements:

- Good: "Prefer small, scoped changes that follow existing project patterns."
- Good: "Ask before introducing a new dependency."
- Bad: "The user likes clean code."

Each stable rule should be:

- Reusable across tasks.
- Specific enough to change behavior.
- Not already covered by higher-priority project specs.
- Free of raw private conversation text.

## Context Optimization

Load only the profile sections needed for the task:

- UI work: `UI Style`, relevant `Stable Rules`, and `Boundaries`.
- Coding work: `Development Rules`, relevant `Stable Rules`, and `Boundaries`.
- Trellis work: `Workflow Preferences`, `Development Rules`, and `references/trellis-integration.md`.
- Business-line tracing: `Business Context Maps`, `Development Rules`, and `references/business-context.md`.
- Profile updates: `Candidate Rules`, `Conflict Notes`, and `references/learning-policy.md`.
