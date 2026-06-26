# Learning Policy

Use this reference when updating or proposing updates to the user's profile.

## Goal

Convert repeated or explicitly confirmed preferences into compact, actionable rules. Do not preserve raw conversation history.

## Classification

- `Stable rule`: confirmed long-term preference that should guide future work.
- `Candidate rule`: plausible preference that needs confirmation or repeated evidence.
- `Session note`: useful only for the current task or conversation.
- `Project rule`: belongs in `.trellis/spec/` or repository docs, not the personal profile.

## Update Rules

Add a candidate when:

- The user explicitly asks the agent to remember a preference.
- The same preference appears repeatedly.
- The user corrects an agent behavior and the correction is reusable.
- A task reveals a stable preference that belongs in the active profile stack.

Promote to stable when:

- The user confirms the rule.
- The rule has repeated evidence and does not conflict with higher-priority instructions.
- The rule is clearly reusable and scoped to the right profile layer.

Do not promote when:

- The preference was task-specific.
- The preference conflicts with project specs and the user has not explicitly overridden them.
- The rule is vague, private, or not actionable.

## Conflict Handling

When a new instruction conflicts with a profile rule:

1. Follow the latest explicit instruction for the current task.
2. Add a conflict note with the old rule, new instruction, and temporary resolution.
3. Ask for confirmation only if the conflict affects future work.

## Self-Refinement

After completing a task, check whether the session revealed a reusable preference.
If so, propose a candidate update for the narrowest matching profile layer instead
of silently rewriting memory.

## Output Template

Use this compact shape when proposing a candidate:

```md
Profile update candidate:
- Scope: base | work | personal | <scope>
- Section: Stable Rules | UI Style | Development Rules | Workflow Preferences | Boundaries | Business Context Maps
- Candidate: <short actionable rule>
- Evidence: <brief reason, no raw chat log>
- Needs confirmation: yes/no
```

## Writing Style

Rules should be short and imperative:

- "Prefer feature-complete controls over decorative placeholders."
- "Search for existing helpers before creating a new utility."
- "Ask before changing dependencies."

Avoid broad personality summaries unless they create actionable behavior.
