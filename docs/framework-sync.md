# Framework Sync

## Zweck

Dieser Mechanismus regelt den Austausch von Verbesserungen zwischen Projekt-Framework und Quell-Framework.

## Prinzip

Das Quell-Framework ist die kanonische Quelle.

Projekt-Frameworks sind angepasste Kopien.

Verbesserungen aus Projekten müssen ins Quell-Framework zurückfließen.

Das Quell-Framework kann Updates an Projekte verteilen.

## Standardisierter Ablageort

Jedes Projekt enthält:

`99_FrameworkVerbesserungen/`

Struktur:

```
99_FrameworkVerbesserungen/
  governance-change-requests/
    .gitkeep
  insights/
    .gitkeep
  sync-log.md
```

### governance-change-requests/

Governance Change Requests, die das Quell-Framework betreffen.

Dateiformat: `YYYY-MM-DD-kurzer-titel.md`

Inhalt: Standard GCR-Template aus `agent-system/governance-change-request-template.md`

### insights/

Erkenntnisse und Learnings, die für das Quell-Framework relevant sind.

Dateiformat: `YYYY-MM-DD-kurzer-titel.md`

Inhalt: beobachtetes Problem, Kontext, Vorschlag, betroffene Agenten/Policies/Workflows

### sync-log.md

Chronologisches Log aller Sync-Vorgänge.

Format:

```
## [YYYY-MM-DD] <richtung> | <titel>

- Source:
- Target:
- Action:
- Status:
- Notes:
```

Richtung: `projekt-zu-quelle` oder `quelle-zu-projekt`

## Sync: Projekt → Quell-Framework

### Auslöser

Ein Agent im Projekt erkennt während der Arbeit eine Framework-Verbesserung.

### Ablauf

```
Agent im Projekt erkennt Verbesserung
    ↓
Self-Improvement Check: "Betrifft das das Framework?"
    ↓
Ja → Eintrag in 99_FrameworkVerbesserungen/ erstellen:
  - GCR in governance-change-requests/ (bei Regel-/Workflow-Änderung)
  - Insight in insights/ (bei Erkenntnis/Pattern)
  - Eintrag in sync-log.md
    ↓
Mensch im Projekt freigeben lassen
    ↓
Quell-Framework: Orchestrator informieren
  "Prüfe 99_FrameworkVerbesserungen/ in Projekt <X>"
    ↓
Quell-Framework: Governance Agent triagiert
  - GCR/Insight lesen
  - Root-Relevanz prüfen
  - Betroffene Agenten identifizieren
  - Empfehlung formulieren
    ↓
Mensch im Quell-Framework freigeben lassen
    ↓
Bei Freigabe: Änderung im Quell-Framework anwenden
    ↓
sync-log.md in beiden Frameworks aktualisieren
```

### Was sync-fähig ist

- neue Agenten-Rollen
- Policy-Änderungen
- Workflow-Verbesserungen
- Skill-Verbesserungen
- AGENTS.md-Strukturverbesserungen
- Preflight/Completion-Checklisten-Verbesserungen
- wiederverwendbare Patterns

### Was nicht sync-fähig ist

- projekt-spezifische Regeln
- projekt-spezifische Pfade
- projekt-spezifische Abhängigkeiten
- Runtime-Nachrichten

## Sync: Quell-Framework → Projekt

### Auslöser

Das Quell-Framework wurde verbessert und ein aktives Projekt soll profitieren.

### Ablauf

```
Quell-Framework wurde aktualisiert (Commit/Tag)
    ↓
Mensch entscheidet: Update an Projekt X verteilen?
    ↓
Bei Freigabe: gezielte Dateien aus Quell-Framework kopieren
  - nur geänderte Dateien
  - projekt-spezifische Anpassungen preservation
  - Pfade nicht überschreiben
    ↓
sync-log.md im Projekt aktualisieren
    ↓
Mensch im Projekt freigeben lassen für Commit
```

### Vorsicht

- projekt-spezifische Anpassungen dürfen nicht überschrieben werden
- `runtime-context.md`, `AGENTS.md`, `.framework-source.md` nicht überschreiben
- nur Framework-Strukturdateien (Policies, Workflows, Skills, Agent-Definitionen) updaten
- nach Update Verifikation durchführen

## Orchestrator-Rolle

Der Orchestrator im Quell-Framework ist der zentrale Knotenpunkt für Sync:

- er kennt alle aktiven Projekte (über `.framework-source.md`-Verweise)
- er kann `99_FrameworkVerbesserungen/` in Projekten prüfen lassen
- er routet GCRs an den Governance Agent
- er empfiehlt Updates an Projekte
- er dokumentiert den Sync-Stand

## Menschliche Freigabe

Jeder Sync-Vorgang in beide Richtungen erfordert menschliche Freigabe.

Kein automatischer Sync ohne Freigabe.
