# agent-stylebook

`agent-stylebook` is a Codex skill for reusable development profiles, UI preferences, engineering rules, safety boundaries, and Trellis-aware workflows.

It helps an AI coding agent follow a user's stable working style without storing raw chat logs. Instead of treating conversation history as memory, it extracts durable preferences into a compact local profile.

中文说明在下方。

## Why This Exists

Good AI-assisted development is not only about generating code. It also depends on knowing how a user prefers to work:

- What UI style they like.
- How much refactoring is acceptable.
- Which quality checks must pass before work is considered done.
- When the agent should ask for confirmation.
- How personal preferences should interact with project-level Trellis specs.

`agent-stylebook` gives those preferences a portable, editable home.

## What It Stores

The public skill contains reusable instructions and templates.

Your private preferences live in `profile.local.md`, which is ignored by Git by default.

Typical profile sections include:

- UI and product taste.
- Development principles.
- Code quality standards.
- Review and verification habits.
- Communication preferences.
- Safety boundaries.
- Trellis collaboration rules.
- Preference candidates that should not become permanent rules yet.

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

## File Structure

```text
agent-stylebook/
|-- SKILL.md
|-- agents/openai.yaml
|-- references/
|   |-- boundaries.md
|   |-- development-rules.md
|   |-- learning-policy.md
|   |-- profile-schema.md
|   |-- trellis-integration.md
|   `-- ui-style.md
|-- scripts/
|   |-- build-release.ps1
|   `-- install.ps1
|-- docs/
|   |-- installation.md
|   |-- profile-guide.md
|   |-- publishing.md
|   `-- trellis.md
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

## Publishing Safety

Before publishing or packaging:

- Keep `profile.local.md` out of Git.
- Keep `*.local.md` out of Git.
- Keep `profile.template.md` as the public starter profile.
- Search for secrets, private names, raw chat logs, and credentials.
- Build a clean release copy with `scripts/build-release.ps1`.

See [docs/publishing.md](docs/publishing.md) for the release checklist.

## 中文说明

`agent-stylebook` 是一个给 Codex 用的“开发画像 Skill”。
它的目标不是保存聊天原文，而是把你反复出现的开发偏好整理成结构化规则，让 Codex 以后更像“知道你想要什么”。

它适合记录这些内容：

- 你的 UI 审美
- 你的开发理念
- 你的边界和禁区
- 你的沟通习惯
- 你在 Trellis 里的协作方式

## 它怎么工作

Codex 会优先读取：

1. 你当前这次明确说的话
2. 当前 Trellis 任务
3. 仓库里的 `.trellis/spec`
4. 你的 `profile.local.md`
5. 默认工程判断

它不会把聊天原文当成长期记忆，而是把稳定偏好提炼成短规则，保存在 `profile.local.md` 里。

## 安装

安装到用户目录：

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\install.ps1
```

安装到项目目录：

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\install.ps1 -TargetRoot F:\path\to\project\.agents\skills
```

安装脚本升级已有版本时会保留 `*.local.md`，因此你的 `profile.local.md` 不会被公开模板覆盖。

## 配置你的画像

先复制模板：

```powershell
Copy-Item .\profile.template.md .\profile.local.md
```

然后把你稳定的偏好写进去，比如：

- 喜欢什么样的 UI
- 喜欢什么样的代码风格
- 什么时候必须先问你
- 什么操作不能默认执行

不要把 `profile.local.md` 发到公开仓库。

## 使用方式

你可以直接这样说：

```text
Use $agent-stylebook to follow my development profile.
```

或者自然语言：

- 以后按我的习惯做
- 记住这个偏好
- 按我的 UI 风格来
- 以后代码都遵守我的规则
- profile.local.md 不要提交

## 和 Trellis 的关系

`agent-stylebook` 不是替代 Trellis，而是补充 Trellis：

- `agent-stylebook` 记录你的个人偏好
- `.trellis/spec` 记录这个仓库自己的工程规范
- `.trellis/tasks` 记录当前任务和研究材料

详细说明见 [docs/trellis.md](docs/trellis.md)。

## License

MIT
