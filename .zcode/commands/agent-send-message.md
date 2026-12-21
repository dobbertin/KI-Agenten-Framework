---
description: "Create a structured message for another agent using the `agent-message-routing` skill (Aufruf je nach Plattform: `@agent-message-routing` oder `/agent-message-routing`)."
---

# Agent Send Message

## Description

Create a structured message for another agent using the `agent-message-routing` skill (Aufruf je nach Plattform: `@agent-message-routing` oder `/agent-message-routing`).

Invocation:

`/agent-send-message`

## When to use

Use when another agent must act, review, decide, ingest knowledge, resolve a conflict, or continue work.

Use the `agent-message-routing` skill (Aufruf je nach Plattform) to ensure correct delivery model and Message ID handling.

## Steps

1. Read `agent-system/agent-communication-policy.md`.
2. Identify the source agent.
3. Identify the target agent.
4. Choose message type.
5. Use `agent-system/message-template.md`.
6. Generate a Message ID using the timestamp pattern.
7. Write the message first into the source agent outbox:

`agent-system/agents/<source-agent>/outbox/`

8. Write a delivery copy into the target agent inbox:

`agent-system/agents/<target-agent>/inbox/`

9. Both files must contain the same Message ID.
10. Use the required file naming pattern.
11. Set the target inbox message status to `new`.
12. Include context, requested action, expected output, priority, related files, approval requirement, assumptions, and open questions.
13. If durable knowledge is involved, include the recommended knowledge routing target.
14. Report both created message paths (source outbox and target inbox).

## Completion Criteria

The workflow is complete when:

- target agent is clear
- message file exists in the target inbox
- requested action is explicit
- related context is preserved
- open questions are documented

## Safety

Do not delete or modify existing inbox messages unless explicitly requested.
