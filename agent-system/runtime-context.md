# Runtime Context

## Purpose

This file defines the active runtime context for agents.

Agents must read this file before any non-trivial file, Git, GitHub, or Wiki operation.

Agents must not rely on the current terminal working directory.

## Product Repository

Path:

`D:\Arbeit\KI-Agenten-Framework`

Purpose:

- product repository
- reusable AI agent framework
- Windsurf/Cascade configuration
- agent definitions
- workflows
- templates
- documentation

Git rules:

- this is the standalone Git repository
- default branch: `main` — Merge-Ziel; **Arbeits-Branch je TaskAssignment** (`feat/T-NNN-<short-topic>` etc., wie im Assignment angegeben), kein paralleler Agenten-Arbeit auf `main` (GCR-2026-12-21-010, adaptiert aus OWS GCR-2026-12-21-097c)
- remote: `origin`
- GitHub URL: `https://github.com/dobbertin/KI-Agenten-Framework`
- all Git commands must use:

`git -C "D:\Arbeit\KI-Agenten-Framework" ...`

## Canonical Obsidian LLM Wiki

Path:

`D:\Dokumente\Obsidian\KI-Agenten-Framework`

Note: This is the source-framework default path on the maintainer's machine.
`install-framework.ps1` substitutes it with the machine-specific wiki path
during installation (question "Obsidian-Wiki-Pfad"; `keins` = no wiki).
Other files reference this section instead of repeating the literal path.

Purpose:

- canonical LLM Wiki
- durable knowledge
- decisions
- context
- domain knowledge
- agent knowledge

Wiki rules:

- durable knowledge belongs in Obsidian
- raw sources must not be modified
- product repository must not contain active wiki copies

## Forbidden Active Folders in Product Repository Root

These folders must not exist as active folders in the product repository root:

- `project-wiki`
- `domain-wiki`
- `agent-knowledge-wiki`

They may exist only inside `_archive/`.

## Parent Repository Warning

The following path is a parent repository and must not be used as the working root for this framework:

`D:\Arbeit`

Agents must not operate on this repository when working on the KI-Agenten-Framework.

## GitHub Repository

Owner:

`dobbertin`

Repository:

`KI-Agenten-Framework`

URL:

`https://github.com/dobbertin/KI-Agenten-Framework`

Visibility:

Public

## Required Preflight

Before state-changing actions, agents must verify:

- product repository path exists
- Git top-level is the product repository
- current branch is expected
- working tree state is understood
- forbidden folders are not active
- Obsidian path exists if wiki work is needed
- no action targets the parent repository

Orchestrator-Turnus: `agent-system/improvement-backlog.md` reviewen — bei jedem Meilenstein-Gate und bei Session-Start, sobald der älteste Eintrag ≥5 Sessions ohne Review ist (Regel: `agent-system/self-improvement-policy.md`)
