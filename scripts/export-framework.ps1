<#
.SYNOPSIS
  Erzeugt ein portables Install-Paket des KI-Agenten-Frameworks.

.DESCRIPTION
  Baut ein bereinigtes Paket (Ordner, optional ZIP), das an beliebige
  Standorte/Maschinen kopiert werden kann. Darin enthalten:

    scripts\install-framework.ps1   -> Installation ins Zielprojekt
    scripts\validate-framework.ps1  -> Selbstpruefung
    install.ps1                     -> Wrapper: Installation starten
    agent-system\, .windsurf\, .agents\, .devin\agents\, docs\, .gitattributes
    INSTALL.md, PAKET-README.md

  Quell-Runtime wird NICHT mitgeliefert (keine GCRs, keine session-status,
  keine Mailbox-Inhalte, kein .git).

.EXAMPLE
  .\scripts\export-framework.ps1 -Zip
  # -> dist\ki-agenten-framework-paket\ + .zip

.NOTES
  Im Paket: .\install.ps1 ausfuehren und Fragen beantworten.
  Oder direkt: .\scripts\install-framework.ps1 -Target <pfad> -Platform <p>
#>

[CmdletBinding()]
param(
  [string]$Source = $(if ($PSScriptRoot) { Split-Path $PSScriptRoot -Parent } else { "." }),
  [string]$OutDir,
  [string]$PackageName = "ki-agenten-framework-paket",
  [switch]$Zip
)

$ErrorActionPreference = "Stop"
if (-not $OutDir) { $OutDir = Join-Path $Source "dist" }
$staging = Join-Path $OutDir $PackageName

Write-Host "=== Framework-Export ===" -ForegroundColor Cyan
Write-Host "Quelle: $Source`nPaket:  $staging"

if (-not (Test-Path "$Source\agent-system\AGENTS.md")) { throw "Quell-Framework nicht gefunden: $Source" }
if (Test-Path $staging) { Remove-Item $staging -Recurse -Force }
New-Item -ItemType Directory -Path $staging -Force | Out-Null

function Robo($src,$dst,$extra) {
  $null = robocopy $src $dst /E /NFL /NDL /NJH /NJS /NP @extra
  if ($LASTEXITCODE -gt 7) { throw "robocopy fehlgeschlagen: $src (exit $LASTEXITCODE)" }
}

# agent-system ohne Quell-GCRs + session-status
Robo "$Source\agent-system" "$staging\agent-system" @("/XD","governance-change-requests","/XF","session-status.md")
New-Item -ItemType Directory -Path "$staging\agent-system\governance-change-requests" -Force | Out-Null
Copy-Item "$Source\agent-system\governance-change-requests\README.md" "$staging\agent-system\governance-change-requests\README.md"

# Mailbox-Hygiene: nur .gitkeep
$mbox = Get-ChildItem "$staging\agent-system\agents" -Recurse -Filter *.md -ErrorAction SilentlyContinue |
  Where-Object { $_.FullName -match "\\(inbox|outbox|archive)\\" }
if ($mbox) { $mbox | Remove-Item -Force; Write-Host "  $($mbox.Count) Mailbox-Dateien entfernt" }

# Kanonische Plattform-Ordner + Profile + Docs + Scripts
Robo "$Source\.windsurf" "$staging\.windsurf" @()
Robo "$Source\.agents" "$staging\.agents" @()
Robo "$Source\.devin\agents" "$staging\.devin\agents" @()
New-Item -ItemType Directory -Path "$staging\docs","$staging\scripts" -Force | Out-Null
foreach ($d in @("platform-compatibility.md","onboarding-greenfield.md","onboarding-brownfield.md","framework-sync.md")) {
  Copy-Item "$Source\docs\$d" "$staging\docs\$d"
}
Copy-Item "$Source\.gitattributes" "$staging\.gitattributes"
Copy-Item "$Source\scripts\install-framework.ps1" "$staging\scripts\install-framework.ps1"
Copy-Item "$Source\scripts\validate-framework.ps1" "$staging\scripts\validate-framework.ps1"
Copy-Item "$Source\INSTALL.md" "$staging\INSTALL.md"
Copy-Item "$Source\AGENTS.md" "$staging\AGENTS.md"  # Template-Input fuer Ziel-AGENTS.md (Schritt 3)

# install.ps1-Wrapper (Kunden-Einstiegspunkt)
@'
& "$PSScriptRoot\scripts\install-framework.ps1" -Source $PSScriptRoot @args
'@ | Set-Content "$staging\install.ps1" -Encoding utf8

@"

# KI-Agenten-Framework — Install-Paket

## Schnellstart

1. ``.\install.ps1`` ausfuehren, 8 Fragen beantworten — fertig.
   Alternativ mit Parametern:
   ``.\install.ps1 -Target "D:\Projekte\mein-projekt" -Type brownfield -Platform devin``

2. Danach: Inhalt von ``docs\first-orchestrator-prompt.md`` im Ziel als erste
   Chat-Nachricht einfuegen.

## Kopie umgezogen? ``.\scripts\install-framework.ps1 -Repair`` repariert
   eingebettete Pfade auf den aktuellen Standort.

Details: INSTALL.md | Plattformen: docs\platform-compatibility.md
Paket-Version: $(Get-Date -Format 'yyyy-MM-dd') | Quelle: $Source
"@ | Set-Content "$staging\PAKET-README.md" -Encoding utf8

Write-Host "[OK] Paket gebaut: $staging" -ForegroundColor Green

if ($Zip) {
  $zipPath = "$staging.zip"
  if (Test-Path $zipPath) { Remove-Item $zipPath -Force }
  Compress-Archive -Path "$staging\*" -DestinationPath $zipPath
  Write-Host "[OK] ZIP: $zipPath" -ForegroundColor Green
}
Write-Host "`nUebergabe: Ordner (oder ZIP) kopieren -> im Paket .\install.ps1 starten."
