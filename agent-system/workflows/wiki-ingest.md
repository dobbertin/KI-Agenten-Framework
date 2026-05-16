# Workflow: Wiki Ingest

## Purpose

Use this workflow when new information must become durable knowledge in the canonical Obsidian LLM Wiki.

Canonical Obsidian LLM Wiki path:

`D:\Dokumente\Obsidian\KI-Agenten-Framework` 

## Inputs

- source material
- chat summary
- decision
- agent finding
- review finding
- external research result
- handoff from another agent

## Preconditions

Before starting:

- Confirm that the information is durable and relevant.
- Confirm that the target is the Obsidian LLM Wiki, not an IDE wiki copy.
- Do not modify any file inside `raw/`.
- Use `agent-system/knowledge-routing.md` to determine the target area.

## Target Areas

Use this routing:

- `project-wiki` for project-specific knowledge
- `domain-wiki` for reusable domain knowledge
- `agent-knowledge-wiki` for reusable agent, engineering, quality, and method knowledge
- `agent-system` for operational coordination, handoffs, workflows, or governance change requests

## Steps

1. Identify the source.
2. Classify the knowledge using `agent-system/knowledge-routing.md`.
3. Select the target wiki.
4. Read the target wiki `wiki/index.md`.
5. Identify existing pages that should be updated.
6. Read affected existing pages.
7. Update existing pages where possible.
8. Create new pages only if useful.
9. Preserve source references.
10. Mark assumptions and uncertainty clearly.
11. Update `wiki/index.md`.
12. Append an entry to `wiki/log.md`.
13. Report changed files and open questions.

## Required Log Entry Format

Append to the relevant `wiki/log.md`:

## [YYYY-MM-DD] ingest | <title>

- Source:
- Action:
- Affected pages:
- Assumptions:
- Open questions:
- Next step:

## Completion Criteria

The workflow is complete when:

- knowledge is stored in the correct location
- `wiki/index.md` is updated if needed
- `wiki/log.md` is updated
- assumptions are marked
- sources are preserved
- open questions are documented
- no durable knowledge remains only in chat

## Escalation

Escalate to the Orchestrator or KI-Governance Agent if:

- the target wiki is unclear
- information contradicts existing wiki content
- the source is unreliable
- the update implies a rule or workflow change
- human approval is required
