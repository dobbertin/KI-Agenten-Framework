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
  framework-observations/
    .gitkeep
  sync-log.md
```

### framework-observations/

Notizen über Lücken im Quell-Framework, die während der Projektarbeit aufgefallen sind.

Dateiformat: `YYYY-MM-DD-kurzer-titel.md`

Inhalt pro Notiz:
- **Was wurde beobachtet?** (Problem/Lücke)
- **Warum ist es eine Lücke im allgemeinen Framework?** (nicht projektspezifisch)
- **Welcher Agent/Workflow/Policy ist betroffen?**
- **Welchen Einfluss hätte eine Verbesserung?**
- **Kontext:** In welcher Situation ist es aufgefallen?

Diese Notizen werden **nicht während des Projekts bewertet**. Sie sind Beobachtungen für später.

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

### Prinzip

Während der Projektarbeit fallen Framework-Beobachtungen auf. Diese werden **nicht während des Projekts bewertet** — sie werden nur notiert und gesammelt. Die Bewertung findet erst im Quell-Framework statt, wenn der Mensch die Notizen nach Projektabschluss dorthin bringt.

### Während des Projekts

```
Agent erkennt Lücke im Quell-Framework
    ↓
Notiz schreiben: Was? Warum? Welcher Agent/Workflow/Policy?
    ↓
Notiz in 99_FrameworkVerbesserungen/framework-observations/ ablegen
    ↓
Orchestrator informieren: "Framework-Beobachtung notiert: <titel>"
    ↓
Weiterarbeiten — keine Blockade, keine Review
```

### Nach Projektabschluss

```
Projekt abgeschlossen
    ↓
Mensch nimmt Notizen aus 99_FrameworkVerbesserungen/framework-observations/
    ↓
Mensch geht ins Quell-Framework
    ↓
Mensch präsentiert Notizen im Kontext des allgemeinen Frameworks
    ↓
Quell-Framework: Governance Agent bewertet im Framework-Kontext
  - Ist die Lücke real und belegt?
  - Welche Agenten/Workflows/Policies sind betroffen?
  - Welche Lösung passt ins allgemeine Framework?
  - Gibt es Konflikte mit bestehenden Regeln?
    ↓
Mensch freigt ab
    ↓
Governance Agent wendet Änderung im Quell-Framework an
    ↓
sync-log.md aktualisieren
```

**Projekt-Verbesserungen** (projekt-spezifisch): werden während des Projekts vom Governance Agent behandelt. Kein Sync, kein `99_FrameworkVerbesserungen/`.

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

## Rollen im Sync

### Governance Agent (Sync-Owner)

Der Governance Agent besitzt den gesamten Sync-back-Prozess (Projekt → Quelle):

- er prüft `99_FrameworkVerbesserungen/` in aktiven Projekten
- er triagiert GCRs und Insights auf Root-Relevanz
- er formuliert Empfehlungen und holt menschliche Freigabe
- er wendet genehmigte Änderungen im Quell-Framework an
- er informiert den Orchestrator nach durchgeführtem Sync (zur Dokumentation)
- er aktualisiert `sync-log.md` in beiden Frameworks

### Orchestrator (Projekt-Übersicht)

Der Orchestrator behält eine unterstützende Rolle:

- er kennt alle aktiven Projekte (über `.framework-source.md`-Verweise)
- er kann den Governance Agent triggern: "Prüfe 99_FrameworkVerbesserungen/ in Projekt <X>"
- er empfiehlt Updates an Projekte (Quelle → Projekt)
- er dokumentiert den Sync-Stand im Session-Status

## Menschliche Freigabe

Jeder Sync-Vorgang in beide Richtungen erfordert menschliche Freigabe.

Kein automatischer Sync ohne Freigabe.
