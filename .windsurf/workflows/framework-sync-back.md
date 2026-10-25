---
description: Sync framework improvements from a project back to the source framework
---

# Framework Sync Back

## Description

Check a project's `99_FrameworkVerbesserungen/` folder for framework improvements and process them in the source framework.

Invocation:

`/framework-sync-back`

## When to use

Use when:

- a project has accumulated improvements in `99_FrameworkVerbesserungen/`
- the human asks to sync project insights back
- the Orchestrator routes a sync request

## Steps

### 1. Preflight

Read `agent-system/runtime-context.md` and `agent-system/preflight-checklist.md`.

### 2. Identify project

Ask the human:

- which project to sync from
- project path

### 3. Read sync folder

Check the project's `99_FrameworkVerbesserungen/`:

- `framework-observations/` — documented framework improvements
- `sync-log.md` — sync history

### 4. Triage

For each framework observation:

- read the content
- evaluate: is it valid?
- evaluate: is it root-relevant?
- evaluate: which agents/policies/workflows are affected?
- evaluate: does it need human approval?

Route to Governance Agent if rule/workflow/AGENTS.md change is proposed:

`agent-system/agents/governance/inbox/`

Route to Knowledge Agent if durable learning is identified:

`agent-system/agents/knowledge/inbox/`

### 5. Apply changes (after human approval)

For approved changes:

- update the source framework only
- commit with message referencing the project and sync
- update `sync-log.md` in the source framework

### 6. Notify project

Prepare a proposed sync-log entry and notification message for the project:

- what was applied
- what was rejected
- what needs further discussion

**Do not modify the project directly.** The notification is prepared for the human to transfer manually.

### 7. Update sync logs

Update `sync-log.md` in the source framework.

For the project: prepare a proposed entry only — do not modify the project's `sync-log.md` directly.

## Completion criteria

Sync-back is complete when:

- all GCRs/insights triaged
- applicable changes applied to the source framework after human approval
- project notification prepared (not applied)
- sync-log updated in the source framework
- proposed sync-log entry for the project documented

## Safety

- never apply framework changes without human approval
- never auto-merge project-specific rules into the source framework
- never modify the project during sync-back — only the source framework is edited
- for the project: only prepare proposed notifications and sync-log entries
- always preserve project-specific adaptations
