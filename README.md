# agent-stylebook

`agent-stylebook` is a workflow-first Codex skill for reusable development profiles, UI preferences, engineering rules, safety boundaries, business-context maps, and Trellis-aware workflows.

It helps an AI coding agent follow a user's stable working style without storing raw chat logs. Instead of treating conversation history as memory, it extracts durable preferences into a compact local profile.

It starts with a task router so Codex can load the smallest useful context.
See [references/task-router.md](references/task-router.md) for the load order.
For workflow-style use, it picks one compact loop from [references/workflow-patterns.md](references/workflow-patterns.md) before loading deeper context.

## Automatic Use

Codex discovers this skill from the `SKILL.md` frontmatter. It is designed to load automatically for development work: building or changing code, fixing bugs, refactoring, testing, reviewing, and creating or polishing pages, components, interactions, layouts, responsive behavior, and visual styles.

It does not target translation, general conversation, or non-development writing. For UI tasks, the skill routes to [references/ui-style.md](references/ui-style.md), which keeps project design systems ahead of personal preferences and applies a production-focused frontend delivery baseline when no design system exists.

## Initialize A Project Or Skill

Initialize a project in preview mode first:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\initialize.ps1 -Mode Project -TargetRoot F:\path\to\project
```

Add `-Apply` to create missing `.agent-stylebook/` guidance and, only when no root `AGENTS.md` exists, a minimal entry point. Existing `AGENTS.md` stays unchanged unless `-UpdateAgents` is explicitly supplied. The initializer scans manifests, existing docs, design-token sources, UI dependencies, and package scripts; it writes only detected facts and leaves unknowns for confirmation.

Create a new skill skeleton with a valid name and trigger-oriented description:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\initialize.ps1 -Mode Skill -TargetRoot F:\path\to\skills -SkillName release-notes -SkillDescription "Use when Codex prepares release notes." -Apply
```

See [references/initialization.md](references/initialization.md) for the generated files, fallback token baseline, and overwrite rules.

中文说明在下方。

## Why This Exists

Good AI-assisted development is not only about generating code. It also depends on knowing how a user prefers to work:

- What UI style they like.
- How much refactoring is acceptable.
- Which quality checks must pass before work is considered done.
- When the agent should ask for confirmation.
- How personal preferences should interact with project-level Trellis specs.

`agent-stylebook` gives those preferences a portable, editable home for any
frontend, backend, or full-stack workflow.

It can also keep a compact business-context map for recurring workflows, so future
work can jump back to the right code path faster, understand the logic boundary,
and support frontend, backend, or full-stack work with less context.

## What It Stores

The public skill contains reusable instructions and templates.

Your private preferences live in `profile.local.md`, which is ignored by Git by default.

You can also split private preferences into overlays:

- `profile.work.md` for work-wide preferences.
- `profile.personal.md` for personal-only preferences.
- `profile.<scope>.local.md` for a specific company, client, team, or project group.

Codex reads the base profile first, then the most specific overlay that matches the task.

Typical profile sections include:

- UI and product taste.
- Frontend delivery preferences: density, hierarchy, controls, responsiveness, and visual patterns to avoid.
- Development principles.
- Code quality standards.
- Review and verification habits.
- Communication preferences.
- Safety boundaries.
- Trellis collaboration rules.
- Preference candidates that should not become permanent rules yet.
- Business-context maps for recurring business lines and call chains.

## Who This Helps

- Frontend-only users: UI style, layout density, component behavior, copy tone, and visual boundaries.
- Backend-only users: implementation style, error handling, logging, layering, and testing habits.
- Full-stack users: both sides plus business-context maps and end-to-end boundary tracing.

## Workflow-First Model

The skill acts like a small workflow router:

1. Classify the request.
2. Load the active profile stack.
3. Pick one workflow loop.
4. Trace business context when useful.
5. Execute or review with the right boundaries.
6. Verify, then propose durable profile updates.

See [docs/workflows.md](docs/workflows.md) for the user-facing workflow guide.

## Priority Model

When instructions conflict, Codex should follow this order:

1. Current explicit user instruction.
2. Current task requirements, PRD, research, or active task context.
3. Project rules from `.trellis/spec`, repository docs, or existing code patterns.
4. User profile rules from `profile.local.md`.
5. General engineering judgment.

This keeps the profile useful without letting old preferences override a specific current request.

## Install

### User-Level Install

Use this when you want the skill available across projects.

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\install.ps1
```

Default target:

```text
$HOME\.codex\skills\agent-stylebook
```

If `CODEX_HOME` is set, the target becomes:

```text
$CODEX_HOME\skills\agent-stylebook
```

### Project-Level Install

Use this when you want the skill available only inside one repository.

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\install.ps1 -TargetRoot F:\path\to\project\.agents\skills
```

The installer preserves existing `*.local.md` files during upgrades, so `profile.local.md` will not be overwritten by the public template.

See [docs/installation.md](docs/installation.md) for details.

### Install Like A Marketplace Plugin

To make this repo installable in the Codex plugin browser, publish the GitHub repo and add the
marketplace bundle:

```powershell
codex plugin marketplace add https://github.com/jinhui173/agent-stylebook.git --sparse .agents/plugins
```

Then open Codex, run `/plugins`, and install `agent-stylebook`.

If your local `codex` build does not expose `plugin` commands yet, update to a Codex build with
plugin support first. The public repo still remains installable for users on a plugin-enabled build.

After larger profile edits, run the consistency checker before publishing:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\check-consistency.ps1
```

## Configure Your Profile

Copy the template:

```powershell
Copy-Item .\profile.template.md .\profile.local.md
```

Then fill in stable, reusable preferences. Do not publish `profile.local.md` unless you intentionally want to share your private profile.

## How To Use

Invoke the skill directly:

```text
Use $agent-stylebook to follow my development profile.
```

Or use natural language:

```text
Remember this preference.
Follow my usual UI style.
Use my development rules for this task.
Work with Trellis, but keep my personal profile separate from project specs.
```

## Tool Compatibility

`agent-stylebook` is Codex-native, so Codex can auto-trigger it from the skill metadata.
Other tools cannot load the Codex skill runtime directly, but they can still reuse the same content manually:

- read `profile.template.md` and `references/*.md`
- map the same rules into that tool's memory, project instructions, or plugin system
- keep private profile data in that tool's local/private profile store

In other words: the trigger is Codex-specific, but the profile model is portable.

## File Structure

```text
agent-stylebook/
|-- assets/
|   `-- initialization/
|       |-- project/
|       `-- skill/
|-- SKILL.md
|-- agents/openai.yaml
|-- .agents/plugins/marketplace.json
|-- plugins/agent-stylebook/
|-- references/
|   |-- boundaries.md
|   |-- business-context.md
|   |-- development-rules.md
|   |-- initialization.md
|   |-- learning-policy.md
|   |-- profile-schema.md
|   |-- task-router.md
|   |-- trellis-integration.md
|   |-- workflow-patterns.md
|   `-- ui-style.md
|-- scripts/
|   |-- build-release.ps1
|   |-- check-consistency.ps1
|   |-- initialize.ps1
|   |-- install.ps1
|   `-- test-initialize.ps1
|-- docs/
|   |-- business-context.md
|   |-- installation.md
|   |-- profile-guide.md
|   |-- publishing.md
|   |-- trellis.md
|   `-- workflows.md
|-- profile.template.md
|-- CONTRIBUTING.md
|-- SECURITY.md
`-- LICENSE
```

## Trellis Integration

`agent-stylebook` does not replace Trellis.

Use them together like this:

- `agent-stylebook`: user-level preferences and behavior profile.
- `.trellis/spec`: repository-level engineering rules.
- `.trellis/tasks`: current task requirements, PRDs, and research.

See [docs/trellis.md](docs/trellis.md) for the full workflow.

When Trellis is not available, the fallback is SDD (Spec-Driven Development):
clarify the spec, map the business line if useful, implement the smallest coherent
change, and verify before finishing.

## Publishing Safety

Before publishing or packaging:

- Keep `profile.local.md` out of Git.
- Keep `profile.work.md` and `profile.personal.md` out of Git.
- Keep `*.local.md` out of Git.
- Keep `profile.template.md` as the public starter profile.
- Search for secrets, private names, raw chat logs, and credentials.
- Run `scripts/check-consistency.ps1` and fix any reported conflicts.
- Build a clean release copy with `scripts/build-release.ps1`.

See [docs/publishing.md](docs/publishing.md) for the release checklist.

## 中文说明

`agent-stylebook` 是给 Codex 用的可迁移开发画像 skill。它不保存聊天原文，而是把你反复出现的偏好整理成结构化规则，让后续任务更像“已经认识你”。它同样适合前端、后端和全栈开发者。

它适合记录这些内容：

- 你的 UI 审美
- 你的开发理念
- 你的边界和禁区
- 你的沟通习惯
- 你在 Trellis 里的协作方式
- 重复业务线的调用链和上下文定位方式

## 它怎么工作

Codex 会优先读取：

1. 你当前这次明确说的话
2. 当前 Trellis 任务
3. 仓库里的 `.trellis/spec`
4. 你的 `profile.local.md`
5. 默认工程判断

它不会把聊天原文当成长久记忆，而是把稳定偏好提炼成短规则，保存到 `profile.local.md` 里。

## 工作流优先

它不是把偏好堆进上下文，而是先判断任务类型，再选择一个小工作流：

1. UI 工作流
2. 后端工作流
3. 全栈业务线工作流
4. 画像维护工作流
5. Trellis 协作工作流
6. 无 Trellis 时的 SDD 工作流

这样可以减少上下文浪费，也更容易让 Agent 按边界做事。

## 安装

用户级安装：

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\install.ps1
```

项目级安装：

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\install.ps1 -TargetRoot F:\path\to\project\.agents\skills
```

## 配置你的画像

先复制模板：

```powershell
Copy-Item .\profile.template.md .\profile.local.md
```

然后只填写长期稳定、可复用的偏好。不要把聊天原文、密码、token、客户私密信息放进去。

## 使用方式

直接说：

```text
Use $agent-stylebook to follow my development profile.
```

或者自然语言：

- 以后按我的习惯做
- 记住这个偏好
- 按我的 UI 风格来
- 以后代码都遵守我的规则
- `profile.local.md` 不要提交

## 工具兼容

只有 Codex 能直接按 skill 元数据自动触发它。其他工具不能直接读 Codex 的 skill 运行时，但可以复用同一套公开内容：

- 读取 `profile.template.md` 和 `references/*.md`
- 把规则迁移到那个工具的记忆、项目指令或插件机制里
- 把私有画像放到那个工具自己的本地配置里

## 和 Trellis 的关系

`agent-stylebook` 负责用户画像，`.trellis/spec` 负责项目规范，`.trellis/tasks` 负责当前任务。
如果没有 Trellis，就默认用 SDD（规约驱动开发）：

1. 先澄清目标
2. 先画业务线/调用链
3. 做最小可行修改
4. 做完验证再收尾

## 业务上下文

如果某个业务线会反复出现，就把它记录成调用链地图，后续可以更快定位代码、理解边界、减少上下文消耗。

## License

MIT
