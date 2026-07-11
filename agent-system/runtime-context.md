# Runtime Context

## Purpose

This file defines the active runtime context for agents.

Agents must read this file before any non-trivial file, Git, GitHub, or Wiki operation.

Agents must not rely on the current terminal working directory.

## Product Repository

Path:

`d:\NextCloud_ITConsulting\Arbeit\IT Consulting Dobbertin\Projekte\KI-Agenten-Framework`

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
- branch: `main` 
- remote: `origin` 
- GitHub URL: `https://github.com/dobbertin/KI-Agenten-Framework` 
- all Git commands must use:

`git -C "d:\NextCloud_ITConsulting\Arbeit\IT Consulting Dobbertin\Projekte\KI-Agenten-Framework" ...`

## Canonical Obsidian LLM Wiki

Path:

`D:\Dokumente\Obsidian\KI-Agenten-Framework` 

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

`d:\NextCloud_ITConsulting\Arbeit\IT Consulting Dobbertin\Projekte`

Agents must not operate on this repository when working on the KI-Agenten-Framework.

## GitHub Repository

Owner:

`dobbertin` 

Repository:

`KI-Agenten-Framework` 

URL:

`https://github.com/dobbertin/KI-Agenten-Framework` 

Visibility:

Private

## Required Preflight

Before state-changing actions, agents must verify:

- product repository path exists
- Git top-level is the product repository
- current branch is expected
- working tree state is understood
- forbidden folders are not active
- Obsidian path exists if wiki work is needed
- no action targets the parent repository
