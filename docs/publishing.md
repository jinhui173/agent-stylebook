# Publishing

This guide prepares `agent-stylebook` for open-source publishing.

## Safe-To-Publish Files

These files are intended to be public:

- `SKILL.md`
- `agents/openai.yaml`
- `references/**`
- `scripts/install.ps1`
- `profile.template.md`
- `README.md`
- `docs/**`
- `CONTRIBUTING.md`
- `SECURITY.md`
- `LICENSE`

## Private Files

Do not publish:

- `profile.local.md`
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
- Confirm `SKILL.md` frontmatter contains `name` and `description`.
- Confirm `agents/openai.yaml` mentions `$agent-stylebook` in `default_prompt`.
- Confirm `README.md` explains privacy and install steps.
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

## Plugin Packaging

For broader Codex distribution, package the skill as a Codex plugin later.
The skill itself should remain focused; plugin metadata can live in a separate plugin wrapper.
