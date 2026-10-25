# Skill Policy

## Zweck

Diese Policy definiert, wann und wie Skills im KI-Agenten-Framework verwendet werden.

Skills sind produktive Framework-Artefakte und liegen im Produkt-Repository. Sie sind plattformneutral definiert — die Aufrufsyntax unterscheidet sich je nach Plattform (siehe `docs/platform-compatibility.md`).

Workspace Skills liegen unter:

`.windsurf/skills/<skill-name>/`

Jeder Skill benötigt:

`SKILL.md`

## Grundregel

Nutze Skills für wiederverwendbare Fähigkeiten, die aus mehr als nur einer kurzen Regel bestehen und unterstützende Dateien, Checklisten, Templates oder Beispiele benötigen.

Skills werden nur bei Erkennung, explizitem Aufruf oder Mention vollständig geladen. Sie sind kein dauerhaft vollständig geladener Regelkontext.

## Abgrenzung

### AGENTS.md

Nutzen für globale oder verzeichnisspezifische Grundregeln.

Nicht für lange Schrittfolgen oder umfangreiche Ressourcen nutzen.

### Policies

Nutzen für verbindliche Regeln und Entscheidungslogik.

### Workflows

Nutzen für manuell gestartete Slash-Command-Abläufe.

Beispiel:

`/agent-preflight`

### Skills

Nutzen für wiederverwendbare Fähigkeiten, die bei Erkennung, explizitem Aufruf oder Mention geladen werden.

Aufrufsyntax je nach Plattform:

- Windsurf/Cascade: `@skill-name` (Mention)
- Devin: `/skill-name` oder Skill-Auswahl

Beispiel:

Windsurf/Cascade: `@preflight-safety`
Devin: `/preflight-safety` oder Skill-Auswahl

## Skill-Struktur

Ein Skill besteht mindestens aus:

- `SKILL.md`
- YAML Frontmatter mit `name` und `description`

Beispiel:

```yaml
---
name: preflight-safety
description: Unterstützt sichere Preflight-Prüfungen vor Datei-, Git-, GitHub- oder Wiki-Aktionen.
---
```

## Initiale Framework-Skills

Dieses Framework nutzt initial:

- `preflight-safety`
- `wiki-maintenance`
- `governance-review`
- `github-hygiene`
- `agent-message-routing`

## Governance-Regel

Der KI-Governance Agent prüft:

- ob ein Inhalt besser als Skill statt Workflow/AGENTS.md geeignet ist
- ob Skills zu groß oder zu unscharf werden
- ob Skill-Beschreibungen klar genug für automatische Nutzung sind
- ob Skills unterstützende Dateien benötigen
- ob Skill-Learnings ins Obsidian `agent-knowledge-wiki` gehören

## Instruction-Budget-Regel

Wenn AGENTS.md-Dateien zu lang werden, prüfe Auslagerung nach:

- Policy
- Workflow
- Skill
- Dokumentation
- Obsidian LLM-Wiki für Begründungen und Learnings

## Abschlussregel

Skills gehören in die IDE als produktive Framework-Artefakte.

Skill-Entscheidungen, Begründungen und wiederverwendbare Learnings gehören zusätzlich ins Obsidian LLM-Wiki.
