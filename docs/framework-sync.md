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

Dokumentationen über framework-relevante Verbesserungen, die während der Projektarbeit umgesetzt wurden.

Dateiformat: `YYYY-MM-DD-kurzer-titel.md`

Inhalt pro Dokumentation:
- **Was wurde beobachtet?** (Problem/Lücke)
- **Warum ist es framework-relevant?** (nicht nur projektspezifisch)
- **Was wurde umgesetzt?** (Lösung im Projekt)
- **Warum wurde es so umgesetzt?** (Begründung)
- **Was ist das Ziel der Verbesserung?** (Langfristiger Nutzen)
- **Welcher Agent/Workflow/Policy ist betroffen?**
- **Kontext:** In welcher Situation ist es aufgefallen?

Diese Verbesserungen sind im Projekt bereits angewendet. Die Dokumentation dient dem späteren Sync ins Quell-Framework.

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

Bei `quelle-zu-projekt` den Update-Stand/Fassung vermerken (z.B. `update-v1.0.md`, Quell-Commit) — im Feld Action.

Richtung: `projekt-zu-quelle` oder `quelle-zu-projekt`

## Sync: Projekt → Quell-Framework

### Prinzip

Während der Projektarbeit fallen Lücken auf, die framework-relevant sind. Diese werden **im Projekt behoben** (damit das Projekt weiterlaufen kann) und **dokumentiert** für den späteren Sync. Die Bewertung im Quell-Framework findet erst nach Projektabschluss statt.

### Während des Projekts

```
Agent erkennt Lücke (fehlende Leitplanke, Skill, Workflow, etc.)
    ↓
GCR an Governance Agent
    ↓
Governance Agent bewertet: real? belegt? Risiko?
  → klassifiziert: framework-relevant
    ↓
Mensch freigt ab
    ↓
Governance Agent setzt Verbesserung IM PROJEKT um
    ↓
Governance Agent dokumentiert:
  Was wurde umgesetzt? Warum? Welches Ziel? Welcher Agent/Workflow?
    ↓
Dokumentation in 99_FrameworkVerbesserungen/framework-observations/ ablegen
    ↓
Orchestrator informieren: "Framework-Beobachtung umgesetzt + dokumentiert: <titel>"
    ↓
Weiterarbeiten
```

### Nach Projektabschluss

```
Projekt abgeschlossen
    ↓
Mensch nimmt Dokumentationen aus 99_FrameworkVerbesserungen/framework-observations/
    ↓
Mensch geht ins Quell-Framework
    ↓
Mensch präsentiert Dokumentationen im Kontext des allgemeinen Frameworks
    ↓
Quell-Framework: Governance Agent bewertet im Framework-Kontext
  - Ist die Lösung generalisierbar?
  - Passt sie ins allgemeine Framework?
  - Gibt es Konflikte mit bestehenden Regeln?
    ↓
Mensch freigt ab
    ↓
Governance Agent wendet Änderung im Quell-Framework an
    ↓
sync-log.md aktualisieren
```

**Projekt-Verbesserungen** (projekt-spezifisch): werden während des Projekts vom Governance Agent umgesetzt. Kein Sync, kein `99_FrameworkVerbesserungen/`.

### Was sync-fähig ist

- neue Agenten-Rollen
- Policy-Änderungen
- Workflow-Verbesserungen
- Skill-Verbesserungen
- AGENTS.md-Strukturverbesserungen
- Preflight/Completion-Checklisten-Verbesserungen
- wiederverwendbare Patterns und Vorlagen (z.B. `agent-system/server-operations-policy-template.md` für Projekte mit Server-/Deploy-Phase)

### Was nicht sync-fähig ist

- projekt-spezifische Regeln
- projekt-spezifische Pfade
- projekt-spezifische Abhängigkeiten
- Runtime-Nachrichten

## Sync: Quell-Framework → Projekt

### Standardweg: versioniertes Update-Paket + Trigger-Prompt

Der Standardweg ist der Framework-Update-Mechanismus (GCR-2026-10-25-006): versionierte Pakete `framework-updates/update-vX.Y.md` im Quell-Repo (committed, Target-State-Manifest, kumulatives Changelog) + kurzer Trigger-Prompt, den der Mensch in den Orchestrator-Chat des Zielprojekts einfügt. Der Ziel-Orchestrator aktiviert den **Update Agent** (TaskAssignment an `agent-system/agents/update/inbox/`), der Paket + Quell-Dateien direkt liest und das Vier-Klassen-Manifest anwendet (`add` / `replace` nur nach Ist-Stand-Diff / `merge` substitutions-aware / `preserve`).

- **Versionssprung-Regel**: immer das neueste Paket einspielen — das Target-State-Manifest deckt alle Zwischenversionen ab, kein Zwischenpaket nötig. Ist-Version liest der Update Agent aus `.framework-source.md`.
- **Opt-in-Disziplin**: Opt-in-Features (z.B. Subagent-Modus) kommen als Entscheidungs-Briefing im Paket, nie als Manifest-Eintrag — Anwendung erst nach Opt-in-Freigabe.
- **Ausweichweg**: Ist das Quell-Repo vom Zielprojekt nicht lesbar, wird der Paket-Inhalt in den Trigger-Prompt eingebettet.

Template + Details: `agent-system/framework-update-prompt-template.md`. Owner: Update Agent (`agent-system/agents/update/`).

### Auslöser

Das Quell-Framework wurde verbessert und ein aktives Projekt soll profitieren.

### Ablauf

```
Quell-Framework wurde aktualisiert (Commit/Tag)
    ↓
Mensch entscheidet: Update an Projekt X verteilen?
    ↓
Update Agent erzeugt/prüft versioniertes Paket + Trigger-Prompt (quellseitig)
    ↓
Mensch fügt Trigger-Prompt im Orchestrator-Chat des Zielprojekts ein
    ↓
Ziel-Orchestrator erzeugt TaskAssignment → Update Agent wendet Manifest an
  - add / replace (nur nach Ist-Stand-Diff) / merge / preserve
  - projekt-spezifische Anpassungen bleiben erhalten
  - Framework-Version in .framework-source.md wird gesetzt
    ↓
sync-log.md im Projekt aktualisieren (Zwei-Seiten-Log)
    ↓
Ziel-Orchestrator holt Commit-Freigabe beim Menschen ein
```

### Ausweichweg: manuelles Copy-Paste

Dokumentierter Ausweichweg (z.B. wenn der Update-Agent-Mechanismus im Projekt nicht verfügbar ist): gezielte Dateien aus dem Quell-Framework kopieren — nur geänderte Dateien, projekt-spezifische Anpassungen schonen, Pfade nicht überschreiben, sync-log pflegen, Commit-Freigabe einholen.

### Vorsicht

- projekt-spezifische Anpassungen dürfen nicht überschrieben werden
- `runtime-context.md`, `AGENTS.md`, `.framework-source.md` nicht überschreiben (bei `.framework-source.md` nur `Framework-Version` nach erfolgreichem Lauf setzen)
- Nie-Liste beachten (B-6-2): Quell-GCRs, Mailbox-Runtime, `session-status.md`, Projekt-`docs/` (außer explizit gelistet), projekt-instantiierte Policies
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
- er aktualisiert `sync-log.md` im Quell-Framework
- er bereitet einen vorgeschlagenen `sync-log.md`-Eintrag für das Projekt vor (ohne das Projekt direkt zu ändern)
- GCR-Ablage-Regel beachten: GCR-Dokumente in `agent-system/governance-change-requests/`, Framework-Beobachtungen in `99_FrameworkVerbesserungen/framework-observations/` (Details: `agent-system/governance-change-requests/README.md`)

### Update Agent (Sync-Ausführung Quelle → Projekt)

Der Update Agent besitzt den Update-Mechanismus Quelle → Projekt (GCR-2026-10-25-006, B-6-3):

- er pflegt `agent-system/framework-update-prompt-template.md` und erzeugt versionierte Pakete in `framework-updates/` (quellseitig)
- er führt Updates projektseitig aus: Manifest abarbeiten, Ist-Stand-Diffs, Preservation/Substitution, `Framework-Version` setzen, sync-log-Eintrag
- er informiert den Orchestrator per TaskResult; regelhaltige Paket-Inhalte meldet er dem Governance Agent (Notiz, Review optional)

### Orchestrator (Projekt-Übersicht)

Der Orchestrator behält eine unterstützende Rolle:

- er kennt alle aktiven Projekte (über `.framework-source.md`-Verweise)
- er kann den Governance Agent triggern: "Prüfe 99_FrameworkVerbesserungen/ in Projekt <X>"
- er empfiehlt Updates an Projekte (Quelle → Projekt)
- er dokumentiert den Sync-Stand im Session-Status

## Menschliche Freigabe

Jeder Sync-Vorgang in beide Richtungen erfordert menschliche Freigabe.

Kein automatischer Sync ohne Freigabe.
