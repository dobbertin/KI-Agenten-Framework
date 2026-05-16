# Agent Send Message

## Description

Create a structured message for another agent.

Invocation:

`/agent-send-message` 

## When to use

Use when another agent must act, review, decide, ingest knowledge, resolve a conflict, or continue work.

## Steps

1. Read `agent-system/agent-communication-policy.md`.
2. Identify the source agent.
3. Identify the target agent.
4. Choose message type.
5. Use `agent-system/message-template.md`.
6. Create the message in the target agent inbox:

`agent-system/agents/<target-agent>/inbox/` 

7. Use the required file naming pattern.
8. Include context, requested action, expected output, priority, related files, approval requirement, assumptions, and open questions.
9. If durable knowledge is involved, include the recommended knowledge routing target.
10. Report the created message path.

## Completion Criteria

The workflow is complete when:

- target agent is clear
- message file exists in the target inbox
- requested action is explicit
- related context is preserved
- open questions are documented

## Safety

Do not delete or modify existing inbox messages unless explicitly requested.
