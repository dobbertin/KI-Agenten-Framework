# Obsidian Write Policy

## Zweck

Diese Policy definiert, welcher Agent das kanonische Obsidian LLM-Wiki direkt ändern darf.

## Grundregel

Nur der Knowledge Agent darf Obsidian direkt ändern.

Das gilt für:

- `raw/`
- `wiki/`
- `wiki/index.md`
- `wiki/log.md`
- Wiki-Seiten
- Raw-Source-Snapshots

## Kanonisches Obsidian LLM-Wiki

Pfad:

install-spezifisch — kanonische Quelle: `agent-system/runtime-context.md`

## Was andere Agenten dürfen

Andere Agenten dürfen:

- dauerhaft relevantes Wissen erkennen
- Quellen benennen
- Annahmen markieren
- Ziel-Wiki vorschlagen
- KnowledgeIngestRequest erstellen
- KnowledgeIngestRequest als Empfehlung an die Orchestrator-Inbox richten (Hub-Modell, `agent-communication-policy.md`)

Ziel:

`agent-system/agents/orchestrator/inbox/`

Der Orchestrator stellt die KnowledgeIngestRequest dem Knowledge Agent zu; Direkt-Zustellung an `agent-system/agents/knowledge/inbox/` ist nicht der kanonische Weg (GCR-2026-11-26-062).

## Was andere Agenten nicht dürfen

Andere Agenten dürfen nicht:

- Obsidian `raw/` ändern
- Obsidian `wiki/` ändern
- Obsidian `index.md` ändern
- Obsidian `log.md` ändern
- Obsidian-Wiki-Seiten direkt erstellen
- Obsidian-Wiki-Seiten direkt aktualisieren

## Knowledge Agent Verantwortung

Der Knowledge Agent darf und muss bei autorisierten Wiki-Aufgaben:

- KnowledgeIngestRequests verarbeiten
- Raw-Source-Snapshots erstellen (Ablage-Semantik: `knowledge-preservation-policy.md` §Raw-Source-Snapshot — Provenienz-basiert, Bestands-Immutabilität, SHA256-Match-Quote je Batch)
- Wiki-Synthesen aktualisieren
- `wiki/index.md` pflegen
- `wiki/log.md` pflegen
- Inbox-Nachrichten nach erfolgreicher Verarbeitung archivieren

## Agentenkommunikation

Wenn ein anderer Agent ein Wiki-Learning erkennt:

1. Er erstellt eine KnowledgeIngestRequest.
2. Er richtet sie als Empfehlung an die Orchestrator-Inbox (`agent-system/agents/orchestrator/inbox/`); der Orchestrator stellt sie dem Knowledge Agent zu (Hub-Modell, `agent-communication-policy.md`).
3. Er schreibt keine Dateien in Obsidian.
4. Der Knowledge Agent übernimmt die Wiki-Pflege.

## Ausnahme

Eine Ausnahme ist nur erlaubt, wenn der Mensch ausdrücklich und konkret erlaubt, dass ein anderer Agent in Obsidian schreibt.

Diese Ausnahme muss im Auftrag dokumentiert sein.

## Abschlussregel

Obsidian wird vom Knowledge Agent gepflegt.

Alle anderen Agenten liefern Wissen über Requests zu.
