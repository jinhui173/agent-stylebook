# Development Rules

Use this reference for implementation, bug fixing, refactoring, code review, and quality verification.

## Default Engineering Preferences

- Read the existing code and project specs before editing.
- Prefer small, scoped changes that preserve existing architecture.
- Reuse local helpers, components, APIs, and conventions before adding new abstractions.
- Avoid unrelated refactors, formatting churn, dependency changes, or broad rewrites.
- Add abstraction only when it removes real duplication or matches an established pattern.
- Verify behavior before reporting completion.
- Run the consistency checker before publishing or after larger profile edits when available.

## What To Capture In The Profile

Record stable preferences such as:

- How much autonomy the user wants during implementation.
- Preferred testing depth and quality bar.
- Refactoring tolerance.
- Error handling and logging expectations.
- Naming, layering, or architecture preferences that apply across projects.
- Review style and final reporting preferences.
- Whether the user wants work, personal, or scoped overlays for different contexts.

## Quality Workflow

For code changes:

1. Identify the relevant package, layer, and existing pattern.
2. Read project specs or equivalent docs.
3. Make the smallest coherent change.
4. Run the most relevant lint, type-check, test, or validation command available.
5. If a rule or lesson should apply in the future, add it as a profile candidate or project spec update.

## Review Workflow

When reviewing code, prioritize:

1. Bugs and behavioral regressions.
2. Data flow or contract mismatches.
3. Missing tests for changed behavior.
4. Maintainability problems that are likely to cause future mistakes.

Keep summaries secondary to findings.
