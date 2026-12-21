---
description: "Decide where knowledge belongs or review whether existing knowledge is stored in the correct location."
---

# Wiki Routing Review

## Description

Decide where knowledge belongs or review whether existing knowledge is stored in the correct location.

Invocation:

`/wiki-routing-review`

Canonical Obsidian LLM Wiki:

install-specific — canonical source: `agent-system/runtime-context.md`

## When to use

Use this workflow when knowledge placement is unclear or existing content may be stored in the wrong location.

## Steps

1. Read the knowledge item or page.
2. Read `agent-system/knowledge-routing.md`.
3. Determine whether the content is:
   - project-specific
   - domain-specific
   - agent/method/engineering-specific
   - operational/process-related
4. Select the likely target:
   - `project-wiki`
   - `domain-wiki`
   - `agent-knowledge-wiki`
   - `agent-system`
5. Check for ambiguity.
6. If unambiguous, document the routing decision.
7. If ambiguous, create a handoff to Orchestrator or KI-Governance Agent.
8. If existing content is misplaced, propose a move.
9. Do not move content without approval if impact is unclear.
10. If a move is performed, update affected `wiki/index.md` and `wiki/log.md`.

## Routing decision format

Use this structure:

## Routing Decision: <title>

- Knowledge item:
- Selected destination:
- Reason:
- Alternatives:
- Assumptions:
- Open questions:
- Approval required: Yes / No

## Completion criteria

The workflow is complete when:

- target location is clear
- uncertainty is documented
- handoff exists if needed
- no unsupported move was performed
- index/log updates are planned or completed if content moved

## Escalation

Escalate to:

- Orchestrator Agent for project coordination
- KI-Governance Agent for rule conflicts
- human for unclear or high-impact routing decisions
