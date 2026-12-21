---
description: "Resolve uncertainty using the framework research and escalation chain."
---

# Agent Research and Escalation

## Description

Resolve uncertainty using the framework research and escalation chain.

Invocation:

`/agent-research-and-escalation`

## When to use

Use when an agent is uncertain, missing information, facing a decision, or working outside its role.

## Steps

1. Read `agent-system/research-and-escalation-policy.md`.
2. Read `agent-system/runtime-context.md`.
3. Identify the uncertainty.
4. Check relevant local policies and workflows.
5. Check `agent-system/agent-registry.md`.
6. Determine whether a specialist agent should be involved.
7. If durable knowledge is relevant, query the Obsidian LLM Wiki.
8. If external research is required and allowed, research externally and preserve sources.
9. Mark assumptions and uncertainty.
10. Create a message to the correct agent if needed.
11. Ask the human if a decision or approval is required.

## Completion Criteria

The workflow is complete when:

- uncertainty is documented
- local context was checked
- wiki need was considered
- specialist agent need was considered
- external research need was considered
- human decision need is clear

## Safety

Do not invent facts.

Do not make approval-required decisions.
