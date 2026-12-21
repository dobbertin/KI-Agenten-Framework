---
description: "Document a decision in the canonical Obsidian LLM Wiki."
---

# Wiki Update From Decision

## Description

Document a decision in the canonical Obsidian LLM Wiki.

Invocation:

`/wiki-update-from-decision`

Canonical Obsidian LLM Wiki:

install-specific — canonical source: `agent-system/runtime-context.md`

## When to use

Use this workflow when a decision has been made, proposed, accepted, rejected, or deferred and must become durable knowledge.

## Steps

1. Identify the decision.
2. Determine decision status:
   - Proposed
   - Accepted
   - Rejected
   - Deferred
   - Needs Clarification
3. Confirm whether human approval exists if required.
4. Use `agent-system/knowledge-routing.md` to determine the target:
   - project decision: `project-wiki/wiki/decisions/`
   - reusable domain decision: `domain-wiki/wiki/`
   - agent/framework method decision: `agent-knowledge-wiki/wiki/`
   - governance proposal: `agent-system/governance-change-requests/`
5. Read the relevant `wiki/index.md`.
6. Create or update the decision page.
7. Include:
   - context
   - decision
   - alternatives
   - consequences
   - assumptions
   - open questions
   - sources/references
8. Update `wiki/index.md`.
9. Append an entry to `wiki/log.md`.
10. Create handoff if another agent must continue.

## Decision page format

Use this structure:

# Decision: <title>

## Status

Proposed / Accepted / Rejected / Deferred / Needs Clarification

## Date

YYYY-MM-DD

## Context

## Decision

## Alternatives considered

## Consequences

## Assumptions

## Open questions

## Related files

## Source / reference

## Completion criteria

The workflow is complete when:

- the decision is documented in the correct location
- decision status is clear
- approval state is reflected
- `wiki/index.md` is updated
- `wiki/log.md` is updated
- open questions are documented
- follow-up handoff exists if needed

## Escalation

Escalate if:

- decision status is unclear
- required human approval is missing
- decision affects security, privacy, architecture, or governance
- decision contradicts existing wiki knowledge
