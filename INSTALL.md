# INSTALL — KI-Agenten-Framework in ein Projekt installieren

Diese Anleitung führt dich Schritt für Schritt durch die Installation des
KI-Agenten-Frameworks in ein eigenes Projekt. Du brauchst **keine
Vorkenntnisse** über das Framework. Jeder Schritt sagt dir exakt, was du
tun musst — meist per Copy & Paste.

> **Begriffe vorab:**
> - **Quell-Framework** = dieses Repository (die Vorlage, die du kopierst)
> - **Zielprojekt** = dein eigenes Projekt, in das das Framework kommt
> - **Brownfield** = dein Projekt existiert schon und hat eigene Dateien
> - **Greenfield** = dein Projekt ist neu/leer

Geschätzter Aufwand: **20–40 Minuten**.

## � Drei Wege — wähle EINEN (empfohlen: B)

| | **Weg A: Onboarding Agent** | **Weg B: Setup-Script** ⭐ | **Weg C: Komplett manuell** |
|---|---|---|---|
| **Wie** | Agent fragt dich durch & bereitet vor | Ein PowerShell-Script macht **alles** | Jeden Schritt von Hand (Referenz unten) |
| **Für wen** | Wer geführt werden will | **Jeden — am einfachsten** | Ohne PowerShell / maximale Kontrolle |

### 🤖 Weg A — Onboarding Agent (im Quell-Framework-Chat)

```
Du bist der Onboarding Agent. Lies agent-system/agents/onboarding/AGENTS.md.
Führe mich häppchen-weise (eine Frage nach der anderen) durch das
Onboarding des Frameworks in ein neues Projekt. Projekt-Pfad:
<DEIN PROJEKTPFAD>. Arbeite nach docs/onboarding-greenfield.md bzw.
docs/onboarding-brownfield.md und INSTALL.md.
```

### ⭐ Weg B — Setup-Script (empfohlen)

PowerShell öffnen, **einen** Befehl eingeben, Fragen beantworten — fertig:

```powershell
cd D:\Arbeit\KI-Agenten-Framework
.\scripts\install-framework.ps1
```

Das Script fragt 8 kurze Fragen (Projektpfad, Name, Greenfield/
Brownfield, Plattform, Subagents, Wiki, Build/Test/Lint) und macht dann
**automatisch**: kopieren (mit Ausschlüssen), Pfade ersetzen,
`.framework-source.md`, `99_FrameworkVerbesserungen/`, `.gitignore`,
Root-`AGENTS.md` (bei Brownfield mit bestehender `AGENTS.md` als
`AGENTS.framework-addition.md` — Merge übernimmt der erste
Orchestrator mit dem Governance Agent), `docs/project-map.md`,
`docs/first-orchestrator-prompt.md` + Verifikation.

Sicherheitsnetze: bei Greenfield `git init`; Warnungen bei bestehender
Framework-Installation (`.framework-source.md`), unsauberem Git-Stand
und zu überschreibenden Ordnern.

Mit Parametern ohne Nachfragen:

```powershell
.\scripts\install-framework.ps1 -Target "D:\Projekte\mein-shop" -Type brownfield -Platform devin -DryRun
```

(`-DryRun` = nur anzeigen, nichts schreiben.)

**Sonderfall — Framework-Kopie umgezogen** (z.B. auf andere Maschine,
dsh-Workspace, OneDrive-Sync): in der Kopie `scripts\install-framework.ps1 -Repair`
ausführen — das Script liest den eingebetteten Pfad aus
`runtime-context.md` und substituiert ihn auf den neuen Standort
(Repo-Root wird aus dem Skriptpfad abgeleitet).

**Danach nur noch 2 manuelle Schritte** (sagt dir das Script auch):

1. `git add .` + commit
2. **Ersten Orchestrator starten**: Projekt in Devin/Windsurf öffnen →
   Inhalt von `docs/first-orchestrator-prompt.md` als erste
   Chat-Nachricht einfügen. 🟤 Brownfield mit eigener `AGENTS.md`?
   Der Prompt enthält dann automatisch den Merge-Task T-INIT-001
   (Orchestrator + Governance Agent).

### 🖐️ Weg C — Komplett manuell

Die detaillierten Einzelschritte folgen ab **Schritt 0** — identisch mit
dem, was das Script automatisiert. Gut zum Verstehen und für
Sonderfälle.

---

## 🟢🟤 Welcher Typ bist du? (Entscheide JETZT, einmalig)

| Typ | Bedeutung | Beispiel |
|-----|-----------|----------|
| 🟢 **Greenfield** | Dein Projekt-Ordner ist **neu oder leer** — keine eigenen Dateien, die geschützt werden müssen | `D:\Projekte\neue-app` (frisch angelegt) |
| 🟤 **Brownfield** | Dein Projekt **existiert schon** — hat eigenen Code, README, `.gitignore`, evtl. schon eine `AGENTS.md` | `D:\Projekte\mein-shop` (läuft seit Monaten) |

**Markierungen in dieser Anleitung:**

- 🟢🟤 **[BEIDE]** = Schritt gilt für beide Typen
- 🟢 **[GREENFIELD]** = nur bei neuem Projekt
- 🟤 **[BROWNFIELD]** = nur bei Bestandsprojekt — **Goldene Regel: Niemals bestehende Dateien überschreiben!**

---

## Schritt 0 — Bevor du anfängst: 8 Fragen beantworten 🟢🟤

Schreibe die Antworten auf einen Zettel (oder in eine Textdatei). Du
brauchst sie gleich:

| # | Frage | Beispiel-Antwort | Deine Antwort |
|---|-------|------------------|---------------|
| **0** | **Greenfield oder Brownfield?** (siehe Tabelle oben) | `brownfield` | |
| 1 | Wie heißt dein Projekt? | `Mein Shop` | |
| 2 | Wo liegt dein Projekt? (kompletter Pfad) | `D:\Projekte\mein-shop` | |
| 3 | Wo liegt das Quell-Framework? | `D:\Arbeit\KI-Agenten-Framework` | |
| 4 | Welche Plattform nutzt du? | `Devin` / `Windsurf` / `Copilot` (VS Code) / `Cline` / `Claude` / `dsh` / `generic` | |
| 5 | **Agenten-Profile** installieren? (empfohlen) | `ja` / `nein` | |
| 6 | Build-/Test-/Lint-Kommandos deines Projekts | `npm run build` / `npm test` / `npm run lint` | |
| 7 | Obsidian-Wiki-Pfad für Wissenssicherung? (optional) | `D:\Dokumente\Obsidian\Mein-Shop` oder `keins` | |

> Bei Frage 5: Wenn du unsicher bist, nimm `ja`. Die Profile liegen in
> `.agents/agents/` (kanonisch) und werden je nach Plattform gespiegelt:
> Devin → `.devin/agents/` (echte Subagents via `run_subagent`),
> Copilot → `.github/agents/`, Cline → `.cline/agents/`, Claude →
> `.claude/agents/`, dsh → Referenz (Spawn via `subagent`-Tool).
>
> Bei Frage 4: Der Spawn-Mechanismus ist harness-abhängig — der erste
> Orchestrator-Prompt enthält **T-INIT-002** (Harness-Verifikation bzw.
> bei `generic` verbindliche Recherche + Adapterbau).
> Details: `docs/platform-compatibility.md`.
>
> **Modell-Pins prüfen:** Agent-Profile können ein `model:`-Pin tragen
> (z. B. `.zcode/agents/` mit einem Einheits-Pin). Der Pin ist
> **umgebungsspezifisch** und muss auf Euer Agenten-Konto zeigen —
> nach der Installation einmal prüfen/ersetzen, damit keine ungewollt
> teuren Modelle laufen. Regeln: `agent-system/model-whitelist.md`
> (§ZCode-Harness), `docs/platform-compatibility.md`.

---

## Schritt 0.5 — 🟤 NUR BROWNFIELD: Bestands-Aufnahme (5 Min.)

Bei Greenfield → **überspringen**, direkt zu Schritt 1.

Dokumentiere kurz, was dein Projekt schon hat (bestimmt die Merge-Arbeit
in Schritt 3 und 6):

```powershell
# Gibt es schon eine AGENTS.md?
Test-Path "$Ziel\AGENTS.md"
# Gibt es schon .gitignore / README / docs?
Test-Path "$Ziel\.gitignore"; Test-Path "$Ziel\README.md"; Test-Path "$Ziel\docs"
# Was liegt im Root? (zur Orientierung)
Get-ChildItem $Ziel -Name
```

> **Merke dir:** Hat dein Projekt bereits `AGENTS.md`, `.gitignore`,
> `.devin/` oder `.windsurf/` → diese Dateien werden in Schritt 3/6
> **ergänzt, nicht ersetzt**. Bei inhaltlichen Konflikten zwischen
> Projekt- und Framework-Regeln: beide Varianten notieren und selbst
> (oder mit dem Orchestrator) entscheiden — nie still überschreiben.

---

## Schritt 1 — Framework-Dateien ins Projekt kopieren 🟢🟤

> 🟤 **Brownfield-Warnung:** Die `robocopy`-Befehle kopieren nur **neue**
> Ordner/Dateien. Bestehende Projekt-Ordner (`src/`, eigene `docs/`-
> Inhalte) bleiben unangetastet — **außer** du hast bereits Ordner namens
> `agent-system`, `.devin` oder `.windsurf`. Dann: erst Inhalt prüfen
> (`Get-ChildItem`), ggf. Dateien manuell zusammenführen.

Öffne **PowerShell** (Windows-Taste → `powershell` → Enter) und setze
zuerst die beiden Pfade — **eigene Pfade eintragen**:

```powershell
$Quelle = "D:\Arbeit\KI-Agenten-Framework"   # <- Schritt 0, Frage 3
$Ziel   = "D:\Projekte\mein-shop"            # <- Schritt 0, Frage 2
```

Prüfe, ob beide Pfade stimmen (muss zweimal `True` ausgeben):

```powershell
Test-Path $Quelle
Test-Path $Ziel
```

### 1a) agent-system kopieren

```powershell
robocopy "$Quelle\agent-system" "$Ziel\agent-system" /E /XD "governance-change-requests" /XF "session-status.md" "*.code-workspace"
```

> Was passiert: Der komplette `agent-system`-Ordner wird kopiert —
> **außer** der Quell-Governance-Historie (gehört nicht ins Projekt) und
> dem Runtime-Session-Status.

Dann die GCR-Ablage leer neu anlegen (nur die README, nicht die
Quell-GCRs):

```powershell
New-Item -ItemType Directory -Path "$Ziel\agent-system\governance-change-requests" -Force
Copy-Item "$Quelle\agent-system\governance-change-requests\README.md" "$Ziel\agent-system\governance-change-requests\"
```

**Mailbox-Hygiene (wichtig):** Die Mailbox-Ordner (`inbox`, `outbox`,
`archive` unter `agent-system\agents\<name>\`) dürfen **keine**
`.md`-Dateien aus dem Quell-Repo enthalten — nur `.gitkeep`. Prüfe und
räume ggf. nach:

```powershell
Get-ChildItem "$Ziel\agent-system\agents" -Recurse -Filter *.md | Where-Object { $_.FullName -match "\\(inbox|outbox|archive)\\" } | Remove-Item
```

### 1b) Skills + Workflows kopieren (Plattform beachten!)

**Wenn du Devin nutzt** (Schritt 0, Frage 4):

```powershell
New-Item -ItemType Directory -Path "$Ziel\.devin" -Force
robocopy "$Quelle\.windsurf\workflows" "$Ziel\.devin\workflows" /E
robocopy "$Quelle\.windsurf\skills"    "$Ziel\.devin\skills"    /E
```

**Wenn du Windsurf nutzt:**

```powershell
robocopy "$Quelle\.windsurf" "$Ziel\.windsurf" /E
```

**Wenn du beides nutzt:** Führe beide Blöcke aus. Die Inhalte sind
absichtlich identisch — Devin liest `.devin/`, Windsurf `.windsurf/`.

### 1c) Subagent-Profile kopieren (nur bei "ja" in Frage 5)

```powershell
robocopy "$Quelle\.agents" "$Ziel\.agents" /E
robocopy "$Quelle\.devin\agents" "$Ziel\.devin\agents" /E
```

> Bei `nein`: Überspringe diesen Schritt und trage den Opt-out später in
> der Root-`AGENTS.md` ein (Schritt 3).

### 1d) Benötigte docs kopieren

```powershell
New-Item -ItemType Directory -Path "$Ziel\docs" -Force
@("platform-compatibility.md","onboarding-greenfield.md","onboarding-brownfield.md","framework-sync.md") | ForEach-Object { Copy-Item "$Quelle\docs\$_" "$Ziel\docs\" }
New-Item -ItemType Directory -Path "$Ziel\docs\runbooks" -Force
Copy-Item "$Quelle\docs\runbooks\dev-chain-checkliste.md" "$Ziel\docs\runbooks\"
Copy-Item "$Quelle\docs\projekt-status.md" "$Ziel\docs\"
```

> Diese 6 Dateien werden von den kopierten Framework-Dateien referenziert
> — ohne sie zeigen Verweise ins Leere. `projekt-status.md` ist das
> leere PM-Report-Skeleton; `dev-chain-checkliste.md` ist die generische
> Rollout-DoD-Vorlage.

### 1e) Meta-Dateien kopieren

```powershell
Copy-Item "$Quelle\.gitattributes" "$Ziel\"            # EOL-Konventionen
# Optional aber empfohlen (Repo-Selbstcheck):
New-Item -ItemType Directory -Path "$Ziel\scripts" -Force
Copy-Item "$Quelle\scripts\validate-framework.ps1" "$Ziel\scripts\"
```

### 1f) NICHT kopieren — diese Liste darf niemals ins Zielprojekt

- `.git/`, `_archive/`, `*.code-workspace`, `README.md` des Frameworks
- `.framework-source.md` (erstellst du neu in Schritt 4)
- `framework-updates/` (Update-Pakete leben nur im Quell-Repo)
- `agent-system/governance-change-requests/*.md` (Quell-Historie)
- `docs/` außer den 6 Dateien aus 1d
- `99_FrameworkVerbesserungen/` des Quell-Repos (erstellst du neu in Schritt 5)
- Mailbox-Inhalte (`inbox/outbox/archive/*.md` — bereinigt in 1a)
- `agent-system/agents/orchestrator/session-status.md`

---

## Schritt 2 — Pfade im kopierten Framework anpassen 🟢🟤

Das Framework kennt jetzt noch die **Quell-Pfade**. Ersetze sie durch
deine Projekt-Pfade. Öffne die Dateien in einem Editor (VS Code,
Notepad) und ändere:

### 2a) `agent-system\runtime-context.md`

Ersetze in dieser Datei:

- `D:\Arbeit\KI-Agenten-Framework` → dein **Projektpfad** (Frage 2)
- `D:\Dokumente\Obsidian\KI-Agenten-Framework` → dein **Wiki-Pfad** (Frage 7; bei „keins": die Obsidian-Abschnitte mit „— kein Wiki konfiguriert —" markieren)
- `https://github.com/dobbertin/KI-Agenten-Framework` → deine **GitHub-URL** (oder Zeile löschen, falls kein GitHub)
- Abschnitt „Parent Repository Warning": Pfad auf **dein** Elternverzeichnis setzen (eine Ebene über deinem Projekt)

### 2b) `agent-system\preflight-checklist.md`

Ersetze `D:\Arbeit\KI-Agenten-Framework` → dein **Projektpfad**
(kommt in der `git -C "..."`-Zeile vor).

### 2c) `agent-system\AGENTS.md`

- Wiki-Pfad ersetzen wie in 2a
- Zeile „Ausführbare Windsurf Workflows" → bei Devin: `` `.devin/workflows/` `` schreiben

### 2d) `scripts\validate-framework.ps1` (falls mitkopiert)

Zeile 22: `$RepoRoot = "D:\Arbeit\KI-Agenten-Framework"` → dein Projektpfad.

### 2e) Reste-Check (Pflicht!)

Suche nach übrig gebliebenen Quell-Referenzen:

```powershell
Select-String -Path "$Ziel\agent-system\*","$Ziel\agent-system\agents\*\*.md","$Ziel\.devin\*\*\*.md","$Ziel\.windsurf\*\*.md","$Ziel\docs\*.md" -Pattern "KI-Agenten-Framework","Obsidian\\KI" -SimpleMatch:$false -ErrorAction SilentlyContinue | Select-Object Filename, LineNumber, Line | Format-Table -Wrap
```

Erlaubte Treffer (Whitelist): `framework-sync.md`, `onboarding-*.md`
(erwähnen die Quelle absichtlich), `runtime-context.md` im Abschnitt
„Parent Repository" sofern korrekt gesetzt. Alles andere → manuell
korrigieren.

---

## Schritt 3 — Root `AGENTS.md` (Herzstück!)

Hier unterscheiden sich Greenfield und Brownfield **stark** — wähle
DEINE Variante:

### 🟢 Variante G — Greenfield: neue `AGENTS.md` anlegen

Lege im **Projekt-Root** eine `AGENTS.md` an. Kopiere diese Vorlage und
fülle die `<PLATZHALTER>`:

```markdown
# AGENTS.md – <PROJEKTNAME>

## Zweck

Dieses Repository enthält das Projekt <PROJEKTNAME>.
Diese Root-AGENTS.md definiert globale Regeln für alle Agenten.

Das KI-Agenten-Framework wurde per Onboarding integriert. Detailregeln
liegen in `agent-system/` (Policies, Templates, Registry, Communication).

Siehe `docs/project-map.md` für die Projektstruktur.

## Arbeitsmodus: Projekt-Einsatz

Subagent-First in Devin bei Profil-Match (`run_subagent`, Inbox-First —
Regeln: `agent-system/subagent-orchestration-policy.md`); der
Multi-Chat-Workflow bleibt verbindlicher Fallback. Kommunikation läuft
über Inbox/Outbox. Framework-Verbesserungen laufen über
`99_FrameworkVerbesserungen/`.

## Sprache

Standardsprache: Deutsch. Englisch erlaubt für Dateinamen, Kommandos,
Git/GitHub-Begriffe, Slash Commands, API/Tool-Bezeichnungen.

## Menschliche Entscheidungshoheit

Der Mensch bleibt die höchste Entscheidungsinstanz. Explizite Freigabe
erforderlich für: Architektur, Scope, Security/DSGVO, neue
Abhängigkeiten, Datenmodell, Auth, Deployment, Governance-Regeln,
AGENTS.md-Änderungen, GitHub-Schreibaktionen.

## Pflicht: Agent-Aktivierung
## Pflicht: Agent-Identifikation
## Pflicht: Preflight
## Pflicht: Wissenssicherung
## Pflicht: Agentenkommunikation
## Pflicht: Session-Kontinuität
## Pflicht: Recherche und Eskalation
## Pflicht: Selbstverbesserung
## Sicherheit
## Framework-Onboarding und Sync
## Pflicht: Projekt-Struktur
## Workflows und Skills
## Abschlussregel
```

> **Wichtig:** Die Abschnitte ab „Pflicht: Agent-Aktivierung" kopierst du
> **inhaltsgleich** aus `D:\Arbeit\KI-Agenten-Framework\AGENTS.md` und
> ersetzt darin: Framework-Pfad → Projektpfad, Wiki-Pfad → dein Wiki,
> `Arbeitsmodus`-Abschnitt → den oben gezeigten „Projekt-Einsatz"-Text.
> Bei Subagent-Opt-out (Frage 5 = nein): im Arbeitsmodus-Abschnitt
> stattdessen dokumentieren: „Subagent-Modus deaktiviert (Opt-out) —
> Multi-Chat-Workflow ist verbindlich."

### 🟤 Variante B — Brownfield: bestehende `AGENTS.md` ergänzen

**Hat dein Projekt bereits eine `AGENTS.md`?** (Schritt 0.5 geprüft)

- **NEIN** → verfahre wie Variante G (oben), fertig.
- **JA** → jetzt wird **gemergt**, nicht ersetzt:

1. Öffne deine bestehende `AGENTS.md`. Lass **alles Bestehende stehen**
   — Projekt-Regeln gehen vor.
2. Hänge **ans Ende** die Framework-Sektionen an — dieselbe
   `<PLATZHALTER>`-Vorlage aus Variante G, aber **nur** die Abschnitte:
   `Arbeitsmodus`, `Menschliche Entscheidungshoheit`, alle `Pflicht:`-
   Abschnitte, `Sicherheit`, `Framework-Onboarding und Sync`,
   `WorkFlows und Skills`, `Abschlussregel` (aus der Quell-AGENTS.md
   kopiert, Pfade ersetzt).
3. **Konflikte dokumentieren statt lösen:** Widerspricht eine deiner
   Regeln einer Framework-Regel (z.B. „Sprache: Englisch" vs.
   „Standardsprache: Deutsch"), schreibe einen Kommentar-Block
   `<!-- KONFLIKT: <beschreibung> — Mensch entscheidet -->` an die
   Stelle und entscheide selbst oder frag den Orchestrator später.
4. Deine bestehenden Abschnitte (Projekt-Beschreibung, eigene Regeln,
   Build-Kommandos) bleiben **unverändert** — ergänze nur was fehlt.

> **Merkregel Brownfield:** Framework = Ergänzung, nicht Ersatz. Deine
> Projektregeln gewinnen bei Konflikt — aber dokumentiert, nicht still.

### 🟢🟤 Beide — Build/Test/Lint + Project-Map

Ergänze den **Build/Test/Lint-Block** (Frage 6; bei Brownfield nur wenn
noch nicht vorhanden):

```markdown
## Build-, Test- und Lint-Commands

```bash
# Build
<DEIN BUILD-KOMMANDO>

# Test
<DEIN TEST-KOMMANDO>

# Lint
<DEIN LINT-KOMMANDO>
```
```

Und `docs\project-map.md` anlegen (ASCII-Baum deiner Projektstruktur —
🟤 bei Brownfield den **echten** Baum aus `Get-ChildItem` ableiten,
bestehende `project-map.md` nicht überschreiben sondern ergänzen):

```powershell
"# Project Map`n`n``````n<dein-projekt>/`n├─ src/`n├─ docs/`n└─ agent-system/`n``````" | Out-File "$Ziel\docs\project-map.md" -Encoding utf8
```

---

## Schritt 4 — `.framework-source.md` anlegen 🟢🟤

Diese Datei markiert dein Projekt als Framework-Kopie (Pflicht für
spätere Syncs). Im Projekt-Root erstellen:

```powershell
@"
# Framework Source

## Quell-Framework
Pfad: D:\Arbeit\KI-Agenten-Framework

## Onboarding
Datum: $(Get-Date -Format yyyy-MM-dd)
Framework-Version: v1.0
Onboarding-Typ: <greenfield ODER brownfield — deine Antwort aus Frage 0>

## Sync
Ablageort für Verbesserungen: 99_FrameworkVerbesserungen/
Sync-Status: siehe 99_FrameworkVerbesserungen/sync-log.md

## Regel
Diese Datei ist projekt-spezifisch und wird nicht ins Quell-Framework synchronisiert.
"@ | Out-File "$Ziel\.framework-source.md" -Encoding utf8
```

---

## Schritt 5 — `99_FrameworkVerbesserungen/` anlegen 🟢🟤

```powershell
New-Item -ItemType Directory -Path "$Ziel\99_FrameworkVerbesserungen\framework-observations" -Force
"# Sync Log`n`n| Datum | Richtung | Inhalt | Status |`n|---|---|---|---|`n| $(Get-Date -Format yyyy-MM-dd) | Quelle → Projekt | Initial-Onboarding (manuell, INSTALL.md) | umgesetzt |" | Out-File "$Ziel\99_FrameworkVerbesserungen\sync-log.md" -Encoding utf8
"" | Out-File "$Ziel\99_FrameworkVerbesserungen\framework-observations\.gitkeep" -Encoding utf8
```

---

## Schritt 6 — `.gitignore`

### 🟢 Greenfield: neu anlegen

`.gitignore` im Projekt-Root neu erstellen mit:

```gitignore
# Agent runtime mailbox messages
agent-system/agents/*/inbox/*.md
agent-system/agents/*/outbox/*.md
agent-system/agents/*/archive/*.md

# Agent runtime session state
agent-system/agents/orchestrator/session-status.md

# Keep mailbox folder placeholders
!agent-system/agents/*/inbox/.gitkeep
!agent-system/agents/*/outbox/.gitkeep
!agent-system/agents/*/archive/.gitkeep

# Framework source marker is project-specific but SHOULD be committed
# (Regel in .framework-source.md beachten)
```

### 🟤 Brownfield: bestehende `.gitignore` ergänzen

1. Öffne deine bestehende `.gitignore`.
2. Hänge den Block oben **ans Ende** an.
3. **Bestehende Einträge niemals löschen oder abändern** — nur anfügen.
4. Doppelte Einträge (z.B. `.env` schon vorhanden) → Framework-Variante
   weglassen, deine behalten.

---

## Schritt 7 — Commit 🟢🟤

```powershell
cd $Ziel
git status          # Übersicht: nur neue Framework-Dateien + .gitignore?
git add .
git commit -m "chore: KI-Agenten-Framework Onboarding (INSTALL.md)"
```

> 🟤 **Brownfield-Check:** Bei `git status` dürfen **keine** Dateien als
> *modified* erscheinen, die zu deinem Projekt gehören (Ausnahme:
> `.gitignore` und `AGENTS.md`, die du bewusst ergänzt hast) — sonst wurde
> etwas überschrieben: Abbruch, `git restore` auf die betroffene Datei,
> Schritt wiederholen.

---

## Schritt 8 — Erster Test (So funktioniert das Framework) 🟢🟤

1. Öffne das **Projekt** in Devin/Windsurf (nicht das Framework!).
2. Starte eine neue Chat-Session im Projekt-Root.
3. Tippe als erste Nachricht:

   ```
   Lies die AGENTS.md und melde dich als Orchestrator. Lies dann
   agent-system/agents/orchestrator/session-status.md — sie existiert
   noch nicht, also lege sie an. Danach: Erstelle einen ersten
   Handoff-Prompt für den Documentation Agent: Er soll
   docs/project-map.md prüfen und vervollständigen.
   ```

4. Der Orchestrator sollte antworten mit: `[Orchestrator] ...` und dir
   einen Handoff-Prompt geben (Multi-Chat) oder direkt einen Subagenten
   starten (Devin).
5. Funktioniert das → **Installation erfolgreich.** 🎉

---

## Verifikations-Checkliste (abarbeiten!)

### 🟢🟤 Für beide

- [ ] `agent-system/` existiert im Projekt, inkl. 21 Rollen-AGENTS.md + Mailboxen (inbox/outbox/archive + .gitkeep; 22 Ordner inkl. `explore`-Kompatibilitätsmailbox)
- [ ] Mailboxen enthalten **keine** .md-Dateien aus dem Quell-Repo
- [ ] `.devin/` (bzw. `.windsurf/`) enthält `workflows/` + `skills/` + `agents/`
- [ ] `docs/` enthält die 6 Framework-Docs + `project-map.md`
- [ ] Root-`AGENTS.md` existiert mit deinen Projektangaben + Build/Test/Lint
- [ ] `.framework-source.md` im Root (wird committed, trotz ähnlichem .gitignore-Muster des Quell-Repos!)
- [ ] `99_FrameworkVerbesserungen/` mit `sync-log.md` + `framework-observations/`
- [ ] Reste-Check (Schritt 2e): keine falschen Quell-Pfade
- [ ] `scripts\validate-framework.ps1` läuft (0 Errors)
- [ ] Erster Orchestrator-Test (Schritt 8) erfolgreich
- [ ] Commit erstellt, `git status` sauber

### 🟤 Zusätzlich bei Brownfield

- [ ] Bestehende `AGENTS.md`-Regeln erhalten + Konflikte dokumentiert (kein stilles Überschreiben)
- [ ] Bestehende `.gitignore`-Einträge erhalten, Mailbox-Block nur angehängt
- [ ] Bestehende `README.md` unverändert
- [ ] `git status` zeigt **keine** modified-Dateien außer `.gitignore`/`AGENTS.md`
- [ ] Bestehende `docs/`-Inhalte erhalten, `project-map.md` ergänzt statt ersetzt

---

## Häufige Fehler (und wie du sie fixst)

| Fehler | Symptom | Fix |
|--------|---------|-----|
| `agent-system` komplett geklont | Quell-GCRs im Projekt | `governance-change-requests\*.md` löschen, README behalten |
| Mailbox-Müll mitkopiert | fremde Nachrichten in inbox/outbox | Schritt 1a `Remove-Item`-Befehl ausführen |
| `.windsurf` statt `.devin` unter Devin | Skills/Workflows unsichtbar | Ordner umbenennen/inhaltlich verschieben |
| Quell-Pfade vergessen | Agent arbeitet im falschen Repo | Schritt 2e-Grep ausführen, Pfade korrigieren |
| `.framework-source.md` nicht committed | Sync-Status verloren | `git add -f .framework-source.md` |
| Bestehende Dateien überschrieben | `git status` zeigt modified | `git restore <datei>`, Merge manuell nachziehen |

---

## Was passiert danach?

- Der **Orchestrator** (immer aktiv über Root-AGENTS.md) koordiniert
  Agenten. Du sagst ihm Aufgaben, er verteilt sie.
- Framework-Updates kommen später als Pakete (`framework-updates/`) —
  der **Update Agent** wendet sie an (`docs/framework-sync.md`).
- Verbesserungen, die du im Projekt findest, dokumentierst du in
  `99_FrameworkVerbesserungen/framework-observations/` — sie fließen
  beim Sync-Back ins Quell-Framework.
- Fragen? `docs/platform-compatibility.md` (Plattform-Unterschiede) oder
  im Quell-Framework den Orchestrator fragen.

---

*Erstellt 2026-10-27 aus OWS-Live-Erfahrung. Feedback →
`99_FrameworkVerbesserungen/framework-observations/` des Quell-Repos.*
