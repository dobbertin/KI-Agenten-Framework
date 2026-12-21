---
description: "Review whether a task created durable knowledge that must be preserved."
---

# Agent Knowledge Preservation Review

## Description

Review whether a task created durable knowledge that must be preserved.

Invocation:

`/agent-knowledge-preservation-review`

## When to use

Use after non-trivial tasks, decisions, reviews, planning sessions, research, failures, or agent handoffs.

## Steps

1. Read `agent-system/knowledge-preservation-policy.md`.
2. Read `agent-system/knowledge-routing.md`.
3. Identify whether the task produced durable knowledge.
4. Classify the knowledge:
   - project-specific
   - domain-specific
   - agent/method/engineering-specific
   - operational/process-related
5. Decide the target:
   - `project-wiki`
   - `domain-wiki`
   - `agent-knowledge-wiki`
   - `agent-system`
6. If the Knowledge Agent should handle it, create a handoff.
7. If immediate wiki update is appropriate and authorized, recommend `/wiki-ingest`.
8. If uncertainty exists, document the open question.
9. Do not write assumptions as facts.
10. Do not modify `raw/`.

## Completion Criteria

The review is complete when:

- durable knowledge was identified or ruled out
- target location is clear
- handoff exists if needed
- `/wiki-ingest` is recommended if needed
- assumptions and open questions are documented

## Safety

Do not silently update governance rules, workflows, or `AGENTS.md` files.

Do not write to active IDE wiki copies.
