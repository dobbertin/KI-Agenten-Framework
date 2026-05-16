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

`D:\Dokumente\Obsidian\KI-Agenten-Framework`

## Was andere Agenten dürfen

Andere Agenten dürfen:

- dauerhaft relevantes Wissen erkennen
- Quellen benennen
- Annahmen markieren
- Ziel-Wiki vorschlagen
- KnowledgeIngestRequest erstellen
- Nachricht an den Knowledge Agent senden

Ziel:

`agent-system/agents/knowledge/inbox/`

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
- Raw-Source-Snapshots erstellen
- Wiki-Synthesen aktualisieren
- `wiki/index.md` pflegen
- `wiki/log.md` pflegen
- Inbox-Nachrichten nach erfolgreicher Verarbeitung archivieren

## Agentenkommunikation

Wenn ein anderer Agent ein Wiki-Learning erkennt:

1. Er erstellt eine KnowledgeIngestRequest.
2. Er schreibt die Nachricht in die Inbox des Knowledge Agent.
3. Er schreibt keine Dateien in Obsidian.
4. Der Knowledge Agent übernimmt die Wiki-Pflege.

## Ausnahme

Eine Ausnahme ist nur erlaubt, wenn der Mensch ausdrücklich und konkret erlaubt, dass ein anderer Agent in Obsidian schreibt.

Diese Ausnahme muss im Auftrag dokumentiert sein.

## Abschlussregel

Obsidian wird vom Knowledge Agent gepflegt.

Alle anderen Agenten liefern Wissen über Requests zu.
