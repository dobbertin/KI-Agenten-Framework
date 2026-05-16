# Workflow: Wiki Query

## Purpose

Use this workflow when answering a question from the canonical Obsidian LLM Wiki.

Canonical Obsidian LLM Wiki path:

`D:\Dokumente\Obsidian\KI-Agenten-Framework` 

## Inputs

- user question
- agent question
- review question
- architecture question
- domain question
- process question

## Preconditions

Before answering:

- Determine which wiki is relevant.
- Prefer wiki knowledge over assumptions.
- Do not invent missing facts.
- Mark uncertainty clearly.

## Target Areas

Use this routing:

- `project-wiki` for project-specific questions
- `domain-wiki` for domain questions
- `agent-knowledge-wiki` for agent, engineering, quality, and method questions
- `agent-system` for workflow, handoff, governance, or process questions

## Steps

1. Understand the question.
2. Determine the relevant target area.
3. Read the relevant `wiki/index.md` first.
4. Identify relevant pages.
5. Read the relevant pages.
6. Answer based on wiki knowledge.
7. Separate facts, assumptions, risks, and recommendations.
8. Reference relevant wiki pages.
9. Mark missing or uncertain information.
10. Determine whether the answer creates durable new synthesis.
11. If durable synthesis was created, propose a Wiki Ingest.

## Answer Format

Use this structure unless another format is requested:

## Answer

<answer>

## Based On

- <wiki page or source>

## Assumptions

- <assumption or "None">

## Open Questions

- <question or "None">

## Recommended Next Step

<next step>

## Completion Criteria

The workflow is complete when:

- the answer is based on wiki knowledge where possible
- uncertainty is marked
- sources/pages are referenced
- durable new synthesis is proposed for ingest if needed
- no unsupported claim is presented as fact

## Escalation

Escalate if:

- the wiki is insufficient
- the question requires legal/regulatory interpretation
- the answer would create a project decision
- the answer affects security, privacy, architecture, or governance
