# Agent Communication Policy

## Purpose

This policy defines how agents communicate with each other.

Agents must not rely on chat context alone when another agent needs to act.

Agent communication is file-based and traceable.

## Core Rule: Orchestrator-as-Hub

Der Orchestrator ist der **Single Point of Contact** für alle Agenten. Agenten kommunizieren **nicht direkt untereinander**.

Wenn ein Agent erkennt dass ein anderer Agent handeln muss (Review, Knowledge Ingest, Security-Prüfung, etc.), legt er eine Nachricht in der **Orchestrator-Inbox** mit einer Empfehlung. Der Orchestrator entscheidet ob und wann der Ziel-Agent aktiviert wird.

### Warum Orchestrator-as-Hub

- Der Orchestrator hat den vollen Überblick über Task-Queue, aktive Agenten und Abhängigkeiten
- Vermeidet versteckte Abhängigkeiten — alle QS-Trigger laufen über eine zentrale Stelle
- Ermöglicht Workflow-Chains (Implement → Review → Test → Dokumentieren)
- Session-Status bleibt konsistent — nur der Orchestrator aktualisiert ihn

### Was Agenten dürfen

- Dem Orchestrator **empfehlen**: "das braucht ein Review", "das muss ins Wiki", "Security-Prüfung nötig"
- In der Nachricht an den Orchestrator: Message-Type, Empfehlung, Begründung, Priority
- Der Orchestrator entscheidet: sofort aktivieren, in Queue aufnehmen, oder ablehnen

### Was Agenten nicht dürfen

- Direkt Nachrichten in Inbox eines anderen Agenten legen
- Andere Agenten direkt per Handoff-Prompt aktivieren
- Den Orchestrator umgehen

### Ausnahme: Governance-Kommunikation

Self-Improvement-Vorschläge (GCRs, AgentImprovementRequests, GovernanceReviewRequests) gehen **direkt an die Governance Agent Inbox** — nicht über den Orchestrator. Grund: Self-Improvement ist ein Governance-Prozess, keine operative Aufgabe.

**Aber**: Der Agent sendet eine kurze Notiz an die Orchestrator-Inbox damit der Orchestrator den Menschen informieren kann: "Framework-Verbesserung vorgeschlagen: <titel>. GCR an Governance Agent gesendet." Der Orchestrator routet nicht — er informiert nur den Menschen.

Details: `agent-system/self-improvement-policy.md`.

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

Agenten legen Empfehlungen in die **Orchestrator-Inbox**. Der Orchestrator routet an den Ziel-Agenten.

- durable knowledge found -> Orchestrator empfiehlt Knowledge Agent
- rule conflict found -> Orchestrator empfiehlt Governance Agent
- architecture decision needed -> Orchestrator empfiehlt Architect Agent
- plan review needed -> Orchestrator empfiehlt Reviewer Agent
- code review needed -> Orchestrator empfiehlt Code Reviewer Agent
- security issue found -> Orchestrator empfiehlt Security Agent
- privacy issue found -> Orchestrator empfiehlt DSGVO Agent
- Git/GitHub task found -> Orchestrator empfiehlt GitHub Agent
- deployment/task automation issue -> Orchestrator empfiehlt DevOps Agent
- documentation update needed -> Orchestrator empfiehlt Documentation Agent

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

Alle Nachrichten laufen über den Orchestrator. Der Flow ist:

1. **Agent → Orchestrator**: Agent schreibt Nachricht in eigene Outbox + Kopie in Orchestrator-Inbox.
2. **Orchestrator verarbeitet**: liest Inbox, entscheidet über Routing, erstellt Handoff-Prompt für User.
3. **Orchestrator → Ziel-Agent**: Orchestrator schreibt Nachricht in eigene Outbox + Kopie in Ziel-Agent-Inbox.
4. **Ziel-Agent verarbeitet**: liest Inbox, arbeitet, schreibt Ergebnis an Orchestrator-Inbox.
5. **Orchestrator aggregiert**: aktualisiert Session-Status, plant nächste Schritte.

Beide Dateien (Source-Outbox + Target-Inbox) müssen dieselbe Message-ID enthalten.
Verarbeitete Inbox-Nachrichten werden nach `archive/` verschoben.

Kein `done/`-Ordner.

## Final Rule

If another agent needs to act, write a message.

Für die operative Umsetzung nutze den Skill `@agent-message-routing`.

Dieser Skill unterstützt Source-Outbox, Target-Inbox, Message ID, Inbox-Verarbeitung, Archive und Backfill.
