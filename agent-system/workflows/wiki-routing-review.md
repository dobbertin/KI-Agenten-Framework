# Workflow: Wiki Routing Review

## Purpose

Use this workflow to decide where knowledge belongs or to review whether existing knowledge is stored in the correct location.

Canonical Obsidian LLM Wiki path:

`D:\Dokumente\Obsidian\KI-Agenten-Framework` 

## Inputs

- new knowledge item
- existing wiki page
- handoff
- review finding
- ambiguous information
- suspected misplaced knowledge

## Preconditions

Before routing:

- Read `agent-system/knowledge-routing.md`.
- Do not guess silently.
- Do not move/delete content without approval if impact is unclear.
- Prefer documenting routing uncertainty over making hidden assumptions.

## Routing Rules

### project-wiki

Use for knowledge that applies only to the current project.

Examples:

- project requirements
- project architecture decisions
- project risks
- feature specifications
- concrete data models

### domain-wiki

Use for reusable domain knowledge.

Examples:

- domain terminology
- domain processes
- regulatory background
- typical domain requirements
- reusable domain concepts

### agent-knowledge-wiki

Use for reusable agent, engineering, quality, and method knowledge.

Examples:

- patterns
- checklists
- testing strategies
- security review patterns
- governance learnings

### agent-system

Use for operational coordination.

Examples:

- handoffs
- workflows
- governance change requests
- active task state
- proposed rule changes

## Steps

1. Read the knowledge item or page.
2. Identify whether it is project-specific, domain-specific, agent/method-specific, or operational.
3. Select the likely target area.
4. Check for ambiguity.
5. If unambiguous, document the routing decision.
6. If ambiguous, create a handoff to Orchestrator or KI-Governance Agent.
7. If existing content is misplaced, propose a move.
8. Do not move content without approval if the impact is unclear.
9. If a move is performed, update affected `wiki/index.md` and `wiki/log.md`.

## Routing Decision Format

Use this format when documenting a routing decision:

## Routing Decision: <title>

- Knowledge item:
- Selected destination:
- Reason:
- Alternatives:
- Assumptions:
- Open questions:
- Approval required: Yes / No

## Completion Criteria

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
- Human for unclear or high-impact routing decisions
