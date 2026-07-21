# Publishing

This guide prepares `agent-stylebook` for open-source publishing.

## Safe-To-Publish Files

These files are intended to be public:

- `SKILL.md`
- `agents/openai.yaml`
- `references/**`
- `assets/initialization/**`
- `scripts/install.ps1`
- `scripts/check-consistency.ps1`
- `scripts/initialize.ps1`
- `scripts/test-initialize.ps1`
- `profile.template.md`
- `README.md`
- `docs/**`
- `CONTRIBUTING.md`
- `SECURITY.md`
- `LICENSE`

## Private Files

Do not publish:

- `profile.local.md`
- `profile.work.md`
- `profile.personal.md`
- `*.local.md`
- Any file containing private user preferences, client details, credentials, or raw conversations.

The repository `.gitignore` excludes:

```text
profile.local.md
*.local.md
```

## Release Checklist

Before pushing to a public repository:

- Confirm `profile.local.md` is not staged.
- Confirm `profile.work.md` and `profile.personal.md` are not staged.
- Confirm `SKILL.md` frontmatter contains `name` and `description`.
- Confirm `agents/openai.yaml` mentions `$agent-stylebook` in `default_prompt`.
- Confirm `README.md` explains privacy and install steps.
- Confirm `scripts/check-consistency.ps1` passes cleanly.
- Confirm `LICENSE` exists.
- Search for secrets and private names.

PowerShell check:

```powershell
Get-ChildItem -Recurse -File | Select-String -Pattern "TODO","SECRET","TOKEN","PASSWORD","profile.local"
```

If `profile.local.md` appears only in `.gitignore`, README, or docs, that is expected.

## Build A Clean Public Copy

To avoid accidentally publishing private local files, build a clean release copy:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\build-release.ps1
```

The output directory is:

```text
dist\agent-stylebook
```

Publish `dist\agent-stylebook` if you are creating a zip archive or copying files manually.

## Suggested Repository Settings

- Repository name: `agent-stylebook`
- Description: `A Codex skill for reusable development profiles, UI preferences, and Trellis-aware workflows.`
- License: MIT
- Topics: `codex`, `skills`, `ai-agent`, `developer-tools`, `trellis`

## Promotion Pack

Use these channels when you want other people to discover the skill:

- Codex Plugin Directory: package the workflow as a plugin when you want installable distribution. Skills stay the authoring format; plugins are the installable distribution unit.
- OpenAI Community forum: post a short launch note in the Codex or plugins area and link the repo.
- GitHub Releases and README: keep the repo public, add a concise top-level pitch, and pin the install steps.

## Online Install Flow

To make the repo installable like other marketplace-backed plugins:

1. Keep the plugin bundle under `.agents/plugins/` and the plugin source under `plugins/`.
2. Push the repo to GitHub.
3. Add the marketplace in Codex with:

```powershell
codex plugin marketplace add https://github.com/jinhui173/agent-stylebook.git --sparse .agents/plugins
```

4. Open Codex, run `/plugins`, and install `agent-stylebook`.
5. Start a new thread after install so Codex picks up the plugin cleanly.

If the installed Codex build does not expose `plugin` commands yet, update to a
plugin-enabled build before trying the flow above.

### Copy-Ready Blurb

`agent-stylebook` is a reusable Codex skill for development profiles, UI preferences, engineering rules, business-context maps, and Trellis-aware workflows. It helps Codex follow stable personal rules without raw chat logs, and it works for frontend-only, backend-only, and full-stack users.

### Copy-Ready Forum Post

> I published `agent-stylebook`, a reusable Codex skill for development profiles, UI preferences, engineering rules, business-context maps, and Trellis-aware workflows.
>
> It helps Codex follow stable personal rules without raw chat logs, and it works for frontend-only, backend-only, and full-stack users.
>
> Repo: <your GitHub URL>
>
> I’d love feedback on the profile structure, the business-context maps, and any extra examples that would make it more useful for other teams.

## Plugin Packaging

For broader Codex distribution, package the skill as a Codex plugin later.
The skill itself should remain focused; plugin metadata can live in a separate plugin wrapper.
