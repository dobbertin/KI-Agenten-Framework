---
description: "Prepare release notes and release readiness checks."
---

# GitHub Release Prep

## Description

Prepare release notes and release readiness checks.

Invocation:

`/github-release-prep`

## When to use

Use before tagging or releasing a framework version.

## Steps

1. Determine intended version.
2. Review changed files since previous version if available.
3. Summarize new features.
4. Summarize fixes.
5. Summarize documentation changes.
6. Summarize known risks.
7. Verify no forbidden files are included.
8. Draft release notes.
9. Ask for human approval before creating a tag or release.

## Release notes format

# Release <version>

## Highlights

## Added

## Changed

## Fixed

## Documentation

## Known risks

## Upgrade notes

## Completion criteria

The workflow is complete when:

- release notes are drafted
- risks are documented
- forbidden files are checked
- human approval is requested before release action

## Safety

Do not create tags or releases without explicit human approval.
