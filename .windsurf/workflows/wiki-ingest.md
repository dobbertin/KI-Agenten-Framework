# Wiki Ingest

## Description

Ingest durable knowledge into the canonical Obsidian LLM Wiki.

Invocation:

`/wiki-ingest` 

Canonical Obsidian LLM Wiki:

`D:\Dokumente\Obsidian\KI-Agenten-Framework` 

## When to use

Use this workflow when new information from a chat, decision, source, handoff, review, or agent finding must become durable wiki knowledge.

## Steps

1. Identify the source of the information.
2. Decide whether the information is durable and relevant.
3. Use `agent-system/knowledge-routing.md` to choose the target:
   - `project-wiki` 
   - `domain-wiki` 
   - `agent-knowledge-wiki` 
   - `agent-system` 
4. Confirm that the target is the Obsidian wiki, not an IDE wiki copy.
5. Do not modify any file inside a `raw/` folder.
6. Read the relevant `wiki/index.md`.
7. Read existing affected wiki pages.
8. Update existing pages where possible.
9. Create new pages only when useful.
10. Preserve source references.
11. Mark assumptions and uncertainty clearly.
12. Update `wiki/index.md` if pages were created or significantly changed.
13. Append an entry to `wiki/log.md`.

## Log entry format

Use this format in the relevant `wiki/log.md`:

`## [YYYY-MM-DD] ingest | <title>` 

Include:

- Source:
- Action:
- Affected pages:
- Assumptions:
- Open questions:
- Next step:

## Completion criteria

The workflow is complete when:

- knowledge is stored in the correct Obsidian location
- index/log are updated if required
- assumptions are marked
- sources are preserved
- open questions are documented
- no durable knowledge remains only in chat

## Escalation

Ask the human, Orchestrator, or KI-Governance Agent if:

- routing is unclear
- information contradicts existing wiki knowledge
- source reliability is unclear
- human approval is required
- the update implies a rule/workflow change
