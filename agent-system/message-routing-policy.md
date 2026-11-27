# Message Routing Policy

## Zweck

Diese Policy enthält die Prozedur-Details des Mailbox-Betriebs: Mailbox-Lifecycle, Processing Rule, Versionierung von Nachrichten, Duplikate-Regel und Retry-/Recovery-Verfahren. Die Was-gilt-Kernregeln stehen in `agent-system/agent-communication-policy.md` (je Sektion 1-Zeilen-Kernregel + `Details:`-Pointer hierher); die Katalog-Inhalte in `agent-system/message-catalog.md`. Ausgelagert per GCR-2026-11-23-056 (B2, OQ-1 = Option b) — Sektions-Anker-Namen stabil gehalten.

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

## Versionierung von Nachrichten

Die Mailbox-Struktur ist Teil des Frameworks.

Konkrete Nachrichten in `inbox/`, `outbox/` und `archive/` sind Runtime-Zustand.

Im Framework-Produkt werden konkrete Nachrichten nicht committed.

Versioniert werden nur die `.gitkeep`-Dateien der Mailbox-Ordner.

In echten Projekt-Repositories kann projektspezifisch entschieden werden, ob Nachrichten versioniert werden sollen.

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
