---
description: "Answer a question using the canonical Obsidian LLM Wiki."
---

# Wiki Query

## Description

Answer a question using the canonical Obsidian LLM Wiki.

Invocation:

`/wiki-query`

Canonical Obsidian LLM Wiki:

install-specific — canonical source: `agent-system/runtime-context.md`

## When to use

Use this workflow when a user or agent asks a question that should be answered from existing wiki knowledge.

## Steps

1. Understand the question.
2. Determine the relevant knowledge area:
   - `project-wiki`
   - `domain-wiki`
   - `agent-knowledge-wiki`
   - `agent-system`
3. Read the relevant `wiki/index.md` first.
4. Identify relevant wiki pages.
5. Read the relevant pages.
6. Answer based on wiki knowledge.
7. Separate:
   - facts
   - assumptions
   - risks
   - recommendations
8. Reference the relevant wiki pages.
9. Mark missing or uncertain information clearly.
10. Decide whether the answer creates durable new synthesis.
11. If yes, propose running `/wiki-ingest`.

## Answer format

Use this structure unless the user requests another format:

## Answer

<answer>

## Based on

- <wiki page or source>

## Assumptions

- <assumption or "None">

## Open questions

- <question or "None">

## Recommended next step

<next step>

## Completion criteria

The workflow is complete when:

- the answer is based on wiki knowledge where possible
- uncertainty is marked
- relevant pages/sources are named
- unsupported claims are not presented as facts
- durable new synthesis is proposed for ingest if needed

## Escalation

Escalate if:

- the wiki is insufficient
- the question requires legal/regulatory interpretation
- the answer creates or changes a project decision
- security, privacy, architecture, or governance is affected
