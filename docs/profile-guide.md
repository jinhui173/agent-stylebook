# Profile Guide

`agent-stylebook` separates public skill instructions from private user memory.
The private profile lives in `profile.local.md`.
Codex can auto-trigger the skill, but the same profile structure can be copied into
other tools manually if they do not support Codex skills.

## Create Your Profile

Copy the template:

```powershell
Copy-Item .\profile.template.md .\profile.local.md
```

Then edit the sections that matter to you.

## Profile Stack

Use `profile.local.md` as the base profile.
Add overlays when you need separate contexts:

- `profile.work.md` for work-wide preferences.
- `profile.personal.md` for personal-only preferences.
- `profile.<scope>.local.md` for a specific company, client, team, or project group.

Read the base profile first, then the most specific overlay that matches the current task.

## What To Store

Store stable, reusable preferences:

- UI style and design taste.
- Development rules and quality standards.
- Refactoring boundaries.
- Testing expectations.
- Communication and workflow preferences.
- Actions that require confirmation.

You can also store reusable business-context maps here when the same workflow keeps
coming back and you want a quick path back to the relevant code.

Good examples:

```text
Prefer small, scoped changes that preserve existing architecture.
Ask before adding a new dependency.
For admin UI, prioritize dense operational workflows over marketing-style layouts.
When requirements are clear, implement instead of continuing abstract discussion.
```

Role-specific examples:

```text
Frontend: Keep admin pages dense, utility-first, and scan-friendly.
Backend: Prefer explicit error handling and predictable service boundaries.
Full-stack: Trace the business line first, then change the smallest safe layer.
```

## What Not To Store

Do not store:

- Raw chat logs.
- Secrets, API keys, credentials, or tokens.
- Private client data.
- One-off task decisions.
- Large pasted documents.
- Rules that belong in project docs or `.trellis/spec`.

## Stable Rules vs Candidate Rules

Use `Stable Rules` for confirmed long-term rules.

Use `Candidate Rules` for preferences that might be true but need confirmation.

Promote a candidate when:

- The user explicitly confirms it.
- The same preference appears repeatedly.
- The rule is actionable and does not conflict with project specs.
- The rule belongs in the narrowest matching profile layer.

Keep a candidate when:

- It came from a single task.
- It might be project-specific.
- It conflicts with an older rule and needs confirmation.

## Conflict Notes

Use `Conflict Notes` when a new instruction contradicts an old profile rule.

Example:

```markdown
| Date | Old rule | New instruction | Resolution |
| --- | --- | --- | --- |
| 2026-06-25 | Prefer no new dependencies. | Add a chart library for this dashboard. | Current task overrides old rule; ask whether dependency rule should change. |
```

## Recommended Update Prompt

Use this prompt after a few tasks:

```text
Use $agent-stylebook to review this session and propose profile updates. Do not save raw chat text; only propose stable or candidate rules.
```

If the session revealed a reusable but unconfirmed preference, ask for confirmation
and propose the correct profile layer before saving it.
