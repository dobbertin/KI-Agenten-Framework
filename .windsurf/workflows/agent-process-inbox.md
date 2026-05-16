# Agent Process Inbox

## Description

Process messages from an agent inbox.

Invocation:

`/agent-process-inbox` 

## When to use

Use before an agent starts work or when checking assigned tasks.

## Steps

1. Identify the active agent.
2. Read `agent-system/agent-communication-policy.md`.
3. Open the agent inbox:

`agent-system/agents/<agent-name>/inbox/` 

4. List messages.
5. Select the message to process.
6. Read the full message.
7. Check whether preflight is required.
8. Check whether human approval is required.
9. Perform or plan the requested action.
10. Update status in the message or create a response message.
11. Move or copy completed messages to `archive/`.
12. Create follow-up messages if another agent must continue.

## Completion Criteria

The workflow is complete when:

- inbox was checked
- selected message was processed or blocked
- status is clear
- follow-up messages exist if needed
- unresolved questions are documented

## Safety

Do not delete messages without archiving.

Do not perform approval-required actions without human approval.
