---
description: "Audit the local repository before any GitHub or Git action."
---

# GitHub Repo Audit

## Description

Audit the local repository before any GitHub or Git action.

Invocation:

`/github-repo-audit`

## When to use

Use before:

- initial commit
- push
- pull request
- release
- GitHub setup
- repository cleanup

## Steps

1. Inspect the IDE workspace root:
   `D:\Arbeit\KI-Agenten-Framework`
2. Check whether this is a Git repository.
3. Run or request `git status`.
4. Check `.gitignore`.
5. Verify that these folders are not active in the IDE root:
   - `project-wiki`
   - `domain-wiki`
   - `agent-knowledge-wiki`
6. Check that `_archive/` is ignored.
7. Check for suspicious files:
   - `.env`
   - `.env.*`
   - private keys
   - tokens
   - credentials
   - large unexpected files
8. Check whether `README.md` exists.
9. Check whether `AGENTS.md` exists.
10. Check whether `.windsurf/workflows/` exists.
11. Summarize risks.
12. Recommend next action.

## Completion criteria

The audit is complete when:

- Git status is known
- unsafe files are identified
- ignored folders are verified
- risks are listed
- recommended next step is clear

## Safety

Do not commit, push, delete, or modify files during this workflow unless explicitly instructed.
