# Onboarding: Neues Projekt (Greenfield)

## Zweck

Diese Anleitung beschreibt, wie das KI-Agenten-Framework in ein neues Projekt integriert wird.

## Voraussetzungen

- Quell-Framework liegt unter: `D:\Arbeit\KI-Agenten-Framework`
- Projekt-Repo existiert oder wird erstellt
- Mensch hat Freigabe erteilt

## Schritte

### 1. Projekt-Repo vorbereiten

```
Projekt-Verzeichnis erstellen oder lokalisieren
git init (falls noch nicht vorhanden)
```

### 2. Framework kopieren

Folgende Dateien und Ordner aus dem Quell-Framework kopieren:

- `AGENTS.md`
- `agent-system/` (komplett)
- `.windsurf/` (komplett)
- `.gitignore` (ergänzen, nicht überschreiben falls vorhanden)

Nicht kopieren:

- `_archive/`
- `.git/`
- `.bak-*` Dateien
- `docs/` (nur Framework-interne Doku, projekt-spezifische Doku wird neu erstellt)

### 3. Projekt-spezifische Anpassungen

#### Root `AGENTS.md`

- Projektname eintragen
- Projektpfad eintragen
- Git-Remote eintragen
- `git -C` Befehl auf Projektpfad anpassen
- Projekt-spezifische Regeln ergänzen falls nötig

#### `agent-system/runtime-context.md`

- Product Repository Path auf Projektpfad anpassen
- Parent Repository Warning anpassen
- GitHub URL anpassen

#### `agent-system/preflight-checklist.md`

- `git -C` Befehl auf Projektpfad anpassen

### 4. Agent-Regeln in Projektordner platzieren

Windsurf aktiviert `AGENTS.md` automatisch basierend auf dem Speicherort.

Die Agent-Bibliothek in `agent-system/agents/<name>/AGENTS.md` ist nicht aktiv im Projekt.

Stattdessen werden die passenden Agent-Regeln als `AGENTS.md` in die Arbeitsordner kopiert:

1. Projekt-Ordnerstruktur identifizieren
2. Pro Ordner bestimmen, welche Agenten relevant sind
3. Agent-Regeln aus `agent-system/agents/<name>/AGENTS.md` kombinieren und als `AGENTS.md` im Zielordner ablegen
4. Pro Ordner nur **eine** `AGENTS.md` — bei mehreren Agenten kombinieren
5. Die Root `AGENTS.md` nicht duplizieren

Beispiel:

```
Projekt-Root/
  AGENTS.md                    ← global (aus Quell-Framework, angepasst)
  agent-system/                ← Bibliothek + Policies (aus Quell-Framework)
  .windsurf/                   ← Workflows + Skills (aus Quell-Framework)
  src/
    AGENTS.md                  ← Backend + Architect Regeln kombiniert
  src/api/
    AGENTS.md                  ← Security Regeln
  frontend/
    AGENTS.md                  ← Frontend Regeln
  tests/
    AGENTS.md                  ← Test Regeln
  docs/
    AGENTS.md                  ← Documentation Regeln
```

### 5. Marker-Datei anlegen

`.framework-source.md` im Projekt-Root erstellen:

```markdown
# Framework Source

Quell-Framework: D:\Arbeit\KI-Agenten-Framework
Onboarding-Datum: YYYY-MM-DD
Framework-Version: <git commit hash des Quell-Frameworks>
```

### 6. Standardisierten Ablageort erstellen

```
99_FrameworkVerbesserungen/
  governance-change-requests/
    .gitkeep
  insights/
    .gitkeep
  sync-log.md
```

### 6. `.gitignore` ergänzen

Folgende Einträge sicherstellen:

```
# Framework runtime
agent-system/agents/*/inbox/*.md
agent-system/agents/*/outbox/*.md
agent-system/agents/*/archive/*.md
!agent-system/agents/*/inbox/.gitkeep
!agent-system/agents/*/outbox/.gitkeep
!agent-system/agents/*/archive/.gitkeep

# Framework source marker (project-specific)
.framework-source.md

# Backup files
*.bak-*

# Local archives
_archive/
```

### 7. README erstellen

Projekt-spezifische `README.md` erstellen, die das Projekt und die Framework-Nutzung beschreibt.

### 8. Ersten Commit vorbereiten

- `git status` prüfen
- keine Secrets, keine `.env`, keine Wiki-Kopien
- Mensch freigeben lassen
- Commit und Push

## Nach dem Onboarding

- Onboarding Agent informiert den Orchestrator im Quell-Framework
- `99_FrameworkVerbesserungen/sync-log.md` mit Erst-Eintrag starten
- Projekt kann mit den Framework-Agenten arbeiten

## Verifikation

Nach dem Onboarding prüfen:

- `AGENTS.md` existiert und enthält Projektpfade
- `agent-system/` existiert mit allen Agenten
- `.windsurf/` existiert mit Workflows und Skills
- `.framework-source.md` existiert
- `99_FrameworkVerbesserungen/` existiert mit Unterordnern
- `.gitignore` enthält Framework-Einträge
- `git status` ist clean nach Commit
