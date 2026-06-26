# Installation

This guide explains how to install `agent-stylebook` for local use.
It is Codex-native, but the same profile content can be adapted to other tools
that support local memory, prompts, or plugin-style instructions.

## User-Level Install

Use this when you want the skill available across projects.

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\install.ps1
```

The default target is:

```text
$HOME\.codex\skills\agent-stylebook
```

If `CODEX_HOME` is set, the script installs to:

```text
$CODEX_HOME\skills\agent-stylebook
```

## Project-Level Install

Use this when you want the skill available only inside a repository.

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\install.ps1 -TargetRoot F:\path\to\project\.agents\skills
```

The installed skill path will be:

```text
F:\path\to\project\.agents\skills\agent-stylebook
```

## Upgrade Behavior

The install script replaces the public skill files in the target directory.
Before replacement, it backs up and restores existing `*.local.md` files, including
`profile.local.md`, `profile.work.md`, `profile.personal.md`, and any scoped
`profile.<scope>.local.md` overlay, so private profiles survive upgrades.

The installer also skips repository-only files such as `.git`, `.idea`, `dist`, and
any local profile file so public installs stay clean.

## Profile Layers

Use the base profile plus overlays when you need separate contexts:

- `profile.local.md` for the shared base profile.
- `profile.work.md` for work-wide preferences.
- `profile.personal.md` for personal-only preferences.
- `profile.<scope>.local.md` for a specific company, client, team, or project group.

The installer preserves these private files when they already exist in the target.

## Manual Install

Copy the folder to a Codex skill location:

```text
.agents\skills\agent-stylebook
```

or:

```text
$HOME\.codex\skills\agent-stylebook
```

Restart Codex if the skill does not appear immediately.

## Check Consistency

Run the consistency checker after larger profile edits:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\check-consistency.ps1
```

## Verify

Ask Codex:

```text
Use $agent-stylebook to explain what profile sections you would read for UI work.
```

Expected behavior:

- Codex should identify `references/profile-schema.md`.
- Codex should read `profile.local.md` if present.
- Codex should load `references/ui-style.md` for UI work.

## Install As A Plugin

If you want other users to install `agent-stylebook` from the Codex plugin browser, publish the
repo with the marketplace bundle under `.agents/plugins/` and ask them to add it as a marketplace:

```powershell
codex plugin marketplace add https://github.com/jinhui173/agent-stylebook.git --sparse .agents/plugins
```

Then open Codex and install `agent-stylebook` from `/plugins`.

That flow matches how other marketplace-backed plugins are distributed: GitHub repo, marketplace
index, plugin manifest, then install from the browser.

If the local Codex build does not support `codex plugin marketplace add`, update Codex to a build
that includes plugin support first.

## Troubleshooting

If PowerShell blocks script execution, use:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\install.ps1
```

If the skill does not appear:

- Confirm the folder contains `SKILL.md`.
- Confirm the folder name is `agent-stylebook`.
- Restart Codex.
- Check whether another installed skill has the same `name`.
