---
description: "Review whether a task revealed improvements for the agent framework."
---

# Agent Self-Improvement Review

## Description

Review whether a task revealed improvements for the agent framework.

Invocation:

`/agent-self-improvement-review`

## When to use

Use after non-trivial tasks, failures, repeated issues, unclear instructions, workflow friction, or agent mistakes.

## Steps

1. Read `agent-system/self-improvement-policy.md`.
2. Read `agent-system/runtime-context.md`.
3. Identify what happened.
4. Check whether the task revealed:
   - unclear rule
   - missing workflow
   - repeated mistake
   - missing preflight check
   - missing documentation
   - unclear knowledge routing
   - rule conflict
   - agent guidance gap
   - reusable learning
5. Decide whether the finding is:
   - no action needed
   - documentation update
   - workflow improvement
   - agent-specific rule proposal
   - global rule proposal
   - governance issue
6. If a rule/workflow/AGENTS.md change is needed, create a Governance Change Request.
7. If a reusable learning was discovered, propose routing it to the Obsidian `agent-knowledge-wiki`.
8. Do not silently modify governance rules.
9. Ask the human for approval if required.

## Completion criteria

The review is complete when:

- improvement need is assessed
- no-action result is documented if applicable
- Governance Change Request is created if needed
- reusable learning is routed or proposed
- human approval requirement is clear

## Safety

Do not modify rules, workflows, or `AGENTS.md` files inside this workflow unless the user explicitly requested implementation and approval exists.
