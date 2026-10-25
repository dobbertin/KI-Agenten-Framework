# Onboarding: Neues Projekt (Greenfield)

## Zweck

Diese Anleitung beschreibt, wie das KI-Agenten-Framework in ein neues Projekt integriert wird.

## Voraussetzungen

- Quell-Framework liegt unter: `D:\Arbeit\KI-Agenten-Framework`
- Projekt-Repo existiert oder wird erstellt
- Mensch hat Freigabe erteilt

## Pflicht: Projektabfrage vor Start

Vor jeder Onboarding-Aktion muss der Onboarding Agent den Menschen fragen und bestätigen lassen. Keine Pfade erraten. Fragen häppchen-weise stellen — eine Frage nach der anderen, mit kurzer Zusammenfassung nach jeder Antwort. Verbindliche Abfrage-Liste:

1. Projektname
2. Projektpfad
3. Quell-Framework-Pfad
4. Greenfield oder Brownfield
5. Git-Repository und Remote
6. Aktive Plattform: Windsurf/Cascade | Devin Desktop | Devin CLI | andere/unklar
7. Gewünschter Arbeitsbereich
8. Bestehende Root-AGENTS.md
9. Bestehende Unterordner-AGENTS.md
10. Gewünschte Agenten und Zuständigkeitsordner
11. Build-Command
12. Test-Command
13. Lint-Command
14. Wiki-Pfad, falls Wissenssicherung erforderlich ist
15. Ob `.windsurf/`, `.devin/` oder beide Verzeichnisse verwendet werden sollen
16. Subagent-Modus (Devin Custom Subagents): aktivieren oder Opt-out dokumentieren? (Details: `agent-system/subagent-orchestration-policy.md` — neue Onboardings: Opt-out dokumentierbar; Multi-Chat bleibt Fallback)

Erst nach Bestätigung aller Punkte darf mit dem Onboarding begonnen werden.

## Schritte

### 1. Projekt-Repo vorbereiten

```
Projekt-Verzeichnis erstellen oder lokalisieren
git init (falls noch nicht vorhanden)
```

### 2. Framework kopieren (Copy-and-Paste durch den Menschen)

Der Mensch kopiert die freigegebenen Framework-Bestandteile per Copy-and-Paste in das Zielprojekt. Der Onboarding Agent erstellt eine Liste der erforderlichen Dateien und prüft die Zielstruktur. Er darf das Zielprojekt nicht ohne bestätigten Zielpfad verändern.

Folgende Dateien und Ordner aus dem Quell-Framework kopieren:

- `AGENTS.md`
- `agent-system/` (komplett)
- `.windsurf/` (komplett)
- `docs/platform-compatibility.md` (plattformneutrale Kompatibilitätsdokumentation — wird von Root AGENTS.md und skill-policy.md referenziert)
- `.gitignore` (ergänzen, nicht überschreiben falls vorhanden)
- `.agents/agents/` + `.devin/agents/` (Subagent-Profile — nur wenn Subagent-Modus aktiv, siehe Abfrage Punkt 16; bei Opt-out weglassen und Opt-out in der Root-AGENTS.md dokumentieren)

Nicht kopieren:

- `_archive/`
- `.git/`
- `.bak-*` Dateien
- `docs/` (nur Framework-interne Doku, projekt-spezifische Doku wird neu erstellt — Ausnahme: `docs/platform-compatibility.md`)

### 3. Projekt-spezifische Anpassungen

#### Root `AGENTS.md`

- Projektname eintragen
- Projektpfad eintragen
- Git-Remote eintragen
- `git -C` Befehl auf Projektpfad anpassen
- Projekt-spezifische Regeln ergänzen falls nötig
- **Build-, Test- und Lint-Commands** als copy-pastbare Code-Blöcke eintragen (z.B. `npm test`, `pnpm build`, `pytest -v`). Den User danach fragen — ohne Test-Commands ist die AGENTS.md unvollständig.
- Verweis auf `docs/project-map.md` aufnehmen (nicht den Baum einbetten — sprengt das Zeilen-Limit)

#### `docs/project-map.md` erstellen

ASCII-Baum der Projektstruktur erstellen und in `docs/project-map.md` ablegen. Root-AGENTS.md verweist darauf.

#### `agent-system/runtime-context.md`

- Product Repository Path auf Projektpfad anpassen
- Parent Repository Warning anpassen
- GitHub URL anpassen

#### `agent-system/preflight-checklist.md`

- `git -C` Befehl auf Projektpfad anpassen

#### Pfad-Substitutions-Register + Pfad-Verifikation

Vor den Anpassungen ein verbindliches Substitutions-Register erstellen — Liste aller zu ersetzenden Strings:

- Quell-Repo-Pfad (`D:\Arbeit\KI-Agenten-Framework` → Projektpfad)
- Quell-Wiki-Pfad (`D:\Dokumente\Obsidian\KI-Agenten-Framework` → Projekt-Wiki-Pfad)
- Identitätszeile `…des KI-Agenten-Frameworks` (Pattern „Du bist der X Agent des …" → Projektname)
- Quell-GitHub-URL (`github.com/dobbertin/KI-Agenten-Framework` → Projekt-Remote)
- Plattform-Verzeichnis (`.windsurf/` ↔ `.devin/` je nach Zielplattform)

Whitelist-Kategorien (dürfen Quell-Referenzen behalten):

- Onboarding-Dateien (diese Anleitung, `agent-system/agents/onboarding/`, Onboarding-Workflows — referenzieren absichtlich das Quell-Framework)
- dokumentarische/historische Referenzen (`session-status.md`, `99_FrameworkVerbesserungen/**`, `governance-change-requests/*.md`)
- Namensreferenzen auf das Framework selbst („KI-Agenten-Framework" als Framework-Name in Policies und Root `AGENTS.md` — fachlich korrekt)
- `.framework-source.md` (dokumentiert bewusst den Quell-Pfad)

Nach allen Anpassungen: **Verifizierungs-Grep als Abschluss-Pflicht** über alle kopierten Dateien — keine Quell-Referenzen außerhalb der Whitelist. Ersetzungen immer mit Volltext-Lesen je Datei — kein blindes Global-Replace.

### 4. Agent-Regeln in Projektordner platzieren

Die aktive Plattform (Windsurf/Cascade, Devin Desktop, Devin CLI) aktiviert `AGENTS.md` automatisch basierend auf dem Speicherort.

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
  framework-observations/
    .gitkeep
  sync-log.md
```

### 7. `.gitignore` ergänzen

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

### 8. README erstellen

Projekt-spezifische `README.md` erstellen, die das Projekt und die Framework-Nutzung beschreibt.

### 9. Ersten Commit vorbereiten

- `git status` prüfen
- keine Secrets, keine `.env`, keine Wiki-Kopien
- Mensch freigeben lassen
- Commit und Push

## Nach dem Onboarding

- Onboarding Agent bereitet eine Benachrichtigung für den Orchestrator im Quell-Framework vor (keine automatische Änderung des Quell-Frameworks — nur vorbereitete Nachricht oder manueller Übertragungsschritt)
- `99_FrameworkVerbesserungen/sync-log.md` mit Erst-Eintrag starten
- Projekt kann mit den Framework-Agenten arbeiten
- Zustellnachweis der Quell-Framework-Benachrichtigung als offene Aufgabe dokumentieren
- **Hinweis Update-Mechanismus**: `agent-system/` enthält bereits den Update Agent (`agent-system/agents/update/` + Mailbox) und `framework-update-prompt-template.md`. Künftige Framework-Updates laufen über versionierte Pakete (`framework-updates/` im Quell-Repo) + Trigger-Prompt → Update Agent (Details: `docs/framework-sync.md`, Standardweg Quelle → Projekt).

## Verifikation

Nach dem Onboarding prüfen:

- `AGENTS.md` existiert und enthält Projektpfade
- `AGENTS.md` enthält Build-, Test- und Lint-Commands
- `AGENTS.md` verweist auf `docs/project-map.md`
- `docs/project-map.md` existiert mit Projektstruktur-Baum
- `agent-system/` existiert mit allen Agenten
- `.windsurf/` existiert mit Workflows und Skills
- `.framework-source.md` existiert
- `99_FrameworkVerbesserungen/` existiert mit Unterordnern
- `.gitignore` enthält Framework-Einträge
- Verifizierungs-Grep ausgeführt: keine Quell-Framework-Referenzen außerhalb der Whitelist (Register + Whitelist siehe Schritt 3)
- `git status` ist clean nach Commit
