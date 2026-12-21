---
name: wiki-maintenance
description: Unterstützt Wiki-Ingest, Wiki-Query, Wiki-Lint und Wissenssicherung im kanonischen Obsidian LLM-Wiki.
---

# Wiki Maintenance Skill

## Zweck

Nutze diesen Skill, wenn dauerhaftes Wissen gesichert, abgefragt oder geprüft werden muss.

## Regeln

Das kanonische Wiki liegt unter:

install-spezifisch — kanonische Quelle: `agent-system/runtime-context.md`

Aktive Wiki-Kopien dürfen nicht im IDE-Root erzeugt werden.

## Schritte

1. Lies `agent-system/knowledge-preservation-policy.md`.
2. Lies `agent-system/knowledge-routing.md`.
3. Bestimme Ziel:
   - `project-wiki`
   - `domain-wiki`
   - `agent-knowledge-wiki`
   - `agent-system`
4. Wenn Wiki-Pflege erforderlich ist, nutze oder empfehle `/wiki-ingest`.
5. Wenn Unsicherheit besteht, erstelle eine Nachricht an den Knowledge Agent.
6. Ändere keine Dateien in `raw/`.

## Ergebnis

Gib aus:

- Wissensart
- Ziel-Wiki
- empfohlene Aktion
- offene Fragen
