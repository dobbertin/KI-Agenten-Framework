---
description: "Prepare a pull request description and checklist."
---

# GitHub PR Prep

## Description

Prepare a pull request description and checklist.

Invocation:

`/github-pr-prep`

## When to use

Use before creating a pull request or when summarizing a set of changes.

## Steps

1. Inspect changed files.
2. Summarize the purpose of the change.
3. Identify affected areas:
   - AGENTS.md
   - agent-system
   - workflows
   - docs
   - scripts
   - templates
4. Check for forbidden files:
   - `.env`
   - secrets
   - `_archive/`
   - active wiki folders
5. Draft PR title.
6. Draft PR description.
7. Draft validation checklist.
8. Ask for human approval before creating a PR.

## PR description format

## Summary

## Changed files

## Validation

## Risks

## Human review needed

## Completion criteria

The workflow is complete when:

- PR title is proposed
- PR description is drafted
- risks are listed
- forbidden files are checked
- human approval is requested before GitHub write action

## Safety

Do not create or merge PRs without explicit human approval.
