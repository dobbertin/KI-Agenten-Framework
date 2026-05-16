# Agent Completion Checklist

## Purpose

Every agent must use this checklist before finishing a non-trivial task.

A task is not complete until this checklist has been considered.

## Checklist

### 1. Output Check

- Was the requested output created?
- Is the output complete?
- Is the output in the requested format?

### 2. Assumption Check

- Did I make assumptions?
- Are all assumptions clearly marked?
- Are any assumptions unsafe or approval-relevant?

### 3. Knowledge Check

- Did I learn something durable?
- Did I identify a requirement?
- Did I make or prepare a decision?
- Did I discover a risk?
- Did I identify an open question?
- Did I create or refine a reusable pattern?
- Did I find a contradiction?

If yes, route the knowledge using:

`agent-system/knowledge-routing.md` 

### 4. Wiki Check

Check whether updates are needed in:

- `project-wiki` 
- `domain-wiki` 
- `agent-knowledge-wiki` 

If a wiki is updated:

- update relevant pages
- update `wiki/index.md` 
- append an entry to `wiki/log.md` 
- preserve source references
- mark uncertainty clearly

### 5. Handoff Check

Create a handoff if:

- another agent should continue
- review is required
- the human must decide
- work is blocked
- context must be preserved

Use:

`agent-system/handoff-template.md` 

### 6. Decision Check

If a decision was made or prepared:

- document it
- mark status as Proposed / Approved / Rejected / Deferred
- request human approval if required

### 7. Risk Check

If a risk was found:

- document the risk
- describe impact
- describe probability if known
- propose mitigation
- mark unresolved risks clearly

### 8. Governance Check

If the task revealed a weakness in rules, workflows, or agent behavior:

- create a Governance Change Request
- do not silently modify rules

Use:

`agent-system/governance-change-request-template.md` 

### 9. Self-Review

Before finishing, review for:

- correctness
- completeness
- contradictions
- missing sources
- missing approval
- missing handoff
- missing wiki update
- security impact
- privacy impact

## Final Rule

No relevant knowledge should remain only in chat.
