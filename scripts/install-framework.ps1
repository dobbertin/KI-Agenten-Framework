<#
.SYNOPSIS
  Installiert das KI-Agenten-Framework in ein Zielprojekt (Greenfield oder Brownfield).

.DESCRIPTION
  Fuehrt interaktiv durch die komplette Installation:
  Kopiert agent-system/ (ohne Quell-GCRs + Mailbox-Runtime), Skills+Workflows
  (Plattform-Verzeichnis), Subagent-Profile, benoetigte docs, Meta-Dateien;
  substituiert Pfade; legt .framework-source.md + 99_FrameworkVerbesserungen/ an;
  ergaenzt .gitignore; generiert/ergaenzt Root-AGENTS.md; verifiziert das Ergebnis.

  Der Mensch fuehrt aus, das Skript arbeitet — umgekehrtes Prinzip der
  Copy-and-Paste-Anleitung, aber mit denselben Regeln (INSTALL.md).

.EXAMPLE
  .\scripts\install-framework.ps1
  # -> fragt alle Werte interaktiv ab

.EXAMPLE
  .\scripts\install-framework.ps1 -Target "D:\Projekte\mein-shop" -Type brownfield -Platform devin

.NOTES
  PowerShell 5.1+. Keine externen Abhaengigkeiten.
  -DryRun zeigt nur an, was passieren wuerde.
#>

[CmdletBinding(SupportsShouldProcess)]
param(
  [string]$Source = "D:\Arbeit\KI-Agenten-Framework",
  [string]$Target,
  [string]$ProjectName,
  [ValidateSet("greenfield","brownfield")][string]$Type,
  [ValidateSet("devin","windsurf","both")][string]$Platform,
  [Nullable[bool]]$Subagents = $null,
  [string]$WikiPath,
  [string]$GitHubUrl,
  [string]$BuildCmd,
  [string]$TestCmd,
  [string]$LintCmd,
  [switch]$DryRun
)

$ErrorActionPreference = "Stop"
$script:changes = [System.Collections.Generic.List[string]]::new()
$script:warnings = [System.Collections.Generic.List[string]]::new()

function Step($msg) { Write-Host "`n=== $msg ===" -ForegroundColor Cyan }
function Info($msg) { Write-Host "  $msg" -ForegroundColor Gray }
function Done($msg) { Write-Host "  [OK] $msg" -ForegroundColor Green }
function Warn($msg) { Write-Host "  [!] $msg" -ForegroundColor Yellow; $script:warnings.Add($msg) }
function Ask($prompt, $default) {
  $a = Read-Host "$prompt$(if($default){" [$default]"})"
  if ([string]::IsNullOrWhiteSpace($a)) { return $default } else { return $a }
}
function Ask-YN($prompt, $defaultYes = $true) {
  $hint = if ($defaultYes) { "J/n" } else { "j/N" }
  $a = Read-Host "$prompt [$hint]"
  if ([string]::IsNullOrWhiteSpace($a)) { return $defaultYes }
  return $a -match '^[jJyY]'
}

# ---------- Schritt 0: Abfragen ----------

Step "Schritt 0: Fragen (8 Stueck — Enter = [Default])"

if (-not $Target) { $Target = Ask "Projektpfad (wohin installieren?)" }
if (-not $ProjectName) { $ProjectName = Ask "Projektname" (Split-Path $Target -Leaf) }
if (-not $Type) {
  $t = Ask "Greenfield (neu/leer) oder Brownfield (bestehend)? [g/b]" "b"
  $Type = if ($t -match '^g') { "greenfield" } else { "brownfield" }
}
if (-not $Platform) {
  $p = Ask "Plattform: devin / windsurf / beides" "devin"
  $Platform = if ($p -match '^b') { "both" } elseif ($p -match '^w') { "windsurf" } else { "devin" }
}
if ($null -eq $Subagents) {
  $Subagents = Ask-YN "Devin-Subagents aktivieren? (empfohlen)" $true
}
if (-not $WikiPath) { $WikiPath = Ask "Obsidian-Wiki-Pfad (oder 'keins')" "keins" }
if (-not $GitHubUrl) { $GitHubUrl = Ask "GitHub-URL (oder 'keins')" "keins" }
if (-not $BuildCmd) { $BuildCmd = Ask "Build-Kommando (oder 'todo')" "todo" }
if (-not $TestCmd)  { $TestCmd  = Ask "Test-Kommando (oder 'todo')" "todo" }
if (-not $LintCmd)  { $LintCmd  = Ask "Lint-Kommando (oder 'todo')" "todo" }

Info "Ziel: $Target | Typ: $Type | Plattform: $Platform | Subagents: $Subagents"
if ($DryRun) { Info "DRY-RUN — es wird nichts geschrieben" }

# ---------- Validierung ----------

Step "Validierung"
if (-not (Test-Path "$Source\agent-system\AGENTS.md")) { throw "Quell-Framework nicht gefunden: $Source" }
Done "Quell-Framework: $Source"
if (-not (Test-Path $Target)) {
  if ($Type -eq "brownfield") { Warn "Zielpfad existiert nicht — Brownfield erwartet Bestandsprojekt!" }
  if ($DryRun) { Info "Dry-Run: wuerde Zielordner anlegen: $Target" }
  else { New-Item -ItemType Directory -Path $Target -Force | Out-Null; Done "Zielordner angelegt: $Target" }
} else { Done "Zielordner existiert: $Target" }

foreach ($existing in @("agent-system",".devin",".windsurf",".agents")) {
  if (Test-Path "$Target\$existing") { Warn "Ordner '$existing' existiert bereits im Ziel — gleichnamige Dateien werden ueberschrieben (kein Merge)!" }
}
if (Test-Path "$Target\.framework-source.md") {
  Warn ".framework-source.md vorhanden — Framework ist bereits installiert! Fuer Updates ist der framework-updates/-Weg (Update Agent) vorgesehen, nicht Neu-Installation."
}
if (Test-Path "$Target\.git") {
  $dirty = @(git -C $Target status --porcelain 2>$null)
  if ($dirty.Count -gt 0) { Warn "Git Working Tree unsauber ($($dirty.Count) Eintraege) — Empfehlung: vorher committen oder stashen" }
  else { Done "Git-Repository vorhanden und sauber" }
} elseif ($Type -eq "greenfield") {
  if (-not $DryRun) { git -C $Target init --quiet | Out-Null; Done "git init ausgefuehrt (Greenfield)" }
  else { Info "Dry-Run: wuerde 'git init' ausfuehren" }
} else {
  Warn "Kein Git-Repository im Ziel — 'git init' manuell nachholen"
}

$doIt = -not $DryRun
# HINWEIS: Name darf nicht "Copy" sein — "Copy" ist ein Alias fuer
# Copy-Item und Aliase schlagen Funktionsnamen (die Funktion wuerde nie
# aufgerufen, der Ordner-Anlege-Schritt entfaellt).
function CopyFile($src,$dst) {
  if ($doIt) {
    New-Item -ItemType Directory -Path (Split-Path $dst -Parent) -Force | Out-Null
    Copy-Item $src $dst -Force
  }
  $script:changes.Add("copy  $src -> $dst")
}
function Write-File($path,$content) {
  if ($doIt) {
    New-Item -ItemType Directory -Path (Split-Path $path -Parent) -Force | Out-Null
    [IO.File]::WriteAllText($path, $content, [Text.UTF8Encoding]::new($false))
  }
  $script:changes.Add("write $path")
}
function Robo($src,$dst,$extra) {
  if ($doIt) {
    $null = robocopy $src $dst /E /NFL /NDL /NJH /NJS /NP @extra
    if ($LASTEXITCODE -gt 7) { throw "robocopy fehlgeschlagen: $src (exit $LASTEXITCODE)" }
  }
  $script:changes.Add("robocopy $src -> $dst $extra")
}

# ---------- Schritt 1: Kopieren ----------

Step "Schritt 1: Framework-Dateien kopieren"

Robo "$Source\agent-system" "$Target\agent-system" @("/XD","governance-change-requests","/XF","session-status.md")
CopyFile "$Source\agent-system\governance-change-requests\README.md" "$Target\agent-system\governance-change-requests\README.md"
Done "agent-system/ (ohne Quell-GCRs + session-status)"

# Mailbox-Hygiene: nur .gitkeep behalten
$mboxFiles = @(Get-ChildItem "$Target\agent-system\agents" -Recurse -Filter *.md -ErrorAction SilentlyContinue |
  Where-Object { $_.FullName -match "\\(inbox|outbox|archive)\\" })
if ($mboxFiles.Count -gt 0) {
  Warn "$($mboxFiles.Count) Mailbox-Dateien gefunden (Quell-Runtime oder Bestand) — werden entfernt"
  if ($doIt) { $mboxFiles | Remove-Item -Force }
}
Done "Mailboxen bereinigt (nur .gitkeep)"

if ($Platform -in @("devin","both")) {
  Robo "$Source\.windsurf\workflows" "$Target\.devin\workflows" @()
  Robo "$Source\.windsurf\skills"    "$Target\.devin\skills"    @()
  Done ".devin/workflows + .devin/skills"
}
if ($Platform -in @("windsurf","both")) {
  Robo "$Source\.windsurf" "$Target\.windsurf" @()
  Done ".windsurf/"
}
if ($Subagents) {
  Robo "$Source\.agents" "$Target\.agents" @()
  Robo "$Source\.devin\agents" "$Target\.devin\agents" @()
  Done ".agents/ + .devin/agents/ (8 Profil-Paare)"
}

foreach ($d in @("platform-compatibility.md","onboarding-greenfield.md","onboarding-brownfield.md","framework-sync.md")) {
  CopyFile "$Source\docs\$d" "$Target\docs\$d"
}
Done "docs/ (4 Framework-Dateien)"
CopyFile "$Source\.gitattributes" "$Target\.gitattributes"
CopyFile "$Source\scripts\validate-framework.ps1" "$Target\scripts\validate-framework.ps1"
Done ".gitattributes + scripts/"

# ---------- Schritt 2: Pfad-Substitution ----------

Step "Schritt 2: Pfade anpassen"
$substitutions = @{
  [regex]::Escape($Source) = $Target
}

function Substitute($file, [hashtable]$extra = @{}) {
  if (-not (Test-Path $file)) { return }
  $c = [IO.File]::ReadAllText($file)
  foreach ($k in $extra.Keys + $substitutions.Keys) { $c = [regex]::Replace($c, $k, $extra[$k] + $substitutions[$k]) }
  if ($WikiPath -ne "keins") { $c = $c -replace [regex]::Escape("D:\Dokumente\Obsidian\KI-Agenten-Framework"), $WikiPath }
  if ($GitHubUrl -ne "keins") { $c = $c -replace [regex]::Escape("https://github.com/dobbertin/KI-Agenten-Framework"), $GitHubUrl }
  Write-File $file $c
}

Substitute "$Target\agent-system\runtime-context.md"
Substitute "$Target\agent-system\preflight-checklist.md"
Substitute "$Target\scripts\validate-framework.ps1"
if ($Platform -eq "devin") {
  Substitute "$Target\agent-system\AGENTS.md" @{ [regex]::Escape(".windsurf/workflows/") = ".devin/workflows/" }
} else {
  Substitute "$Target\agent-system\AGENTS.md"
}
# Flaechendeckend: alle uebrigen Framework-Dateien (Agenten-Bibliothek,
# Subagent-Profile, Workflows, Skills). Ausnahmen:
# - docs/ (Onboarding-Doku referenziert Quell-Framework absichtlich)
# - 99_FrameworkVerbesserungen/ + .framework-source.md (projekt-spezifisch)
# - Root-AGENTS.md (wird in Schritt 3 separat erzeugt/substituiert)
$alreadyDone = @("$Target\agent-system\runtime-context.md","$Target\agent-system\preflight-checklist.md","$Target\agent-system\AGENTS.md")
Get-ChildItem $Target -Recurse -Filter *.md -ErrorAction SilentlyContinue |
  Where-Object {
    $_.FullName -notlike "$Target\docs\*" -and
    $_.FullName -notlike "$Target\99_FrameworkVerbesserungen\*" -and
    $_.FullName -notin ($alreadyDone + "$Target\.framework-source.md" + "$Target\AGENTS.md")
  } | ForEach-Object { Substitute $_.FullName }
Done "runtime-context, preflight, agent-system/AGENTS.md, validate-script + alle Agenten/Profile/Workflows"

# ---------- Schritt 3: Root AGENTS.md ----------

Step "Schritt 3: Root AGENTS.md"

$modeBlock = @"
## Arbeitsmodus: Projekt-Einsatz

Subagent-First in Devin bei Profil-Match (``run_subagent``, Inbox-First — Regeln: ``agent-system/subagent-orchestration-policy.md``); der Multi-Chat-Workflow bleibt verbindlicher Fallback. Kommunikation läuft über Inbox/Outbox. Framework-Verbesserungen laufen über ``99_FrameworkVerbesserungen/``.
"@
if (-not $Subagents) {
  $modeBlock = $modeBlock -replace "Subagent-First in Devin bei Profil-Match \(``run_subagent``, Inbox-First — Regeln: ``agent-system/subagent-orchestration-policy.md``\); der Multi-Chat-Workflow bleibt verbindlicher Fallback\.", "Subagent-Modus deaktiviert (Opt-out) — Multi-Chat-Workflow ist verbindlich."
}

$header = @"
# AGENTS.md – $ProjectName

## Zweck

Dieses Repository enthält das Projekt $ProjectName.
Diese Root-AGENTS.md definiert globale Regeln für alle Agenten.

Das KI-Agenten-Framework wurde per Onboarding integriert. Detailregeln liegen in ``agent-system/`` (Policies, Templates, Registry, Communication).

Siehe ``docs/project-map.md`` für die Projektstruktur.

$modeBlock

## Build-, Test- und Lint-Commands

``````bash
# Build
$BuildCmd

# Test
$TestCmd

# Lint
$LintCmd
``````

"@

# Pflicht-Abschnitte aus Quell-AGENTS.md extrahieren (ab "## Pflicht: Agent-Aktivierung")
$srcAgents = [IO.File]::ReadAllText("$Source\AGENTS.md")
$idx = $srcAgents.IndexOf("## Pflicht: Agent-Aktivierung")
$rest = $srcAgents.Substring($idx)
# Pfade in den Pflicht-Blöcken ersetzen
$rest = $rest -replace [regex]::Escape($Source), $Target
if ($WikiPath -ne "keins") { $rest = $rest -replace [regex]::Escape("D:\Dokumente\Obsidian\KI-Agenten-Framework"), $WikiPath }
# Arbeitsmodus-Beschreibung der Quelle entfernen falls im Rest-Bereich (sollte nicht vorkommen)

$targetAgents = "$Target\AGENTS.md"
$agentsExisted = Test-Path $targetAgents
if ($agentsExisted) {
  # Brownfield-Merge: bestehende Datei behalten, Ergänzungsdatei schreiben
  Write-File "$Target\AGENTS.framework-addition.md" ($header + "`n" + $rest)
  Warn "AGENTS.md existiert bereits — Ergaenzung in 'AGENTS.framework-addition.md' geschrieben. Merge erfolgt durch ersten Orchestrator + Governance Agent (docs/first-orchestrator-prompt.md, T-INIT-001)."
} else {
  Write-File $targetAgents ($header + "`n" + $rest)
  Done "Root AGENTS.md erstellt"
}

# ---------- Schritt 4: Marker + Ablageort ----------

Step "Schritt 4: .framework-source.md + 99_FrameworkVerbesserungen/"

$today = Get-Date -Format "yyyy-MM-dd"
Write-File "$Target\.framework-source.md" @"
# Framework Source

## Quell-Framework
Pfad: $Source

## Onboarding
Datum: $today
Framework-Version: v1.0
Onboarding-Typ: $Type

## Sync
Ablageort für Verbesserungen: 99_FrameworkVerbesserungen/
Sync-Status: siehe 99_FrameworkVerbesserungen/sync-log.md

## Regel
Diese Datei ist projekt-spezifisch und wird nicht ins Quell-Framework synchronisiert.
"@

Write-File "$Target\99_FrameworkVerbesserungen\sync-log.md" @"
# Sync Log

| Datum | Richtung | Inhalt | Status |
|---|---|---|---|
| $today | Quelle -> Projekt | Initial-Onboarding (install-framework.ps1) | umgesetzt |
"@
if ($doIt) {
  New-Item -ItemType Directory -Path "$Target\99_FrameworkVerbesserungen\framework-observations" -Force | Out-Null
  "" | Out-File "$Target\99_FrameworkVerbesserungen\framework-observations\.gitkeep"
}
Done "Marker + Ablageort"

# ---------- Schritt 5: .gitignore ----------

Step "Schritt 5: .gitignore"

$ignoreBlock = @"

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
"@

$gitignore = "$Target\.gitignore"
if (Test-Path $gitignore) {
  $existing = [IO.File]::ReadAllText($gitignore)
  if ($existing -notmatch "agent-system/agents/\*/inbox") {
    Write-File $gitignore ($existing.TrimEnd() + "`n" + $ignoreBlock)
    Done ".gitignore ergänzt (Mailbox-Blöcke angehängt)"
  } else { Info ".gitignore: Mailbox-Blöcke bereits vorhanden" }
} else {
  Write-File $gitignore ($ignoreBlock.TrimStart() + "`n")
  Done ".gitignore erstellt"
}

# ---------- Schritt 6: docs/project-map.md ----------

Step "Schritt 6: docs/project-map.md"
if (-not (Test-Path "$Target\docs\project-map.md")) {
  $tree = (Get-ChildItem $Target -Directory -ErrorAction SilentlyContinue | ForEach-Object { "├─ $($_.Name)/" }) -join "`n"
  Write-File "$Target\docs\project-map.md" "# Project Map`n`n```````n$ProjectName/`n$tree`n```````n"
  Done "project-map.md erstellt"
} else { Info "project-map.md existiert bereits — nicht überschrieben" }

# ---------- Schritt 6.5: Erster Orchestrator-Prompt ----------

Step "Schritt 6.5: Erster Orchestrator-Prompt (docs/first-orchestrator-prompt.md)"

$wikiDisplay = if ($WikiPath -ne "keins") { $WikiPath } else { "keins konfiguriert (kann spaeter nachgeruestet werden)" }
$typeLabel   = if ($Type -eq "greenfield") { "neues Projekt" } else { "Bestandsprojekt" }
$mergeNote   = if ($agentsExisted) { " + AGENTS.framework-addition.md (Merge ausstehend — siehe T-INIT-001)" } else { "" }
$mergeStep   = if ($agentsExisted) { "`n4. Starte T-INIT-001 (AGENTS.md-Merge mit Governance) — Details siehe unten" } else { "" }

$mergeTask = ""
if ($agentsExisted) {
$mergeTask = @"

## Erster Task (verbindlich): T-INIT-001 — AGENTS.md-Merge mit Governance

**Kontext:** Die bestehende ``AGENTS.md`` wurde beim Onboarding NICHT ueberschrieben. Die Framework-Pflichtregeln liegen in ``AGENTS.framework-addition.md``. Bis zum Merge gelten beide Dateien nebeneinander — bei Konflikten entscheidet der Mensch.

**Vorgehen:**

1. Beide Dateien lesen; Projekt-Regeln vs. Framework-Pflichten abgleichen; Konflikte und Redundanzen listen
2. Merge-Entwurf erstellen: konsolidierte Root-``AGENTS.md`` (Projekt-Zweck + Build/Test/Lint behalten, Framework-Pflichten integriert, Konflikt-Aufloesung dokumentiert)
3. ``GovernanceReviewRequest`` mit Merge-Entwurf + Konfliktliste an ``agent-system/agents/governance/inbox/`` legen (Message-ID nach ``agent-system/message-template.md``). AGENTS.md-Aenderung ist governance-relevant — kein Solo-Merge ohne Review.
4. Nach Governance-Urteil + Mensch-Freigabe: finale ``AGENTS.md`` schreiben, ``AGENTS.framework-addition.md`` entfernen
5. Ergebnis in ``session-status.md`` dokumentieren

Task-Klasse: governance-aenderung (Ketten-Matrix ``agent-system/agent-workflow-chains.md`` beachten).
"@
}

$firstPrompt = @"
Du bist der Orchestrator Agent des $ProjectName.

Lese vor Beginn:
- agent-system/agents/orchestrator/AGENTS.md
- agent-system/runtime-context.md
- agent-system/preflight-checklist.md

Standardsprache: Deutsch. Jede Rueckmeldung beginnt mit [Orchestrator].

## Projekt

$ProjectName — $typeLabel mit integriertem KI-Agenten-Framework
Repository: $Target
Wiki: $wikiDisplay
Git: git -C "$Target" ...
Branch: mit ``git -C "$Target" branch --show-current`` pruefen

## Aktueller Stand

Framework-Onboarding frisch abgeschlossen via install-framework.ps1 ($Type, $today).
Installiert: agent-system/ (Policies, Agenten-Bibliothek, leere Mailboxen), Plattform-Ordner, Subagent-Profile, docs/, 99_FrameworkVerbesserungen/, Root-AGENTS.md$mergeNote.
``session-status.md`` existiert noch nicht — bei Erststart initial anlegen.
Selbstpruefung moeglich: ``powershell scripts/validate-framework.ps1``
$mergeTask
## Erste Aktion

1. ``agent-system/agents/orchestrator/session-status.md`` initial anlegen (Onboarding-Stand eintragen)
2. Orchestrator-Inbox pruefen (leer erwartet)
3. Informiere User ueber den Stand$mergeStep

Bestaetige sofort: "[Orchestrator] Neue Session gestartet — session-status gelesen/angelegt, Inbox geprueft"

## Regeln

- Agent-Identifikation bei jeder Rueckmeldung: [Orchestrator]
- Git: git -C "$Target" ...
- Keine GitHub-Schreibaktionen ohne Freigabe
- Keine Commits ohne Freigabe
- Orchestrator ist Single Point of Contact fuer operative Kommunikation
- session-status.md bei jeder Statusaenderung aktualisieren
- Bei jedem weiteren Agent-Handoff: neuen Orchestrator-Session-Handoff generieren (agent-system/orchestrator-session-handoff-template.md)
- Handoff-Prompts: Form-Auswahl-Regel + Selbstcheck aus agent-system/handoff-prompt-template.md beachten
"@

Write-File "$Target\docs\first-orchestrator-prompt.md" ($firstPrompt.TrimEnd() + "`n")
Done "docs/first-orchestrator-prompt.md erstellt$(if($agentsExisted){' — inkl. T-INIT-001 AGENTS.md-Merge-Task'})"

# ---------- Schritt 7: Verifikation ----------

Step "Schritt 7: Verifikation"
if ($doIt) {
  $scanFiles = Get-ChildItem $Target -Recurse -Filter *.md -ErrorAction SilentlyContinue |
    Where-Object {
      $_.FullName -notlike "$Target\docs\*" -and
      $_.FullName -notlike "$Target\99_FrameworkVerbesserungen\*" -and
      $_.FullName -ne "$Target\.framework-source.md"
    }
  $leftovers = $scanFiles | Select-String -Pattern ([regex]::Escape($Source)) -ErrorAction SilentlyContinue
  if ($leftovers) {
    Warn "$($leftovers.Count) Quell-Pfad-Referenzen übrig — manuell prüfen:"
    $leftovers | Select-Object -First 10 | ForEach-Object { Info "  $($_.Filename):$($_.LineNumber) $($_.Line.Trim())" }
  } else { Done "Keine Quell-Pfad-Reste" }

  $mailboxJunk = Get-ChildItem "$Target\agent-system\agents" -Recurse -Filter *.md -ErrorAction SilentlyContinue | Where-Object { $_.FullName -match "\\(inbox|outbox|archive)\\" }
  if ($mailboxJunk) { Warn "$($mailboxJunk.Count) Mailbox-Dateien übrig!" } else { Done "Mailboxen sauber" }

  $gcrJunk = Get-ChildItem "$Target\agent-system\governance-change-requests" -Filter "GCR-*.md" -ErrorAction SilentlyContinue
  if ($gcrJunk) { Warn "$($gcrJunk.Count) Quell-GCRs mitkopiert — löschen!" } else { Done "Keine Quell-GCRs" }
} else {
  Info "(Dry-Run — Verifikation übersprungen)"
}

# ---------- Zusammenfassung ----------

Step "FERTIG — Zusammenfassung"
$script:changes | ForEach-Object { Info "  $_" }
if ($script:warnings.Count) {
  Write-Host "`nWARNUNGEN ($($script:warnings.Count)):" -ForegroundColor Yellow
  $script:warnings | ForEach-Object { Write-Host "  - $_" -ForegroundColor Yellow }
}
Write-Host @"

NÄCHSTE SCHRITTE (manuell):
  1. $(if($agentsExisted){'AGENTS.md-Merge NICHT manuell — der erste Orchestrator macht das mit Governance (siehe Punkt 3)'}else{'Root AGENTS.md prüfen (Projektname, Pfade, Build/Test/Lint)'})
  2. cd "$Target" ; git status ; git add . ; git commit -m "chore: KI-Agenten-Framework Onboarding"
  3. Ersten Orchestrator starten: Projekt in Devin/Windsurf öffnen → Inhalt von docs/first-orchestrator-prompt.md als erste Chat-Nachricht einfügen
Details: INSTALL.md im Quell-Framework.
"@
