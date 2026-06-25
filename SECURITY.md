# Security Policy

## Private Data

Do not publish private profiles.

`profile.local.md` and `*.local.md` are ignored by default. They may contain
personal preferences, workflow details, client context, or other private data.

## Secrets

Never store secrets in this skill:

- API keys
- Access tokens
- Passwords
- Private repository URLs
- Customer data
- Raw chat logs

## Reporting Issues

If you find a privacy or security issue:

1. Remove any exposed private data from your fork or branch.
2. Rotate exposed credentials if needed.
3. Open a private report through the repository owner's preferred channel.

If this repository is hosted publicly without private reporting enabled, open an
issue that describes the class of issue without including sensitive data.
