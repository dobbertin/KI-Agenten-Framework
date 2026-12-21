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

.EXAMPLE
  .\scripts\install-framework.ps1 -Repair
  # Repariert eingebettete Pfade, wenn die Framework-Kopie umgezogen ist
  # (Repo-Root aus Skriptpfad; alternativ -Target <pfad>)

.NOTES
  PowerShell 5.1+. Keine externen Abhaengigkeiten.
  -DryRun zeigt nur an, was passieren wuerde.
  -Repair: fuer umgezogene/synchronisierte Kopien (z.B. andere Maschine,
  dsh-Workspace) — liest den eingebetteten Pfad aus runtime-context.md
  und substituiert ihn auf den aktuellen Standort.
#>

[CmdletBinding(SupportsShouldProcess)]
param(
  [string]$Source = $(if ($PSScriptRoot) { Split-Path $PSScriptRoot -Parent } else { "D:\Arbeit\KI-Agenten-Framework" }),
  [string]$Target,
  [string]$ProjectName,
  [ValidateSet("greenfield","brownfield")][string]$Type,
  [ValidateSet("devin","windsurf","both","copilot","cline","claude","generic","dsh","zcode")][string]$Platform,
  [Nullable[bool]]$Subagents = $null,
  [string]$WikiPath,
  [string]$GitHubUrl,
  [string]$BuildCmd,
  [string]$TestCmd,
  [string]$LintCmd,
  [switch]$DryRun,
  [switch]$Repair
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

# ---------- Repair-Modus: Pfade einer bestehenden Kopie reparieren ----------
# Anwendungsfall: Framework-Kopie liegt an neuem Standort (z.B. OneDrive-Sync,
# dsh-Workspace, andere Maschine) — eingebettete Pfade zeigen noch auf den
# alten Ort. Repo-Root wird aus dem Skriptpfad abgeleitet (Skript liegt in
# <repo>\scripts\), alternativ via -Target.

if ($Repair) {
  if (-not $Target) { $Target = (Split-Path $PSScriptRoot -Parent) }
  Step "REPAIR-Modus — Pfade reparieren in: $Target"

  if (-not (Test-Path "$Target\agent-system\runtime-context.md")) {
    throw "Kein Framework-Repo gefunden unter $Target (runtime-context.md fehlt)"
  }
  $rc = [IO.File]::ReadAllText("$Target\agent-system\runtime-context.md")
  $m = [regex]::Match($rc, '`([A-Za-z]:[\\/][^`\r\n]+?)`')
  if (-not $m.Success) { throw "Konnte eingebetteten Repo-Pfad in runtime-context.md nicht finden" }
  $oldPath = $m.Groups[1].Value
  Info "Eingebetteter Pfad: $oldPath  ->  neuer Standort: $Target"
  if ($oldPath -eq $Target) { Done "Pfade bereits korrekt — nichts zu tun"; exit 0 }

  $escOld = [regex]::Escape($oldPath)
  $oldSlash = $oldPath -replace '\\','/'
  $escOldSlash = [regex]::Escape($oldSlash)
  $newSlash = $Target -replace '\\','/'
  $repaired = 0
  Get-ChildItem $Target -Recurse -File -Include *.md,*.ps1 -ErrorAction SilentlyContinue |
    Where-Object { $_.FullName -notmatch '\\.git\\' -and $_.FullName -notmatch '\\node_modules\\' } |
    ForEach-Object {
      $c = [IO.File]::ReadAllText($_.FullName)
      $n = $c -replace $escOld, $Target
      $n = $n -replace $escOldSlash, $newSlash
      if ($n -ne $c) {
        if (-not $DryRun) { [IO.File]::WriteAllText($_.FullName, $n, [Text.UTF8Encoding]::new($false)) }
        $script:changes.Add("repair $($_.FullName.Replace("$Target\",''))")
        $repaired++
      }
    }
  Done "$repaired Datei(en) repariert$(if($DryRun){' (Dry-Run — nichts geschrieben)'})"
  Write-Host "`nHinweis: runtime-context.md/praktische Pfade zeigen jetzt auf $Target." -ForegroundColor Green
  exit 0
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
  $p = Ask "Plattform: devin / windsurf / zcode / copilot / cline / claude / dsh / generic / beides" "devin"
  $Platform = switch -Regex ($p) {
    '^b'    { "both"; break }
    '^w'    { "windsurf"; break }
    '^z'    { "zcode"; break }
    '^cop'  { "copilot"; break }
    '^clau' { "claude"; break }
    '^cli'  { "cline"; break }
    '^g'    { "generic"; break }
    '^dsh|^deep' { "dsh"; break }
    '^d'    { "devin"; break }
    default { Warn "Plattform '$p' unbekannt — verwende 'devin'"; "devin" }
  }
}
if ($null -eq $Subagents) {
  $Subagents = Ask-YN "Agenten-Profile installieren? (empfohlen — als Subagents, Custom Agents oder Referenz je nach Harness)" $true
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
if ($Subagents -and $Platform -notin @("devin","both","zcode")) {
  Info "Profile werden als Referenz/Custom Agents gelegt — Subagent-Spawn-Mechanismus ist harness-abhaengig (T-INIT-002 verifiziert)"
}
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
# --- Andere Harnesses: Skills/Workflows in native Verzeichnisse ---
if ($Platform -eq "copilot") {
  Robo "$Source\.windsurf\skills" "$Target\.agents\skills" @()
  if ($doIt) {
    New-Item -ItemType Directory -Path "$Target\.github\prompts" -Force | Out-Null
    Get-ChildItem "$Source\.windsurf\workflows" -Filter *.md | ForEach-Object {
      Copy-Item $_.FullName "$Target\.github\prompts\$($_.BaseName).prompt.md" -Force
    }
  }
  $script:changes.Add("workflows -> $Target\.github\prompts\*.prompt.md")
  Done ".agents/skills + .github/prompts/*.prompt.md (Prompt Files)"
}
if ($Platform -eq "cline") {
  Robo "$Source\.windsurf\skills"    "$Target\.cline\skills"    @()
  Robo "$Source\.windsurf\workflows" "$Target\.cline\workflows" @()
  Done ".cline/skills + .cline/workflows"
}
if ($Platform -eq "claude") {
  Robo "$Source\.windsurf\skills"    "$Target\.claude\skills"    @()
  Robo "$Source\.windsurf\workflows" "$Target\.claude\commands"  @()
  Done ".claude/skills + .claude/commands (Slash Commands)"
}
if ($Platform -eq "generic") {
  Robo "$Source\.windsurf\skills"    "$Target\.agents\skills"       @()
  Robo "$Source\.windsurf\workflows" "$Target\.windsurf\workflows"  @()
  Done ".agents/skills + .windsurf/workflows (kanonische Referenz — Harness-Mapping via T-INIT-002)"
}
if ($Platform -eq "zcode") {
  # ZCode: .zcode/ = native Ablage (agents/skills/commands) — Hot-Reload, AGENTS.md nativ
  Robo "$Source\.zcode"              "$Target\.zcode"              @()
  Robo "$Source\.agents"             "$Target\.agents"             @()
  Done ".zcode/ (agents+skills+commands) + .agents/agents (kanonische Profile)"
}
if ($Platform -eq "dsh") {
  # .dsh/skills = dsh-skill-filesystem Prio-100-Root (verifiziert via Live-Test);
  # .agents/skills = Prio-200-Fallback + Cross-Harness
  Robo "$Source\.windsurf\skills"    "$Target\.dsh\skills"          @()
  Robo "$Source\.windsurf\workflows" "$Target\.windsurf\workflows"  @()
  Done ".dsh/skills (Prio 100) + .windsurf/workflows (Paste-Referenz)"
}
if ($Subagents -and $Platform -ne "zcode") {
  Robo "$Source\.agents" "$Target\.agents" @()
  $profileMirror = switch ($Platform) {
    {$_ -in @("devin","both")} { "$Target\.devin\agents" }
    "copilot" { "$Target\.github\agents" }
    "cline"   { "$Target\.cline\agents" }
    "claude"  { "$Target\.claude\agents" }
    default   { $null }
  }
  if ($profileMirror) { Robo "$Source\.devin\agents" "$profileMirror" @() }
  $mirrorNote = if ($profileMirror) { " + $($profileMirror.Replace("$Target\",''))" } else { "" }
  Done ".agents/agents$mirrorNote (17 Profil-Paare$(if($Platform -notin @('devin','both')){' — Format-Verifikation via T-INIT-002'}))"
}

foreach ($d in @("platform-compatibility.md","onboarding-greenfield.md","onboarding-brownfield.md","framework-sync.md","projekt-status.md")) {
  CopyFile "$Source\docs\$d" "$Target\docs\$d"
}
CopyFile "$Source\docs\runbooks\dev-chain-checkliste.md" "$Target\docs\runbooks\dev-chain-checkliste.md"
Done "docs/ (5 Framework-Dateien + Dev-Chain-Template)"
CopyFile "$Source\.gitattributes" "$Target\.gitattributes"
CopyFile "$Source\scripts\validate-framework.ps1" "$Target\scripts\validate-framework.ps1"
CopyFile "$Source\scripts\install-framework.ps1" "$Target\scripts\install-framework.ps1"
CopyFile "$Source\LICENSE" "$Target\LICENSE"
CopyFile "$Source\COMMERCIAL-LICENSE.md" "$Target\COMMERCIAL-LICENSE.md"
if (Test-Path "$Source\scripts\agent-system") {
  Robo "$Source\scripts\agent-system" "$Target\scripts\agent-system" @()
}
Done ".gitattributes + LICENSE/COMMERCIAL-LICENSE + scripts/ (inkl. install-framework.ps1 fuer -Repair im Ziel + agent-system-Baukasten)"

# ---------- Schritt 2: Pfad-Substitution ----------

Step "Schritt 2: Pfade anpassen"
# Eingebetteten Quell-Pfad aus der kopierten runtime-context.md lesen —
# das Paket/die Quelle kann von beliebigem Standort stammen, nicht davon
# ausgehen, dass $Source dem eingebetteten Pfad entspricht.
$embeddedPath = $Source
$rcFile = "$Target\agent-system\runtime-context.md"
if (Test-Path $rcFile) {
  $rcm = [regex]::Match([IO.File]::ReadAllText($rcFile), '`([A-Za-z]:[\\/][^`\r\n]+?)`')
  if ($rcm.Success -and $rcm.Groups[1].Value -ne $Target) { $embeddedPath = $rcm.Groups[1].Value }
}
$substitutions = @{ [regex]::Escape($embeddedPath) = $Target }
if ($Source -ne $embeddedPath) { $substitutions[[regex]::Escape($Source)] = $Target }
$embSlash = $embeddedPath -replace '\\','/'
$substitutions[[regex]::Escape($embSlash)] = ($Target -replace '\\','/')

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
$wfPath = switch ($Platform) {
  "devin"   { ".devin/workflows/" }
  "copilot" { ".github/prompts/" }
  "cline"   { ".cline/workflows/" }
  "claude"  { ".claude/commands/" }
  "zcode"   { ".zcode/commands/" }
  default   { ".windsurf/workflows/" }
}
Substitute "$Target\agent-system\AGENTS.md" @{ [regex]::Escape(".windsurf/workflows/") = $wfPath }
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
$subagentCapable = ($Platform -in @("devin","both","zcode")) -and $Subagents
if ($Platform -eq "dsh") {
  $modeBlock = $modeBlock -replace "Subagent-First in Devin bei Profil-Match \(``run_subagent``, Inbox-First — Regeln: ``agent-system/subagent-orchestration-policy.md``\); der Multi-Chat-Workflow bleibt verbindlicher Fallback\.", "Subagent-Spawn via dsh ``subagent``-Tool mit Rollen-AGENTS.md (Inbox-First, self-contained Prompts); der Multi-Chat-Workflow bleibt verbindlicher Fallback."
}
if ($Platform -eq "zcode") {
  $modeBlock = $modeBlock -replace "Subagent-First in Devin bei Profil-Match \(``run_subagent``, Inbox-First — Regeln: ``agent-system/subagent-orchestration-policy.md``\); der Multi-Chat-Workflow bleibt verbindlicher Fallback\.", "Subagent-First bei Profil-Match (ZCode: ``Agent``/``SendMessage``, Inbox-First — Regeln: ``agent-system/subagent-orchestration-policy.md``); der Multi-Chat-Workflow bleibt verbindlicher Fallback."
}
if (-not $subagentCapable -and $Platform -notin @("dsh","zcode")) {
  $reason = if ($Platform -in @("devin","both")) { "deaktiviert (Opt-out)" } else { "nicht verfuegbar (run_subagent Devin / Agent-Spawn ZCode hier nicht verfuegbar; Profile ggf. als native Custom Agents nutzbar)" }
  $modeBlock = $modeBlock -replace "Subagent-First in Devin bei Profil-Match \(``run_subagent``, Inbox-First — Regeln: ``agent-system/subagent-orchestration-policy.md``\); der Multi-Chat-Workflow bleibt verbindlicher Fallback\.", "Subagent-Modus $reason — Multi-Chat-Workflow ist verbindlich."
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
# Pfade in den Pflicht-Blöcken ersetzen (alle Substitutions-Muster: eingebetteter
# Pfad + $Source + Slash-Varianten)
foreach ($k in $substitutions.Keys) { $rest = [regex]::Replace($rest, $k, $substitutions[$k]) }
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

# ---------- Schritt 3.5: Plattform-Adapter-Shims ----------

if ($Platform -eq "copilot") {
  Step "Schritt 3.5: Copilot-Shim"
  Write-File "$Target\.github\copilot-instructions.md" @"
# Copilot Instructions — $ProjectName

Dieses Projekt nutzt das KI-Agenten-Framework. Verbindliche Regeln:

- ``AGENTS.md`` (Root, always-on) — Orchestrierung, Pflichten, Sicherheit
- ``agent-system/`` — Policies, Agenten-Bibliothek, Mailboxen, Templates
- ``docs/project-map.md`` — Projektstruktur

Der Orchestrator ist immer aktiv (Root-AGENTS.md). Agenten kommunizieren ueber Inbox/Outbox. Keine GitHub-Schreibaktionen und keine Commits ohne Freigabe.
"@
  Done ".github/copilot-instructions.md (Shim -> AGENTS.md/agent-system)"
}
if ($Platform -eq "claude") {
  Step "Schritt 3.5: Claude-Shim"
  Write-File "$Target\CLAUDE.md" @"
# CLAUDE.md — $ProjectName

Dieses Projekt nutzt das KI-Agenten-Framework. Verbindliche Regeln: ``AGENTS.md`` (Root) + ``agent-system/`` (Policies, Mailboxen, Templates).

@AGENTS.md
"@
  Done "CLAUDE.md (Shim -> @AGENTS.md)"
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

$harnessTask = ""
switch ($Platform) {
"copilot" { $harnessTask = @"

## Task T-INIT-002 — Harness-Verifikation (VS Code Copilot)

Fuer Copilot installiert: ``.github/copilot-instructions.md`` (Shim), ``.github/agents/`` (kiaf-Profile), ``.github/prompts/*.prompt.md`` (Workflows als Prompt Files), ``.agents/skills/`` + ``.agents/agents/`` (kanonische Ablage).

Pruefe und adaptiere bei Abweichung:
1. Root-``AGENTS.md`` + ``copilot-instructions.md`` werden geladen (Agent Mode / Chat)
2. ``.github/agents/*`` — Copilot-Custom-Agent-Format verifizieren (``tools:``-Liste statt Devin-``allowed-tools``; Frontmatter ggf. mappen)
3. ``.github/prompts/*.prompt.md`` per ``/name`` aufrufbar
4. ``.agents/skills/`` von Copilot erkannt
5. Ergebnis + Anpassungen in ``session-status.md`` dokumentieren; dauerhafte Erkenntnisse als Framework-Verbesserungs-Kandidat notieren

Referenzen: docs.github.com/en/copilot (custom-instructions-support, customization-cheat-sheet)
"@
}
"cline" { $harnessTask = @"

## Task T-INIT-002 — Harness-Verifikation (Cline)

Fuer Cline installiert: ``.cline/skills/``, ``.cline/workflows/``, ``.cline/agents/`` (kiaf-Profile), kanonisch ``.agents/``. ``AGENTS.md`` wird nativ gelesen (Cline >= v3.37).

Pruefe und adaptiere bei Abweichung:
1. ``AGENTS.md`` im Rules-Panel aktiv (nativ)
2. ``.cline/agents/*`` — Agent-Definitionen kompatibel (Frontmatter ggf. mappen)
3. ``.cline/workflows/`` startbar
4. ``.cline/skills/`` erkannt (ggf. experimental-Flag in Settings aktivieren)
5. Ergebnis + Anpassungen in ``session-status.md`` dokumentieren

Referenzen: docs.cline.bot (cline-rules, skills)
"@
}
"claude" { $harnessTask = @"

## Task T-INIT-002 — Harness-Verifikation (Claude Code)

Fuer Claude Code installiert: ``CLAUDE.md`` (Shim -> @AGENTS.md), ``.claude/agents/`` (kiaf-Profile), ``.claude/commands/`` (Workflows als Slash Commands), ``.claude/skills/``.

Pruefe und adaptiere bei Abweichung:
1. ``CLAUDE.md``/``AGENTS.md`` geladen
2. ``.claude/agents/*`` — Subagent-Frontmatter kompatibel (``tools:``-Mapping pruefen)
3. ``.claude/commands/*`` per Slash aufrufbar
4. ``.claude/skills/`` erkannt
5. Ergebnis + Anpassungen in ``session-status.md`` dokumentieren
"@
}
"dsh" { $harnessTask = @"

## Task T-INIT-002 — Harness-Verifikation (DeepSeek Harness)

Fuer dsh installiert: ``.dsh/skills/`` (Prio-100-Scan-Root), ``.windsurf/workflows/`` (Paste-Referenz), ``.agents/agents/`` (Profile als Referenz — dsh nutzt Cordis-Presets, kein Md-Drop).

Pruefe und adaptiere bei Abweichung (Basis: Live-Verifikation 2026-10-28):
1. Workspace-Root = Projektroot? Root-``AGENTS.md`` laedt nur dann automatisch — sonst explizit lesen (nested ``AGENTS.md`` werden bei Datei-Zugriff injiziert).
2. ``.dsh/skills/`` im Session-Skill-Katalog sichtbar (Frontmatter ``name``+``description``).
3. Subagent-Spawn testen: ``subagent``-Tool mit self-contained Prompt — "Lies ``agent-system/agents/<rolle>/AGENTS.md`` und handle gemaess dieser Rolle; TaskAssignment in ``<rolle>/inbox/``, TaskResult als Datei nach ``orchestrator/inbox/``".
4. Optional: kiaf-Profile als Cordis-Presets unter ``$DSH_HOME/profiles/`` konvertieren (manuell).
5. Ergebnis + Anpassungen in ``session-status.md`` dokumentieren.

Achtung: dsh ist Developer Preview — Breaking Changes angekuendigt.
"@
}
"generic" { $harnessTask = @"

## Task T-INIT-002 (verbindlich) — Harness-Recherche + Adapterbau

Dein Harness wurde als ``generic`` installiert. Verbindliche Erstaufgabe:

1. Harness benennen und Doku recherchieren: welche Mechanismen werden unterstuetzt? (AGENTS.md? Regel-Dateien? Skills? Custom Agents? Prompt-/Command-Dateien? Subagent-Spawn? Hooks?)
2. Installiert ist kanonisch: ``agent-system/``, Root-``AGENTS.md``, ``.agents/skills/``, ``.agents/agents/``, ``.windsurf/workflows/`` (Referenz).
3. Adapter bauen: Shim-Datei im nativen Regel-Mechanismus (Pointer auf ``AGENTS.md``), Skills/Agents/Workflows in native Ordner spiegeln, sofern der Harness dafuer einen Mechanismus hat.
4. ``run_subagent`` existiert nur in Devin — ohne Aequivalent: Multi-Chat-Workflow als Default deklarieren (im ``session-status.md`` festhalten).
5. Ergebnis in ``session-status.md`` dokumentieren; Harness-Erkenntnisse als Framework-Verbesserung melden.
"@
}
}

$extraSteps = @()
if ($agentsExisted) { $extraSteps += "Starte T-INIT-001 (AGENTS.md-Merge mit Governance) — Details oben" }
if ($harnessTask)   { $extraSteps += "Starte T-INIT-002 (Harness-Verifikation/-Recherche) — Details oben" }
$extraStepsText = ""
for ($i = 0; $i -lt $extraSteps.Count; $i++) { $extraStepsText += "`n$($i + 4). $($extraSteps[$i])" }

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
$mergeTask$harnessTask
## Erste Aktion

1. ``agent-system/agents/orchestrator/session-status.md`` initial anlegen (Onboarding-Stand eintragen)
2. Orchestrator-Inbox pruefen (leer erwartet)
3. Informiere User ueber den Stand$extraStepsText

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
$tinitNote = (@() + $(if($agentsExisted){'T-INIT-001 Merge'}) + $(if($harnessTask){'T-INIT-002 Harness'})) -join ' + '
Done "docs/first-orchestrator-prompt.md erstellt$(if($tinitNote){" — inkl. $tinitNote"})"

# ---------- Schritt 7: Verifikation ----------

Step "Schritt 7: Verifikation"
if ($doIt) {
  $scanFiles = Get-ChildItem $Target -Recurse -Filter *.md -ErrorAction SilentlyContinue |
    Where-Object {
      $_.FullName -notlike "$Target\docs\*" -and
      $_.FullName -notlike "$Target\99_FrameworkVerbesserungen\*" -and
      $_.FullName -ne "$Target\.framework-source.md"
    }
  $leftoverPattern = ([regex]::Escape($embeddedPath))
  if ($Source -ne $embeddedPath) { $leftoverPattern = "$leftoverPattern|$([regex]::Escape($Source))" }
  $leftovers = $scanFiles | Select-String -Pattern $leftoverPattern -ErrorAction SilentlyContinue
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
  3. Ersten Orchestrator starten: Projekt im Harness ($Platform) öffnen → Inhalt von docs/first-orchestrator-prompt.md als erste Chat-Nachricht einfügen
Details: INSTALL.md im Quell-Framework.
"@
