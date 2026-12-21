# Agent Communication Policy

## Purpose

This policy defines how agents communicate with each other.

Agents must not rely on chat context alone when another agent needs to act.

Agent communication is file-based and traceable.

Katalog-Inhalte (Message-Types-Details, Routing-Beispiele, Task-Lifecycle, Mailbox-Pfad-Muster): `agent-system/message-catalog.md`. Prozedur-Details (Mailbox-Lifecycle, Processing Rule, Duplikate, Versionierung, Retry): `agent-system/message-routing-policy.md`. (Auslagerung per GCR-2026-11-23-056.)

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

Each agent has `inbox/`, `outbox/` und `archive/` unter `agent-system/agents/<agent-name>/`.

Details: `agent-system/message-catalog.md` §Agent Mailboxes; Status-Inventar je Ordner `agent-system/message-routing-policy.md` §Mailbox-Lifecycle.

## Message Types

Verbindliche Typ-Namen (Kurz-Liste — Routing-Entscheidungsgrundlage):

`TaskAssignment`, `DelegationAssignment`, `DelegationRequest`, `DelegationResponse`, `TaskResult`, `KnowledgeIngestRequest`, `DecisionRequest`, `ReviewRequest`, `RiskReviewRequest`, `SecurityReviewRequest`, `DSGVOReviewRequest`, `GovernanceReviewRequest`, `InsightReviewRequest`, `AgentImprovementRequest`, `GitHubActionRequest`, `Handoff`, `Blocked`.

Details/Erläuterungen: `agent-system/message-catalog.md` §Message Types.

## Routing Examples

Agenten legen Empfehlungen in die **Orchestrator-Inbox**; der Orchestrator routet an den Ziel-Agenten (Auswahl via `agent-system/agent-registry.md`).

Details/Beispiele: `agent-system/message-catalog.md` §Routing Examples.

## Message File Naming

Use this naming pattern (mit Typ-Token, GCR-2026-10-25-017):

`YYYYMMDD-HHMMSS-from-<source-agent>-to-<target-agent>-<msgtype>-<short-topic>.md`

`<msgtype>` ist der Message-Type als lowercase-Token (`taskassignment`, `taskresult`, `reviewrequest`, `addendum`, …) — er macht die Nachrichtenart im Dateinamen selektierbar. Bestehende Dateien ohne Typ-Token bleiben gültig (Altbestand).

**Message-ID-Erzeugung nur über Skript:** Die Timestamp-Komponente der Message ID wird mit `scripts/agent-system/new-message-id.sh <typ-token> <source> <target> <topic>` aus der echten Systemzeit erzeugt — erfundene IDs (menschlich geratene Timestamps) sind ein Qualitätsdefekt (Kollisionen, Sortier-Bruch). Das Skript validiert den Typ-Token gegen die obenstehende Typenliste.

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

## Entscheidungs-Klassifizierung (D-Tag)

Regime und Klassen-Definitionen: `agent-system/decision-classification-policy.md` (GCR-2026-10-28-035). Verbindliche Format-Pflichten:

1. **D-Tag je Entscheidung**: jede Entscheidungs-Anforderung an den Menschen (OQ, Entscheidungs-Briefing, Freigabe) trägt `D-Klasse: LOW|MED|HIGH` + 1-Zeilen-Begründung — je Entscheidung, nicht je Nachricht. Format-Feld im `message-template.md`.
2. **TaskResult-Pflicht-Sektion**: jedes TaskResult enthält die Sektion „Autonome Entscheidungen (D-LOW)" — **immer vorhanden**, Inhalt `keine` erlaubt. Je Eintrag: was + 1-Zeilen-Begründung (bei konventionsgebundenen Namen: Konventionsquelle zitieren). LOW-Log-Vehikel des Orchestrators (kein TaskResult): `agent-system/agents/orchestrator/session-status.md`.
3. **QS-Melde-Pflicht**: QS-Agenten melden aufgefallene Fehlklassifizierung als Finding — „Zweifel → melden"; das Verschweigen eines potenziellen Befundes ist nie D-LOW.
4. **Orchestrator-Verifikation**: LOW-Log-Sichtung bei jedem TaskResult-Eingang + Übertrag autonomer Entscheide in die aktive Monatsdatei des append-only Kontroll-Logs `agent-system/decision-log/<YYYY-MM>.md` — Schreibweg `scripts/agent-system/append-decision.sh`, Konvention: `agent-system/decision-log.md` (Pflichten 5+7 der Policy; Durchsetzung in `agents/orchestrator/AGENTS.md` §TaskResult-Verifikation).

## Frontier-Tiefenprüfung per Mensch-Relay (GCR-2026-12-21-010, adaptiert aus OWS GCR-2026-12-21-097f)

Fachlich kritische Tiefenprüfungsaufgaben (Security-Fix-Design, Root-Cause-Analysen, gravierende Design-Reviews, kritische QS-Befunde mit hohem Schadenspotenzial) können über den **Mensch-Relay-Mechanismus** an ein Frontier-Modell außerhalb der Framework-Plattform (z. B. GPT/Opus-Web) extern verifiziert werden:

- **Trigger:** fachlich kritische Tiefenprüfung — keine mechanischen Prüfungen (Lint, Validator, Drift-Check sind kein Trigger), keine Routine-Tasks.
- **Ablauf:** Der Orchestrator benachrichtigt den Menschen mit einem **vollständigen Relay-Prompt**: Kontext inline (kompletter Sachverhalt + relevante Dateiauszüge), keine Datei-Verweise als Stellvertreter (das Frontier-Modell hat keinen Repo-Zugriff), explizite Aufgabe + erwartete Antwortstruktur. Der Mensch kopiert den Prompt in das Frontier-Tool und relaiert das Ergebnis zurück.
- **Status des Ergebnisses:** externe fachliche Referenz **ohne Autoritäts-Charakter** — Gegenprobe im Framework (Orchestrator oder QS-Agent) bleibt Pflicht; keine Regel- oder Entscheidungs-Delegation ans Frontier-Modell; Skepsis-Disziplin gilt unverändert.
- **Kein Agent/Profil/Spawn:** Frontier-Tiefenprüfung ist kein Subagent-Task — es gibt kein Profil und keinen Spawn; die Umsetzung läuft ausschließlich über den Menschen als Relay.

## Knowledge Handoff Rule

If durable knowledge was discovered, the source agent must either:

1. create a `KnowledgeIngestRequest` for the Knowledge Agent, or
2. explicitly recommend `/wiki-ingest`, or
3. perform wiki update only if the task authorized it.

KnowledgeIngestRequests an den Knowledge Agent sind der Standardweg für Wiki-Änderungen.

Nur der Knowledge Agent darf Obsidian direkt ändern.

## Mailbox-Lifecycle

Verarbeitete Nachrichten verbleiben nicht in `inbox/`: Status `done`/`cancelled`/`superseded` → `archive/`; `blocked` bleibt mit dokumentiertem Blocker in `inbox/`. Kein `done/`-Ordner.

Details: `agent-system/message-routing-policy.md` §Mailbox-Lifecycle.

## Processing Rule

Vor Arbeitsbeginn prüft ein Agent seine Inbox; nach Verarbeitung aktualisiert er den Status, archiviert erledigte/ersetzte Nachrichten bzw. dokumentiert Blocker, erstellt nötige Follow-ups und lässt nichts stillschweigend fallen.

Details: `agent-system/message-routing-policy.md` §Processing Rule.

## Forbidden Behavior

Agents must not:

- leave required follow-up only in chat
- send vague messages without requested action
- create messages to the wrong agent without noting uncertainty
- modify another agent's inbox messages destructively
- modify an already-delivered message (Edit-Freeze R1 — Korrekturen nur als neue Nachricht mit Related Message ID oder via `superseded`; `delivery-model.md` §Durability- und Integritätsregeln)
- delete messages without archiving
- bypass human approval by messaging another agent

## Versionierung von Nachrichten

Konkrete Nachrichten in `inbox/`, `outbox/` und `archive/` werden **vollständig versioniert** (Audit-Persistenz, GCR-2026-12-21-010, adaptiert aus OWS GCR-2026-12-21-097d): alle Mailbox-Nachrichten sind getrackt — eine Typ-Token-Positivliste existiert nicht mehr. Kompensationspflicht: **Secret-Scan vor jedem Commit** (auch delegiertem) — `agent-system/preflight-checklist.md` + `agent-system/git-delegation-policy.md`.

Details: `agent-system/message-routing-policy.md` §Versionierung von Nachrichten.

## Task-Lifecycle

Jeder Task durchläuft einen definierten Lifecycle; der Orchestrator vergibt die Task ID und trackt den Status im `session-status.md`.

Details: `agent-system/message-catalog.md` §Task-Lifecycle.

## Duplikate-Regel

Message IDs sind eindeutig; ein Duplikat in der Inbox wird erkannt und ohne Verarbeitung nach `archive/` verschoben.

Details: `agent-system/message-routing-policy.md` §Duplikate-Regel.

## Retry- und Recovery-Verfahren

Bei Agent-Fehlschlag: max. 1 Retry mit Fehlerhinweis und Zusatzkontext; danach Task `blocked` + Mensch informieren.

Details: `agent-system/message-routing-policy.md` §Retry- und Recovery-Verfahren.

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

**Ziel-Adress-Check + Absenz-Protokoll + Verschiebe-Pflicht (Stale-Original):** Details: `.windsurf/skills/agent-message-routing/delivery-model.md` §Verifikation beim Senden, §Verarbeitung, §Absenz-Protokoll (GCR-2026-10-27-026).

<!-- Hinweis/Vermerk (K5, GCR-2026-11-23-051): Diese Policy referenziert die Skill-Ressource `.windsurf/skills/agent-message-routing/delivery-model.md` als Regel-SSOT an drei Stellen (Edit-Freeze R1, Fehlerfall fehlende Target-Inbox-Kopie, Ziel-Adress-Check). Bei künftigem Skill-Umbau/-Entfernen von `agent-message-routing` sind diese Referenzen mitzupflegen — Pflicht-Check eingehender Referenzen: `agent-system/skill-policy.md` §Skill-Bau-Regeln. -->

**Subagent-Tasks (Inbox-First):** Der Orchestrator schreibt die TaskAssignment vor dem Spawn in die Ziel-Inbox (Zwei-Kopien, Delivery-Check); der minimale Spawn-Prompt verweist nur darauf. Subagent-TaskResults folgen demselben Zwei-Kopien-Modell (Source-Outbox + Orchestrator-Inbox). Der Subagent archiviert sein verarbeitetes TaskAssignment nach erfolgreichem TaskResult-Versand selbst — nur das eigene Assignment, nie andere Inbox-Nachrichten (Selbst-Archivierung, GCR-2026-10-25-017); der Orchestrator prüft die Archivierung bei TaskResult-Eingang nach und holt sie ggf. nach (Gegenprobe, Spawn-Log-Vermerk „archiviert durch Agent / nachgeholt"). Sonderregeln (Verifikations-Spawns, M-5a-Fallback, QS-Pflicht): `agent-system/subagent-orchestration-policy.md`.

Kein `done/`-Ordner.

## Final Rule

If another agent needs to act, write a message.

Für die operative Umsetzung nutze den Skill `agent-message-routing` über die in der aktiven Plattform unterstützte Aufrufsyntax (Windsurf/Cascade: `@agent-message-routing`, Devin: `/agent-message-routing` oder Skill-Auswahl).

Dieser Skill unterstützt Source-Outbox, Target-Inbox, Message ID, Inbox-Verarbeitung, Archive und Backfill.
