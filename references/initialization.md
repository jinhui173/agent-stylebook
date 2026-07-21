# Initialization Workflow

Use this reference when the user asks to initialize project guidance, generate project documentation, establish frontend tokens or UI conventions, or scaffold a new Codex skill.

## Project Mode

1. Inspect the target root before writing: manifests, package roots, documentation, design-token sources, UI dependencies, and available commands.
2. Run `scripts/initialize.ps1 -Mode Project -TargetRoot <path>` without `-Apply` first and report the preview when the user needs to review the target.
3. Use `-Apply` only after the target and generated artifacts are in scope.
4. Preserve existing `AGENTS.md`; use `-UpdateAgents` only when the user explicitly wants a managed Agent Stylebook block.
5. Treat generated facts as a starting point. Keep unknown information marked for confirmation instead of inventing architecture, commands, branding, or product rules.

## Skill Mode

1. Require a lowercase hyphenated skill name and a trigger-oriented skill description.
2. Run `scripts/initialize.ps1 -Mode Skill -TargetRoot <parent> -SkillName <name> -SkillDescription <description>` without `-Apply` first when the target may already contain work.
3. Use the generated `SKILL.md`, `agents/openai.yaml`, references, and frontend token asset as a compact starting point; remove resources that do not support the skill's real workflow.

## Safety

- Preview is the default. `-Apply` creates missing files only.
- `-Force` is required to replace generated artifacts.
- Never write private profiles, credentials, or raw conversation content.
- Existing design systems take precedence; the fallback token file is generated only when no token source is detected.
