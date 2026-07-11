---
description: Onboard a new or existing project with the KI-Agenten-Framework
---

# Project Onboarding

## Description

Set up the KI-Agenten-Framework in a new or existing project.

Invocation:

`/project-onboarding`

## When to use

Use when:

- a new project should use the framework
- an existing project should be integrated with the framework

## Steps

### 1. Preflight

Read `agent-system/runtime-context.md` and `agent-system/preflight-checklist.md`.

### 2. Determine onboarding type

- Greenfield: new project, no existing structure
- Brownfield: existing project with own structure

### 3. Identify project

Ask the human:

- project name
- project path
- GitHub remote (if any)
- onboarding type (greenfield or brownfield)

### 4. Execute onboarding

Follow the appropriate guide:

- Greenfield: `docs/onboarding-greenfield.md`
- Brownfield: `docs/onboarding-brownfield.md`

### 5. Copy framework files

Copy from source framework:

- `agent-system/` (complete)
- `.windsurf/` (complete)
- `AGENTS.md` (template)

### 6. Adapt project-specific paths

Update in all copied files:

- project path in `runtime-context.md`
- `git -C` commands in all `AGENTS.md` files
- `preflight-checklist.md`
- GitHub URL

### 7. Create marker file

Create `.framework-source.md` with:

- source framework path
- onboarding date
- framework version (git commit hash)

### 8. Create sync folder

Create `99_FrameworkVerbesserungen/` with:

- `governance-change-requests/.gitkeep`
- `insights/.gitkeep`
- `sync-log.md` with first entry

### 9. Update .gitignore

Add framework entries to project `.gitignore`.

### 10. Verify

Check:

- all paths updated
- no source framework paths remaining
- `.framework-source.md` exists
- `99_FrameworkVerbesserungen/` exists
- `.gitignore` has framework entries

### 11. Prepare commit

Run `git status`, verify no secrets, ask human for commit approval.

### 12. Notify source framework

Create a message for the Orchestrator Agent in the source framework:

`agent-system/agents/orchestrator/inbox/`

Include: project name, path, onboarding date, framework version.

## Completion criteria

Onboarding is complete when:

- framework files copied and adapted
- `.framework-source.md` created
- `99_FrameworkVerbesserungen/` created
- `.gitignore` updated
- commit prepared and human-approved
- source framework notified

## Safety

- never overwrite existing project files in brownfield without explicit approval
- never push without human approval
- never modify the source framework during onboarding
