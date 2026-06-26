---
name: agent-stylebook
description: "Record and apply a user's long-term development profile, task routing, scoped profile overlays, UI preferences, code quality rules, business-context call-chain maps, behavior boundaries, Trellis collaboration habits, and profile update candidates. Use when the user asks to work according to their habits for frontend, backend, or full-stack tasks; remember preferences; update stable rules; switch between work/personal stylebooks; design UI in their style; trace business lines or call chains; enforce personal development standards; or coordinate personal preferences with Trellis project specs and tasks."
---

# agent-stylebook

Use this skill to follow a user's stable development profile without loading raw chat history.
Keep the context thin: read the task router, then only the sections it points to.

## Fast Path

1. Read `references/task-router.md`.
2. Read `references/profile-schema.md`.
3. Build the active profile stack: `profile.local.md`, then the most specific matching overlay.
4. Follow current explicit user instruction, then task/spec, then project rules, then the active profile stack.
5. For workflow-first requests, read `references/workflow-patterns.md` and pick one loop before loading deeper context.
6. When a durable preference appears, propose a `Candidate Rules` entry instead of silently saving it.
7. In Trellis projects, let Trellis govern task flow and use this skill for user-specific preferences.
8. If no Trellis exists, fall back to SDD.

## Publish Rule

Keep the public skill generic and reusable. Do not store private user data, raw chat logs, secrets, or personal names in publishable files.
