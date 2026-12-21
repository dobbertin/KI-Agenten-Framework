---
description: "Select the correct target agent for a task or handoff."
---

# Agent Select Target

## Description

Select the correct target agent for a task or handoff.

Invocation:

`/agent-select-target`

## When to use

Use when an agent is unsure who should handle a task, review, decision, or follow-up.

## Steps

1. Read `agent-system/agent-registry.md`.
2. Read `agent-system/agent-communication-policy.md`.
3. Identify the task type.
4. Match the task to the correct specialist agent.
5. If no specialist is clear, route to the Orchestrator Agent.
6. If rules conflict, route to the KI-Governance Agent.
7. Create a message using `agent-system/message-template.md`.
8. Place the message in the selected agent inbox.

## Completion Criteria

The workflow is complete when:

- target agent is selected
- reason is documented
- inbox message exists if action is needed
- uncertainty is documented if target was unclear

## Safety

Do not route sensitive security, privacy, or architecture issues to a general agent if a specialist exists.
