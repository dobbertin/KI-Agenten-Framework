# Agent Communication Policy

## Purpose

This policy defines how agents communicate with each other.

Agents must not rely on chat context alone when another agent needs to act.

Agent communication is file-based and traceable.

## Core Rule

If an agent discovers that another agent must act, review, decide, ingest knowledge, resolve a conflict, or continue work, it must create a structured message for the target agent.

## Agent Mailboxes

Each agent has:

- `inbox/` für neue, offene, in-bearbeitung befindliche oder blockierte Nachrichten
- `outbox/` für vom Agenten erzeugte ausgehende Nachrichten
- `archive/` für erledigte, abgebrochene, ersetzte oder verarbeitete Nachrichten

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
- `InsightReviewRequest`
- `AgentImprovementRequest`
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

KnowledgeIngestRequests an den Knowledge Agent sind der Standardweg für Wiki-Änderungen.

Nur der Knowledge Agent darf Obsidian direkt ändern.

## Mailbox-Lifecycle

### inbox/

Enthält:

- `new` – neue, noch nicht gelesene Nachrichten
- `in-progress` – Nachrichten, die gerade bearbeitet werden
- `blocked` – Nachrichten, die auf Freigabe, Entscheidung oder Klärung warten

Verarbeitete Nachrichten dürfen nicht in `inbox/` verbleiben.

### outbox/

Enthält vom Agenten erzeugte ausgehende Nachrichten.

### archive/

Enthält:

- `done` – vollständig verarbeitete Nachrichten
- `archived` – archivierte Nachrichten
- `cancelled` – abgebrochene Nachrichten
- `superseded` – durch neuere Nachrichten ersetzte Nachrichten

Kein zusätzlicher `done/`-Ordner.

## Processing Rule

Before starting work, an agent should check its inbox.

After processing a message:

- update the message status
- if status is `done`, `cancelled`, or `superseded`, move the message to `archive/`
- if status is `blocked`, keep the message in `inbox/` with clear blocker documentation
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

## Versionierung von Nachrichten

Die Mailbox-Struktur ist Teil des Frameworks.

Konkrete Nachrichten in `inbox/`, `outbox/` und `archive/` sind Runtime-Zustand.

Im Framework-Produkt werden konkrete Nachrichten nicht committed.

Versioniert werden nur die `.gitkeep`-Dateien der Mailbox-Ordner.

In echten Projekt-Repositories kann projektspezifisch entschieden werden, ob Nachrichten versioniert werden sollen.

## Delivery Model

Jede Agent-zu-Agent-Nachricht muss nachvollziehbar auf Sender- und Empfängerseite existieren.

Beim Senden einer Nachricht gilt:

1. Schreibe eine Nachricht in die Outbox des Source Agents.
2. Stelle eine Kopie oder Zustellversion in die Inbox des Target Agents.
3. Beide Dateien müssen dieselbe Message-ID enthalten.
4. Die Target-Inbox-Nachricht wird nach Verarbeitung nach `target/archive/` verschoben.
5. Die Source-Outbox-Nachricht bleibt als Sendenachweis bestehen.
6. Wenn eine Antwort nötig ist, erstellt der Target Agent eine neue Nachricht an die Source-Agent-Inbox.

Kein `done/`-Ordner.

## Final Rule

If another agent needs to act, write a message.

Für die operative Umsetzung nutze den Skill `@agent-message-routing`.

Dieser Skill unterstützt Source-Outbox, Target-Inbox, Message ID, Inbox-Verarbeitung, Archive und Backfill.
