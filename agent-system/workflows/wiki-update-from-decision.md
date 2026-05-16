# Workflow: Wiki Update from Decision

## Purpose

Use this workflow when a decision has been made or prepared and must be documented in the canonical Obsidian LLM Wiki.

Canonical Obsidian LLM Wiki path:

`D:\Dokumente\Obsidian\KI-Agenten-Framework` 

## Inputs

- human decision
- architecture decision
- governance decision
- project decision
- agent improvement decision
- accepted recommendation

## Preconditions

Before documenting:

- Confirm whether the decision is proposed or accepted.
- Confirm whether human approval exists if required.
- Do not mark a decision as accepted without approval.
- Determine the correct wiki using `knowledge-routing.md`.

## Decision Routing

Use this routing:

- project-specific decision → `project-wiki/wiki/decisions/` 
- domain-level reusable decision or interpretation → `domain-wiki/wiki/` 
- agent/framework method decision → `agent-knowledge-wiki/wiki/` 
- governance/rule change proposal → `agent-system/governance-change-requests/` 

## Steps

1. Identify the decision.
2. Determine decision status:
   - Proposed
   - Accepted
   - Rejected
   - Deferred
   - Needs Clarification
3. Determine correct target area.
4. Read relevant `wiki/index.md`.
5. Create or update decision page.
6. Include context, decision, alternatives, consequences, assumptions, and open questions.
7. Preserve sources or references.
8. Update `wiki/index.md`.
9. Append entry to `wiki/log.md`.
10. Create handoff if another agent must continue.

## Recommended Decision Page Format

# Decision: <title>

## Status

Proposed / Accepted / Rejected / Deferred / Needs Clarification

## Date

YYYY-MM-DD

## Context

## Decision

## Alternatives Considered

## Consequences

## Assumptions

## Open Questions

## Related Files

## Source / Reference

## Completion Criteria

The workflow is complete when:

- the decision is documented in the correct place
- status is clear
- human approval is reflected if required
- `wiki/index.md` is updated
- `wiki/log.md` is updated
- open questions are documented
- follow-up handoff exists if needed

## Escalation

Escalate if:

- decision status is unclear
- human approval is required but missing
- decision affects security, privacy, architecture, or governance
- decision contradicts existing wiki knowledge
