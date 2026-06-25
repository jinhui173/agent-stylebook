# Contributing

Thanks for improving `agent-stylebook`.

## Principles

- Keep `SKILL.md` concise.
- Put detailed guidance in `references/` or `docs/`.
- Do not add private profile data to the public repository.
- Prefer actionable rules over broad personality descriptions.
- Preserve progressive disclosure: load only what a task needs.

## Development Checklist

Before opening a pull request:

- Confirm `profile.local.md` is not included.
- Confirm `SKILL.md` has valid frontmatter.
- Confirm `agents/openai.yaml` still matches the skill.
- Confirm docs explain any new behavior.
- Search for TODOs, secrets, private names, and raw chat logs.

## Good Contributions

- Better profile examples.
- Clearer learning-policy rules.
- Improved Trellis integration guidance.
- More precise boundary rules.
- Cross-platform installation notes.

## Avoid

- Large generic agent advice that does not change behavior.
- Raw chat excerpts.
- Project-specific rules that belong in a user's private profile or `.trellis/spec`.
- Extra scripts unless they make a repeated operation safer.
