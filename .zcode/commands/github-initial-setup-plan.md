---
description: "Prepare a safe plan for initializing and publishing this framework repository to GitHub."
---

# GitHub Initial Setup Plan

## Description

Prepare a safe plan for initializing and publishing this framework repository to GitHub.

Invocation:

`/github-initial-setup-plan`

## When to use

Use when the user wants to set up GitHub for the framework repository.

## Steps

1. Run or request `/github-repo-audit`.
2. Determine whether local Git is initialized.
3. Determine whether a remote GitHub repository already exists.
4. If GitHub MCP is available, use it only for read-only inspection unless the user approves write actions.
5. Recommend repository settings:
   - private repository by default
   - default branch `main`
   - no wiki copies
   - no `_archive/`
   - no secrets
6. Propose a repository name.
7. Propose an initial commit message.
8. Propose whether to create issues for next framework tasks.
9. Explain all Git commands before execution.
10. Ask for explicit human approval before any write action.

## Recommended initial commit message

`chore: initialize ai agent framework baseline`

## Completion criteria

The setup plan is complete when:

- repository state is known
- risks are listed
- proposed GitHub setup is documented
- user approval points are clear
- no write action was performed without approval

## Safety

Do not create GitHub repository, commit, push, create branch, or create issue without explicit human approval.
