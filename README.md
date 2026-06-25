# agent-stylebook

`agent-stylebook` 是一个给 Codex 用的“开发画像 Skill”。
它的目标不是保存聊天原文，而是把你反复出现的开发偏好整理成一份结构化规则，让 Codex 以后更像“知道你想要什么”。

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

## 文件结构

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

## 安装

### 安装到用户目录

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\install.ps1
```

默认会装到：

```text
$HOME\.codex\skills\agent-stylebook
```

如果你设置了 `CODEX_HOME`，则会装到：

```text
$CODEX_HOME\skills\agent-stylebook
```

### 安装到项目目录

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\install.ps1 -TargetRoot F:\path\to\project\.agents\skills
```

更多说明见 [docs/installation.md](docs/installation.md)。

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

## 使用示例

这些句子都可以触发这个 skill：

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

## 开源发布

这个仓库可以开源，但要注意：

- `profile.local.md` 不要提交
- `profile.template.md` 保留
- `LICENSE` 用 MIT
- 发布前建议使用 `scripts/build-release.ps1`

详细清单见 [docs/publishing.md](docs/publishing.md)。

## English summary

`agent-stylebook` is a Codex skill for reusable development profiles, UI preferences, and Trellis-aware workflows. It keeps private preferences separate from public skill instructions.

## License

MIT
