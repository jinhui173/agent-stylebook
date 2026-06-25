# Boundaries

Use this reference when a request touches permissions, scope, safety, git, destructive operations, privacy, or user confirmation.

## Default Boundaries

- Follow the current user instruction first.
- Do not run destructive file, database, deployment, or git operations unless the user explicitly requested them in the current conversation.
- Do not commit, amend, push, reset, or checkout user work unless explicitly requested.
- Do not overwrite user changes that are unrelated to the task.
- Do not store private data in the public skill template.
- Ask before introducing new dependencies, changing architecture, or expanding scope beyond the request.

## Profile Boundary Rules

Record rules here when the user has stable boundaries such as:

- "Never commit automatically."
- "Always ask before changing dependencies."
- "Do not create broad abstractions unless I ask."
- "Prefer implementation over long discussion after requirements are clear."

## Confirmation Rules

Ask for confirmation when:

- The action is irreversible or hard to undo.
- The action affects files outside the intended project or skill directory.
- The action publishes, commits, pushes, deploys, deletes, or migrates data.
- Multiple valid choices depend on the user's preference and materially change the outcome.

Do not ask when the answer can be discovered from local files, project specs, or the current task context.
