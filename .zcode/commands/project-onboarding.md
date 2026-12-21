---
description: "Set up the KI-Agenten-Framework in a new or existing project."
---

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

Ask the human and confirm all of the following before proceeding. Do not guess any paths. Ask one question at a time — no long lists at once. Provide a short summary after each answer so the human can decide.

1. Project name
2. Project path
3. Source framework path
4. Onboarding type (greenfield or brownfield)
5. Git repository and remote
6. Active platform: Windsurf/Cascade | Devin Desktop | Devin CLI | other/unknown
7. Desired workspace
8. Existing root AGENTS.md
9. Existing subfolder AGENTS.md files
10. Desired agents and responsibility folders
11. Build command
12. Test command
13. Lint command
14. Wiki path (if knowledge preservation is needed)
15. Whether to use `.windsurf/`, `.devin/`, or both directories
16. Subagent mode (Devin Custom Subagents): enable or document opt-out? (see `agent-system/subagent-orchestration-policy.md` — new onboardings: opt-out documentable; Multi-Chat remains fallback)

Only after the human confirms all points may onboarding proceed.

### 4. Execute onboarding

Follow the appropriate guide:

- Greenfield: `docs/onboarding-greenfield.md`
- Brownfield: `docs/onboarding-brownfield.md`

### 5. Copy framework files

The human copies the approved framework files via copy-and-paste into the target project. The onboarding agent prepares the file list and verifies the target structure. The agent must not modify the target project without a confirmed target path.

Copy from source framework:

- `agent-system/` (complete)
- `.windsurf/` (complete)
- `AGENTS.md` (template)
- `docs/platform-compatibility.md` (referenced by Root AGENTS.md and skill-policy.md)
- `.agents/agents/` + `.devin/agents/` (subagent profiles — only if subagent mode is active, see question 16; on opt-out, omit and document the opt-out in the Root AGENTS.md)

### 6. Adapt project-specific paths

Update in all copied files:

- project path in `runtime-context.md`
- `git -C` commands in all `AGENTS.md` files
- `preflight-checklist.md`
- GitHub URL

### 7. Create project map and commands

- Create `docs/project-map.md` with ASCII tree of project structure
- Ask human for build, test, and lint commands
- Enter commands as copy-pasteable code blocks in Root `AGENTS.md`
- Add reference to `docs/project-map.md` in Root `AGENTS.md`

### 8. Pfad-Substitutions-Register + Verifizierungs-Grep

Create a binding substitution register before adapting copied files — the list of all strings to replace:

- source repo path → project path
- source wiki path → project wiki path
- identity line `…des KI-Agenten-Frameworks` (agent AGENTS.md pattern „Du bist der X Agent des …") → project name
- source GitHub URL → project remote
- platform directory (`.windsurf/` ↔ `.devin/` per target platform)

Whitelist categories (may keep source references): onboarding files, documentary/historical references (`session-status.md`, `99_FrameworkVerbesserungen/**`, `governance-change-requests/*.md`), framework name references, `.framework-source.md`.

Then run the verification grep over all copied files — no source framework paths outside the whitelist. No blind global-replace; read each file in full when substituting.

### 9. Create marker file

Create `.framework-source.md` with:

- source framework path
- onboarding date
- framework version (git commit hash)

### 10. Create sync folder

Create `99_FrameworkVerbesserungen/` with:

- `framework-observations/.gitkeep`
- `sync-log.md` with first entry

### 11. Update .gitignore

Add framework entries to project `.gitignore`.

### 12. Verify

Check:

- all paths updated
- no source framework paths remaining (except `.framework-source.md`)
- `docs/project-map.md` exists
- build/test/lint commands in Root `AGENTS.md`
- `.framework-source.md` exists
- `99_FrameworkVerbesserungen/` exists
- `.gitignore` has framework entries

### 13. Prepare commit

Run `git status`, verify no secrets, ask human for commit approval.

### 14. Notify source framework

Prepare a notification message for the Orchestrator Agent in the source framework. Do not modify the source framework directly — prepare the message for manual transfer.

`agent-system/agents/orchestrator/inbox/`

Include: project name, path, onboarding date, framework version.
Document delivery confirmation as an open task.

## Completion criteria

Onboarding is complete when:

- framework files copied and adapted
- `docs/project-map.md` created
- build/test/lint commands in Root `AGENTS.md`
- no source framework paths remaining (except `.framework-source.md`)
- `.framework-source.md` created
- `99_FrameworkVerbesserungen/` created
- `.gitignore` updated
- commit prepared and human-approved
- source framework notification prepared (not applied)

## Safety

- never overwrite existing project files in brownfield without explicit approval
- never push without human approval
- never modify the source framework during onboarding
