# Agent Communication Policy

## Purpose

This policy defines how agents communicate with each other.

Agents must not rely on chat context alone when another agent needs to act.

Agent communication is file-based and traceable.

## Core Rule: Orchestrator-as-Hub

Der Orchestrator ist der **Single Point of Contact** für alle operativen Agenten-Kommunikation. Agenten kommunizieren **nicht direkt untereinander** — mit einer Ausnahme: Governance-Nachrichten (siehe unten).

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

- Direkt Nachrichten in Inbox eines anderen Agenten legen (Ausnahme: Governance Agent)
- Andere Agenten direkt per Handoff-Prompt aktivieren
- Den Orchestrator umgehen (Ausnahme: Governance-Kommunikation, siehe unten)

### Ausnahme: Governance-Kommunikation

Self-Improvement-Vorschläge (GCRs, AgentImprovementRequests, GovernanceReviewRequests) gehen **direkt an die Governance Agent Inbox** — nicht über den Orchestrator. Grund: Self-Improvement ist ein Governance-Prozess, keine operative Aufgabe.

**Aber**: Der Agent sendet eine kurze Notiz an die Orchestrator-Inbox damit der Orchestrator den Menschen informieren kann: "Framework-Verbesserung vorgeschlagen: <titel>. GCR an Governance Agent gesendet." Der Orchestrator routet nicht — er informiert nur den Menschen.

Details: `agent-system/self-improvement-policy.md`.

## Agent Mailboxes

Each agent has:

- `inbox/` für neue, offene, in-bearbeitung befindliche oder blockierte Nachrichten
- `outbox/` für vom Agenten erzeugte ausgehende Nachrichten
- `archive/` für erledigte, abgebrochene, ersetzte oder verarbeitete Nachrichten

Path pattern (relativ zum Projekt-Repository):

`agent-system/agents/<agent-name>/inbox/`

`agent-system/agents/<agent-name>/outbox/`

`agent-system/agents/<agent-name>/archive/`

## Message Types

Use these message types:

- `TaskAssignment` (Auftrag an einen Agenten — kanonisch; `TaskRequest` ist deprecated Alias, nur in historischen Nachrichten/Archiven)
- `TaskResult` (Ergebnis-Meldung eines Agenten)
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
- `Addendum` (Nachtrag/Korrektur zu bestehender Nachricht — trägt Related Message ID)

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

Use this naming pattern (mit Typ-Token, GCR-2026-10-27-008):

`YYYYMMDD-HHMMSS-from-<source-agent>-to-<target-agent>-<msgtype>-<short-topic>.md`

`<msgtype>` ist der Message-Type als lowercase-Token (`taskassignment`, `taskresult`, `reviewrequest`, `addendum`, …) — er macht die Nachrichtenart im Dateinamen selektierbar (u.a. für die `.gitignore`-Negationsmuster der Mailbox-Persistenz). Bestehende Dateien ohne Typ-Token oder in Suffix-Form bleiben gültig (Altbestand, bleibt ignored).

Example:

`20260516-235900-from-github-to-knowledge-taskresult-git-root-learning.md`

## Required Message Content

Every message must include:

- message type
- source agent
- target agent
- created date/time
- **task ID** (vergeben vom Orchestrator bei Handoff, verbindet alle Nachrichten eines Tasks)
- context
- requested action
- expected output
- priority
- related files
- **affected files** (Dateien die der Agent voraussichtlich ändert — für Konfliktprüfung bei parallelen Agenten)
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
- modify an already-delivered message (Edit-Freeze R1 — Korrekturen nur als neue Nachricht mit Related Message ID oder via `superseded`; `.windsurf/skills/agent-message-routing/delivery-model.md` §Durability- und Integritätsregeln)
- delete messages without archiving
- bypass human approval by messaging another agent

## Versionierung von Nachrichten

Die Mailbox-Struktur ist Teil des Frameworks.

Konkrete Nachrichten in `inbox/`, `outbox/` und `archive/` sind Runtime-Zustand.

Im Framework-Produkt werden konkrete Nachrichten nicht committed.

**Amendment (GCR-2026-10-27-008, Mensch-Entscheid OQ-1):** Handlungspflichtige Typen (`taskassignment`, `taskresult`, `reviewrequest`, `addendum`) mit Typ-Token im Dateinamen werden committed (`.gitignore`-Negationsmuster); Info-Notizen bleiben unversioniert.

Versioniert werden nur die `.gitkeep`-Dateien der Mailbox-Ordner.

In echten Projekt-Repositories kann projektspezifisch entschieden werden, ob Nachrichten versioniert werden sollen.

## Task-Lifecycle

Jeder Task durchläuft einen definierten Lifecycle. Der Orchestrator vergibt die Task ID und trackt den Status im `session-status.md`.

| Status | Bedeutung |
|---|---|
| `pending` | Task erkannt, noch nicht zugewiesen |
| `assigned` | Handoff-Prompt generiert, wartet auf Agent-Start |
| `in-progress` | Agent arbeitet am Task |
| `done` | Task abgeschlossen, Akzeptanzkriterien erfüllt |
| `blocked` | Task blockiert — Freigabe, Entscheidung oder Klärung nötig |
| `cancelled` | Task abgebrochen — nicht mehr relevant oder superseded |

Übergänge:

- `pending → assigned`: Orchestrator generiert Handoff-Prompt (Multi-Chat-Fallback) oder — Devin-Default bei Profil-Match — schreibt die Inbox-TaskAssignment und startet den Subagent-Spawn via `run_subagent` (`agent-system/subagent-orchestration-policy.md`)
- `assigned → in-progress`: Agent bestätigt Start (siehe Handoff-Prompt-Template)
- `in-progress → done`: Agent meldet Fertig, Akzeptanzkriterien erfüllt
- `in-progress → blocked`: Agent meldet Blockade
- `any → cancelled`: Orchestrator oder Mensch bricht ab

## Duplikate-Regel

Message IDs sind eindeutig. Wenn dieselbe Message ID zweimal in der Inbox liegt, wird das Duplikat erkannt und direkt nach `archive/` verschoben ohne Verarbeitung.

## Retry- und Recovery-Verfahren

Wenn ein Agent fehlschlägt (falscher Output, Abbruch, Fehler):

- **Versuch 1** = Erstversuch (der ursprüngliche Handoff)
- **Versuch 2 = max. 1 Retry**: Orchestrator generiert neuen Handoff-Prompt mit Hinweis auf den Fehler und ggf. zusätzlichen Kontext
- **Nach 2 Gesamtversuchen**: Mensch informieren — Task als `blocked` markieren

Der Orchestrator dokumentiert jeden Versuch im `session-status.md` mit Fehlerursache, Versuchs-Nummer und Ergebnis.

Ein Retry ist **nicht** zulässig bei:
- fehlender menschlicher Freigabe (→ stattdessen Freigabe einholen)
- grundlegendem Missverständnis der Aufgabe (→ Task `cancelled`, neuen Task erstellen)

## Delivery Model

Alle operativen Nachrichten laufen über den Orchestrator. Governance-Nachrichten dürfen direkt an den Governance Agent gehen (siehe Abschnitt Ausnahme: Governance-Kommunikation). Der Flow für operative Nachrichten ist:

1. **Agent → Orchestrator**: Agent schreibt Nachricht in eigene Outbox + Kopie in Orchestrator-Inbox.
2. **Orchestrator verarbeitet**: liest Inbox, entscheidet über Routing, erstellt Handoff-Prompt für User.
3. **Orchestrator → Ziel-Agent**: Orchestrator schreibt Nachricht in eigene Outbox + Kopie in Ziel-Agent-Inbox.
4. **Ziel-Agent verarbeitet**: liest Inbox, arbeitet, schreibt Ergebnis an Orchestrator-Inbox.
5. **Orchestrator aggregiert**: aktualisiert Session-Status, plant nächste Schritte.

Beide Dateien (Source-Outbox + Target-Inbox) müssen dieselbe Message-ID enthalten.
Verarbeitete Inbox-Nachrichten werden nach `archive/` verschoben.

**Verifikationspflicht (doppelt angelegt):**

1. **Source Agent:** verifiziert per Datei-Listing, dass die eigene Target-Inbox-Zustellkopie physisch existiert — immer bei Nachrichten mit Handlungspflicht, bei Info-Notizen stichprobenartig. Schreib-Erfolg allein gilt nicht als Zustellnachweis.
2. **Orchestrator:** verifiziert zusätzlich vor Aushändigung von Handoff-Prompts alle Zustellkopien des Batchs per Datei-Listing.

**Fehlerfall fehlende Target-Inbox-Kopie:** Arbeiten auf Basis der Source-Outbox-Datei ist erlaubt; die Abweichung muss im TaskResult gemeldet werden. Der Orchestrator stellt die Kopie nach. Details: `.windsurf/skills/agent-message-routing/delivery-model.md`.

**Ziel-Adress-Check + Absenz-Protokoll + Verschiebe-Pflicht (Stale-Original):** Details: `.windsurf/skills/agent-message-routing/delivery-model.md` §Verifikation beim Senden, §Verarbeitung, §Absenz-Protokoll (GCR-2026-10-27-008).

**Subagent-Tasks (Inbox-First):** Der Orchestrator schreibt die TaskAssignment vor dem Spawn in die Ziel-Inbox (Zwei-Kopien, Delivery-Check); der minimale Spawn-Prompt verweist nur darauf. Subagent-TaskResults folgen demselben Zwei-Kopien-Modell (Source-Outbox + Orchestrator-Inbox). Der Subagent archiviert sein verarbeitetes TaskAssignment nach erfolgreichem TaskResult-Versand selbst — nur das eigene Assignment, nie andere Inbox-Nachrichten (Selbst-Archivierung, GCR-2026-10-27-008); der Orchestrator prüft die Archivierung bei TaskResult-Eingang nach und holt sie ggf. nach (Gegenprobe, Spawn-Log-Vermerk „archiviert durch Agent / nachgeholt"). Sonderregeln (Verifikations-Spawns, M-5a-Fallback, QS-Pflicht): `agent-system/subagent-orchestration-policy.md`.

Kein `done/`-Ordner.

## Final Rule

If another agent needs to act, write a message.

Für die operative Umsetzung nutze den Skill `agent-message-routing` über die in der aktiven Plattform unterstützte Aufrufsyntax (Windsurf/Cascade: `@agent-message-routing`, Devin: `/agent-message-routing` oder Skill-Auswahl).

Dieser Skill unterstützt Source-Outbox, Target-Inbox, Message ID, Inbox-Verarbeitung, Archive und Backfill.
