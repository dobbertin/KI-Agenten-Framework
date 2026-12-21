---
description: "Process messages from an agent inbox using the `agent-message-routing` skill (Aufruf je nach Plattform: `@agent-message-routing` oder `/agent-message-routing`)."
---

# Agent Process Inbox

## Description

Process messages from an agent inbox using the `agent-message-routing` skill (Aufruf je nach Plattform: `@agent-message-routing` oder `/agent-message-routing`).

Invocation:

`/agent-process-inbox`

## When to use

Use before an agent starts work or when checking assigned tasks.

Use the `agent-message-routing` skill (Aufruf je nach Plattform) to ensure correct delivery model and Message ID handling.

If a historical message lacks a Source-Outbox entry, use `backfill-outbox-procedure.md` from the `agent-message-routing` skill.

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
10. Update status in the message:
    - `done` if fully processed
    - `blocked` if human approval or clarification is needed
    - `cancelled` if aborted
    - `superseded` if replaced by a newer message
11. Move messages with status `done`, `cancelled`, or `superseded` to `archive/`.
12. Keep messages with status `blocked` in `inbox/` with clear blocker documentation.
13. Create follow-up messages if another agent must continue.
    - New messages always get status `new`.
    - Target is always the target agent's `inbox/`.

## Sonderfall: KnowledgeIngestRequest

Wenn die Nachricht den Typ `KnowledgeIngestRequest` hat:

Nur wenn aktiver Agent knowledge ist, darf dieser Workflow Obsidian schreiben.
Wenn ein Nicht-Knowledge-Agent eine KnowledgeIngestRequest verarbeitet oder erzeugt, darf er Obsidian nicht schreiben.
Er muss die Nachricht an den Knowledge Agent senden.

1. Aktiver Agent muss der Knowledge Agent sein oder an den Knowledge Agent übergeben werden.
2. Nutze den Skill `wiki-maintenance` (Aufruf je nach Plattform: `@wiki-maintenance` oder `/wiki-maintenance`).
3. Führe `.zcode/skills/wiki-maintenance/ingest-procedure.md` aus.
4. Erstelle eine unveränderte Quellkopie im passenden Obsidian `raw/sources/agent-messages/` (für verarbeitete Agenten-Nachrichten) oder `raw/inbox/` (für neue Quellen).
5. Aktualisiere die passende Wiki-Seite unter `wiki/`.
6. Aktualisiere bei Bedarf `wiki/index.md`.
7. Aktualisiere `wiki/log.md`.
8. Setze den Nachrichtenstatus auf `done`.
9. Verschiebe die verarbeitete Nachricht nach `archive/`.
10. Verarbeitete KnowledgeIngestRequests dürfen nicht in `inbox/` bleiben.
11. Die Source-Outbox-Datei bleibt als Sendenachweis erhalten.
12. Bei einer Antwort erstelle eine neue Nachricht mit neuer Message ID an die Source-Agent-Inbox.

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
