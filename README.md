# KI-Agenten-Framework

## Zweck

Dieses Repository enthält das produktisierbare KI-Agenten-Framework für professionelle Softwareentwicklung.

Das Framework soll später in Greenfield- und Bestandsprojekten eingesetzt werden können.

Es enthält die wiederverwendbaren Artefakte des Frameworks, nicht das operative LLM-Wiki.

## Architekturprinzip

Dieses Projekt trennt strikt zwischen:

1. Obsidian als LLM-Wiki und Wissensquelle
2. IDE/Git-Repository als produktisierbares Framework-Ergebnis

## IDE-Repository

Dieses Repository enthält:

- Root `AGENTS.md`
- `agent-system/`
- Workflows
- Templates
- Prompts
- Scripts
- Dokumentation
- später agentenspezifische `AGENTS.md`-Dateien

## Obsidian LLM-Wiki

Das kanonische LLM-Wiki liegt unter:

`D:\Dokumente\Obsidian\KI-Agenten-Framework`

Dort liegen:

- `project-wiki`
- `domain-wiki`
- `agent-knowledge-wiki`
- Wiki-Logs
- Wiki-Indizes
- Entscheidungen
- Entwicklungswissen

## Wichtige Regel

Die folgenden Wiki-Ordner dürfen nicht als aktive Kopien im IDE-Root geführt werden:

- `project-wiki`
- `domain-wiki`
- `agent-knowledge-wiki`

Falls sie benötigt werden, muss explizit auf das Obsidian-Wiki verwiesen werden.

## Aktueller Status

- Root `AGENTS.md` ist vorhanden.
- `agent-system/` ist vorhanden.
- Wiki-Kopien wurden aus dem aktiven IDE-Root entfernt und archiviert.
- Obsidian ist die kanonische Wissensquelle.

## Nächste Schritte

1. Agentenrollen definieren
2. Workflows ausarbeiten
3. Templates finalisieren
4. Masterprompt für Greenfield- und Bestandsprojekte erstellen
