# Agent Communication Policy

## Purpose

This policy defines how agents communicate with each other.

Agents must not rely on chat context alone when another agent needs to act.

Agent communication is file-based and traceable.

## Core Rule

If an agent discovers that another agent must act, review, decide, ingest knowledge, resolve a conflict, or continue work, it must create a structured message for the target agent.

## Agent Mailboxes

Each agent has:

- `inbox/` for incoming tasks or requests
- `outbox/` for outgoing messages created by the agent
- `archive/` for processed messages

Path pattern:

`agent-system/agents/<agent-name>/inbox/` 

`agent-system/agents/<agent-name>/outbox/` 

`agent-system/agents/<agent-name>/archive/` 

## Message Types

Use these message types:

- `TaskRequest` 
- `KnowledgeIngestRequest` 
- `DecisionRequest` 
- `ReviewRequest` 
- `RiskReviewRequest` 
- `SecurityReviewRequest` 
- `DSGVOReviewRequest` 
- `GovernanceReviewRequest` 
- `GitHubActionRequest` 
- `Handoff` 
- `Blocked` 

## Routing Examples

- durable knowledge found -> Knowledge Agent inbox
- rule conflict found -> Governance Agent inbox
- architecture decision needed -> Architect Agent inbox
- plan review needed -> Reviewer Agent inbox
- code review needed -> Code Reviewer Agent inbox
- security issue found -> Security Agent inbox
- privacy issue found -> DSGVO Agent inbox
- Git/GitHub task found -> GitHub Agent inbox
- deployment/task automation issue -> DevOps Agent inbox
- documentation update needed -> Documentation Agent inbox

Use `agent-system/agent-registry.md` to select the correct target agent.

## Message File Naming

Use this naming pattern:

`YYYYMMDD-HHMMSS-from-<source-agent>-to-<target-agent>-<short-topic>.md` 

Example:

`20260516-235900-from-github-to-knowledge-git-root-learning.md` 

## Required Message Content

Every message must include:

- message type
- source agent
- target agent
- created date/time
- context
- requested action
- expected output
- priority
- related files
- knowledge routing target if applicable
- approval requirement
- open questions
- next step

Use:

`agent-system/message-template.md` 

## Knowledge Handoff Rule

If durable knowledge was discovered, the source agent must either:

1. create a `KnowledgeIngestRequest` for the Knowledge Agent, or
2. explicitly recommend `/wiki-ingest`, or
3. perform wiki update only if the task authorized it.

## Processing Rule

Before starting work, an agent should check its inbox.

After processing a message:

- update the message status
- move or copy it to `archive/` 
- create follow-up messages if needed
- do not silently drop unresolved items

## Forbidden Behavior

Agents must not:

- leave required follow-up only in chat
- send vague messages without requested action
- create messages to the wrong agent without noting uncertainty
- modify another agent's inbox messages destructively
- delete messages without archiving
- bypass human approval by messaging another agent

## Final Rule

If another agent needs to act, write a message.
