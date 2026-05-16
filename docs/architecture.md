# Architektur des KI-Agenten-Frameworks

## Zielbild

Das KI-Agenten-Framework ist ein dateibasiertes Framework für KI-gestützte Softwareentwicklung.

Es soll wiederverwendbar, nachvollziehbar und kompatibel mit agentischen Coding-Umgebungen wie Windsurf/Cascade und ähnlichen Systemen sein.

## Trennung von Wissen und Produkt

Das System trennt zwei Bereiche:

### 1. Obsidian LLM-Wiki

Pfad:

`D:\Dokumente\Obsidian\KI-Agenten-Framework`

Rolle:

- Wissensquelle
- Kontextspeicher
- Entscheidungsdokumentation
- LLM-Wiki nach Karpathy-Pattern
- Entwicklungswissen des Frameworks

### 2. IDE Framework-Repository

Pfad:

`D:\Arbeit\VsCode\Git\collaboration-skripte\Lokal\KI-Agenten-Framework`

Rolle:

- produktisierbares Framework
- wiederverwendbare Agentenstruktur
- Workflows
- Templates
- Prompts
- Scripts
- Dokumentation

## LLM-Wiki-Pattern

Das Obsidian-Wiki folgt dem Muster:

- `raw/`
- `wiki/`
- `AGENTS.md`
- `wiki/index.md`
- `wiki/log.md`

Die Kernoperationen sind:

- Ingest
- Query
- Lint

## IDE-Struktur

Das IDE-Repository soll keine aktiven Kopien der Wiki-Ordner enthalten.

Erlaubte aktive Hauptbereiche sind:

- `AGENTS.md`
- `agent-system/`
- `workflows/`
- `templates/`
- `prompts/`
- `scripts/`
- `docs/`
- `README.md`

## Agent-System

Das `agent-system/` enthält operative Framework-Artefakte:

- Agentenrollen
- Governance-Dateien
- Approval Policy
- Completion Checklist
- Handoff-Templates
- Governance Change Request Templates
- später agentenspezifische `AGENTS.md`

## Entscheidungsregel

Wenn unklar ist, ob eine Information in das Wiki oder in das Produktrepository gehört:

- dauerhaftes Wissen, Entscheidungen, Quellen und Kontext gehören nach Obsidian
- wiederverwendbare Produktartefakte gehören in die IDE
- bei Unsicherheit muss der Orchestrator oder KI-Governance-Agent gefragt werden
