---
name: agent-stylebook
description: "Apply a user's reusable development profile and workflow to software work. Use for requests to build, modify, debug, refactor, test, or review code; create or improve pages, components, UI, interactions, layouts, responsive behavior, or visual styles; initialize project documentation, frontend design tokens, UI conventions, or a Codex skill skeleton; trace an application workflow; or record stable engineering and UI preferences. Trigger for natural-language requests such as \"做页面\", \"改样式\", \"初始化项目文档\", \"生成前端配色\", \"创建技能骨架\", \"修 Bug\", \"review 代码\", \"按我的习惯开发\", and their English equivalents. Do not use for translation, general conversation, or non-development writing."
---

# agent-stylebook

Use this skill to follow a user's stable development profile without loading raw chat history.
Keep the context thin: read the task router, then only the sections it points to.

## Fast Path

1. Read `references/task-router.md` and `references/profile-schema.md`.
2. Build the active profile stack: `profile.local.md`, then the most specific matching overlay.
3. Follow current explicit user instruction, then task/spec, then project rules and existing code patterns, then the active profile stack.
4. For UI work, read `references/ui-style.md` and `references/boundaries.md`; inspect the existing design system, components, tokens, and layout before designing or editing.
5. For implementation, bug-fix, refactor, and review work, read the routed engineering references and preserve existing architecture.
6. For project or skill initialization, read `references/initialization.md`; inspect the target first and run the initializer in preview mode before writing.
7. For workflow-first requests, read `references/workflow-patterns.md` and pick one loop before loading deeper context.
8. Verify the delivered behavior; for UI work, verify responsive layout and visual states when the project toolchain allows it.
9. When a durable preference appears, propose a `Candidate Rules` entry instead of silently saving it.
10. In Trellis projects, let Trellis govern task flow and use this skill for user-specific preferences. If no Trellis exists, fall back to SDD.

## Publish Rule

Keep the public skill generic and reusable. Do not store private user data, raw chat logs, secrets, or personal names in publishable files.
