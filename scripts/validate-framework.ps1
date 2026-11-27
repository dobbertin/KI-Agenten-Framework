<#
.SYNOPSIS
  Read-only Framework-Validator for the KI-Agenten-Framework.
  Checks consistency, structure, and integrity without modifying any files.

.DESCRIPTION
  Exit codes:
    0 = clean (no issues found)
    1 = warnings (non-blocking issues)
    2 = errors (blocking issues)

  No external dependencies. Pure PowerShell 5.1+.

.EXAMPLE
  .\scripts\validate-framework.ps1
  .\scripts\validate-framework.ps1 -Quiet
  .\scripts\validate-framework.ps1 -RepoRoot "C:\Projects\MyProject"
#>

[CmdletBinding()]
param(
  [string]$RepoRoot = "D:\Arbeit\KI-Agenten-Framework",
  [switch]$Quiet
)

$ErrorActionPreference = "Stop"
$repoRoot = $RepoRoot

$warnings = [System.Collections.Generic.List[string]]::new()
$errors   = [System.Collections.Generic.List[string]]::new()

function Add-Warning { param($msg) $warnings.Add("  [WARN] $msg") }
function Add-Error   { param($msg) $errors.Add("  [ERR]  $msg") }

#region Helpers

function Get-LineNumber($file) {
  (Get-Content $file | Measure-Object -Line).Lines
}

function Test-PathSafe($path) {
  Test-Path -LiteralPath $path
}

#endregion

#region Check 1: Registry vs actual agent folders

function Check-RegistryVsFolders {
  $registryPath = Join-Path $repoRoot "agent-system\agent-registry.md"
  $agentsDir    = Join-Path $repoRoot "agent-system\agents"

  if (-not (Test-PathSafe $registryPath)) {
    Add-Error "agent-registry.md not found at $registryPath"
    return
  }

  # Extract mailbox names from the compact registry table (mailbox = third column).
  # The registry was compacted per GCR-2026-11-16-048; the older ### headings no longer exist.
  $registryContent = Get-Content $registryPath -Raw
  $agentsSection = ($registryContent -split '## Sondervermerke')[0]
  $registryAgents = @()
  foreach ($line in ($agentsSection -split "`r?`n")) {
    if ($line -notmatch '^\|') { continue }
    if ($line -match '^[\|\-\s]+$' -or $line -match '^\|\s*Agent\s*\|') { continue }
    $parts = $line.Split('|')
    if ($parts.Count -lt 4) { continue }
    foreach ($m in [regex]::Matches($parts[3], '`([^`]+)`')) {
      $registryAgents += $m.Groups[1].Value.Trim().ToLower()
    }
  }
  $registryAgents = $registryAgents | Select-Object -Unique
  # Extract agent names from actual folders
  $actualFolders = Get-ChildItem $agentsDir -Directory |
    ForEach-Object { $_.Name }

  # Registry entries that have no folder
  foreach ($agent in $registryAgents) {
    if ($agent -notin $actualFolders) {
      Add-Warning "Registry lists agent '$agent' but no folder exists in agent-system/agents/"
    }
  }

  # Folders that have no registry entry
  foreach ($folder in $actualFolders) {
    if ($folder -notin $registryAgents) {
      Add-Warning "Folder agent-system/agents/$folder exists but is not listed in agent-registry.md"
    }
  }
}

#endregion

#region Check 2: Mailbox structure

function Check-MailboxStructure {
  $agentsDir = Join-Path $repoRoot "agent-system\agents"
  $expectedSubdirs = @("inbox", "outbox", "archive")

  $agentFolders = Get-ChildItem $agentsDir -Directory

  foreach ($folder in $agentFolders) {
    foreach ($sub in $expectedSubdirs) {
      $subPath = Join-Path $folder.FullName $sub
      if (-not (Test-PathSafe $subPath)) {
        Add-Warning "agent-system/agents/$($folder.Name)/$sub/ is missing"
      } else {
        $gitkeep = Join-Path $subPath ".gitkeep"
        if (-not (Test-PathSafe $gitkeep)) {
          Add-Warning "agent-system/agents/$($folder.Name)/$sub/.gitkeep is missing"
        }
      }
    }
  }
}

#endregion

#region Check 3: Workflow references

function Check-WorkflowReferences {
  # Devin-only installs use .devin/workflows; Windsurf/both installs use .windsurf/workflows.
  $workflowDirs = @((Join-Path $repoRoot ".windsurf\workflows"), (Join-Path $repoRoot ".devin\workflows")) |
    Where-Object { Test-PathSafe $_ }
  $skillsDirs = @((Join-Path $repoRoot ".windsurf\skills"), (Join-Path $repoRoot ".devin\skills")) |
    Where-Object { Test-PathSafe $_ }

  # Pattern: `agent-system/something.md` or `docs/something.md`
  # Skip placeholders containing < or * (template patterns / globs, not real paths)
  $refPattern = '`(?:agent-system|docs)/[^`<>*]+`'

  # Check workflow files
  $workflowFiles = if ($workflowDirs.Count) { Get-ChildItem $workflowDirs -Filter "*.md" } else { @() }
  foreach ($wf in $workflowFiles) {
    $content = Get-Content $wf.FullName -Raw
    $matches = [regex]::Matches($content, $refPattern)
    foreach ($m in $matches) {
      $refPath = $m.Value.Trim('`')
      # Skip project artifacts that are created during onboarding, not part of source framework
      if ($refPath -match 'project-map\.md$') { continue }
      $fullPath = Join-Path $repoRoot ($refPath -replace '/', '\')
      if (-not (Test-PathSafe $fullPath)) {
        Add-Warning "$($wf.Name) references '$refPath' but file does not exist"
      }
    }
  }

  # Check skill files
  $skillFiles = if ($skillsDirs.Count) { Get-ChildItem $skillsDirs -Recurse -Filter "SKILL.md" } else { @() }
  foreach ($sf in $skillFiles) {
    $content = Get-Content $sf.FullName -Raw
    $matches = [regex]::Matches($content, $refPattern)
    foreach ($m in $matches) {
      $refPath = $m.Value.Trim('`')
      $fullPath = Join-Path $repoRoot ($refPath -replace '/', '\')
      if (-not (Test-PathSafe $fullPath)) {
        Add-Warning "$($sf.FullName) references '$refPath' but file does not exist"
      }
    }
  }

  # Check skill supporting files (relative refs in SKILL.md)
  $skillDirs = if ($skillsDirs.Count) { Get-ChildItem $skillsDirs -Directory } else { @() }
  foreach ($sd in $skillDirs) {
    $skillMd = Join-Path $sd.FullName "SKILL.md"
    if (Test-PathSafe $skillMd) {
      $content = Get-Content $skillMd -Raw
      # Pattern: `filename.md` (without path prefix, supporting files)
      $supportMatches = [regex]::Matches($content, '`([a-z][-a-z]*\.md)`')
      foreach ($m in $supportMatches) {
        $refFile = $m.Groups[1].Value
        $fullPath = Join-Path $sd.FullName $refFile
        # Only check if it's not a known agent-system or docs file
        if (-not (Test-PathSafe $fullPath)) {
          # Could be a relative ref to agent-system or docs, skip those (already checked above)
          $agentSysPath = Join-Path $repoRoot "agent-system\$refFile"
          $docsPath = Join-Path $repoRoot "docs\$refFile"
          if (-not (Test-PathSafe $agentSysPath) -and -not (Test-PathSafe $docsPath)) {
            Add-Warning "Skill $($sd.Name)/SKILL.md references '$refFile' but file not found in skill dir, agent-system/, or docs/"
          }
        }
      }
    }
  }
}

#endregion

#region Check 4: AGENTS.md line limits

function Check-AgentLineLimits {
  $instructionBudgetPath = Join-Path $repoRoot "agent-system\instruction-budget-policy.md"
  $targetLimit = 150
  $hardLimit   = 180

  # Root AGENTS.md
  $rootAgents = Join-Path $repoRoot "AGENTS.md"
  if (Test-PathSafe $rootAgents) {
    $lines = Get-LineNumber $rootAgents
    if ($lines -gt $hardLimit) {
      Add-Error "Root AGENTS.md has $lines lines (hard limit: $hardLimit)"
    } elseif ($lines -gt $targetLimit) {
      Add-Warning "Root AGENTS.md has $lines lines (target: $targetLimit)"
    }
  }

  # Agent-specific AGENTS.md
  $agentsDir = Join-Path $repoRoot "agent-system\agents"
  $agentFolders = Get-ChildItem $agentsDir -Directory
  foreach ($folder in $agentFolders) {
    $agentsMd = Join-Path $folder.FullName "AGENTS.md"
    if (Test-PathSafe $agentsMd) {
      $lines = Get-LineNumber $agentsMd
      if ($lines -gt $hardLimit) {
        Add-Error "agent-system/agents/$($folder.Name)/AGENTS.md has $lines lines (hard limit: $hardLimit)"
      } elseif ($lines -gt $targetLimit) {
        Add-Warning "agent-system/agents/$($folder.Name)/AGENTS.md has $lines lines (target: $targetLimit)"
      }
    }
  }

  # Skill SKILL.md files
  $skillsDir = Join-Path $repoRoot ".windsurf\skills"
  if (-not (Test-PathSafe $skillsDir)) { $skillsDir = Join-Path $repoRoot ".devin\skills" }
  $skillFiles = if (Test-PathSafe $skillsDir) { Get-ChildItem $skillsDir -Recurse -Filter "SKILL.md" } else { @() }
  $skillTarget = 120
  $skillHard   = 150
  foreach ($sf in $skillFiles) {
    $lines = Get-LineNumber $sf.FullName
    if ($lines -gt $skillHard) {
      Add-Error "$($sf.FullName) has $lines lines (hard limit: $skillHard)"
    } elseif ($lines -gt $skillTarget) {
      Add-Warning "$($sf.FullName) has $lines lines (target: $skillTarget)"
    }
  }
}

#endregion

#region Check 5: Wrong repository paths

function Check-WrongPaths {
  $badPatterns = @(
    'NextCloud.*KI-Agenten',
    'd:/NextCloud',
    'd:\\NextCloud',
    'Projekte/KI-Agenten-Framework'
  )

  $mdFiles = Get-ChildItem $repoRoot -Recurse -Filter "*.md" |
    Where-Object { $_.FullName -notmatch '\\\.git\\' -and $_.FullName -notmatch '\\_archive\\' -and $_.Name -notlike 'audit-*' }

  foreach ($file in $mdFiles) {
    $content = Get-Content $file.FullName -Raw
    foreach ($pattern in $badPatterns) {
      if ($content -match $pattern) {
        $relPath = $file.FullName.Replace("$repoRoot\", "")
        Add-Error "$relPath contains wrong path pattern: $pattern"
      }
    }
  }
}

#endregion

#region Check 6: Forbidden wiki copies

function Check-ForbiddenWikiCopies {
  $forbiddenDirs = @("project-wiki", "domain-wiki", "agent-knowledge-wiki")

  foreach ($dir in $forbiddenDirs) {
    $fullPath = Join-Path $repoRoot $dir
    if (Test-PathSafe $fullPath) {
      Add-Error "Forbidden wiki copy found: $dir/ in repository root"
    }
  }
}

#endregion

#region Check 7: Missing required sections in agent AGENTS.md

function Check-RequiredSections {
  $agentsDir = Join-Path $repoRoot "agent-system\agents"
  $agentFolders = Get-ChildItem $agentsDir -Directory

  # Required section headers (case-insensitive; German equivalents accepted)
  $requiredSections = @(
    @{ Name = "Boundaries"; Pattern = "(?im)^#+.*(Boundaries|Grenzen)" }
    @{ Name = "Preflight";  Pattern = "(?im)^#+.*(Preflight|Pflicht)" }
  )

  foreach ($folder in $agentFolders) {
    $agentsMd = Join-Path $folder.FullName "AGENTS.md"
    if (-not (Test-PathSafe $agentsMd)) {
      # explore is a mailbox compatibility folder only; the canonical entity is kiaf-explore.
      if ($folder.Name -ne 'explore') {
        Add-Warning "agent-system/agents/$($folder.Name)/AGENTS.md is missing"
      }
      continue
    }

    $content = Get-Content $agentsMd -Raw
    foreach ($section in $requiredSections) {
      if ($content -notmatch $section.Pattern) {
        Add-Warning "agent-system/agents/$($folder.Name)/AGENTS.md is missing required section: $($section.Name)"
      }
    }
  }
}

#endregion

#region Check 8: Outdated commit hash in current-framework-status.md

function Check-OutdatedCommitHash {
  # Installed framework copies do not carry the source-only status file.
  if (Test-PathSafe (Join-Path $repoRoot ".framework-source.md")) { return }
  $statusFile = Join-Path $repoRoot "docs\current-framework-status.md"
  if (-not (Test-PathSafe $statusFile)) {
    Add-Warning "docs/current-framework-status.md not found"
    return
  }

  $content = Get-Content $statusFile -Raw

  # Installed/source status may intentionally use a dynamic HEAD marker instead of a pinned hash.
  if ($content -match 'HEAD:\s*dynamisch') { return }

  # Extract commit hash from status file (pattern: `abc1234 ...`)
  $statusMatch = [regex]::Match($content, '`([0-9a-f]{7,40})\s')
  if (-not $statusMatch.Success) {
    Add-Warning "docs/current-framework-status.md: could not find commit hash"
    return
  }

  $statusHash = $statusMatch.Groups[1].Value

  # Get actual HEAD short hash
  $actualHash = git -C "$repoRoot" rev-parse --short HEAD 2>&1
  if ($LASTEXITCODE -ne 0) {
    Add-Warning "Could not get current git HEAD hash"
    return
  }

  if ($statusHash -ne $actualHash.Trim()) {
    Add-Warning "docs/current-framework-status.md references commit $statusHash but HEAD is $actualHash"
  }
}

#endregion

#region Check 9: Skills structure

function Check-Skills {
  $skillsDir = Join-Path $repoRoot ".windsurf\skills"
  if (-not (Test-PathSafe $skillsDir)) { $skillsDir = Join-Path $repoRoot ".devin\skills" }
  if (-not (Test-PathSafe $skillsDir)) {
    Add-Warning "No skills directory found (.windsurf/skills or .devin/skills)"
    return
  }

  $skillFolders = Get-ChildItem $skillsDir -Directory
  foreach ($sf in $skillFolders) {
    $skillFile = Join-Path $sf.FullName "SKILL.md"
    if (-not (Test-PathSafe $skillFile)) {
      Add-Error "Skill '$($sf.Name)' missing SKILL.md"
      continue
    }

    $content = Get-Content $skillFile -Raw
    if ($content -notmatch '^---\s*\r?\n') {
      Add-Warning "Skill '$($sf.Name)' SKILL.md missing YAML frontmatter"
      continue
    }

    if ($content -notmatch 'name:\s*\S+') {
      Add-Warning "Skill '$($sf.Name)' SKILL.md missing 'name' in frontmatter"
    }
    if ($content -notmatch 'description:\s*\S+') {
      Add-Warning "Skill '$($sf.Name)' SKILL.md missing 'description' in frontmatter"
    }
  }
}

#endregion

#region Check 10: Skills mirror drift (.agents/skills vs .windsurf/skills)

function Check-SkillsMirror {
  $src = Join-Path $repoRoot ".windsurf\skills"
  if (-not (Test-PathSafe $src)) { $src = Join-Path $repoRoot ".devin\skills" }
  $mir = Join-Path $repoRoot ".agents\skills"

  # Nur prüfen wenn der Spiegel existiert (dsh/copilot/cline/generic-Targets)
  if (-not (Test-PathSafe $src) -or -not (Test-PathSafe $mir)) { return }

  $srcFiles = Get-ChildItem $src -Recurse -File | ForEach-Object { $_.FullName.Substring($src.Length) }
  $mirFiles = Get-ChildItem $mir -Recurse -File | ForEach-Object { $_.FullName.Substring($mir.Length) }

  foreach ($f in ($srcFiles | Where-Object { $_ -notin $mirFiles })) {
    Add-Warning ".agents/skills mirror fehlt Datei (vs .windsurf/skills): $f"
  }
  foreach ($f in ($mirFiles | Where-Object { $_ -notin $srcFiles })) {
    Add-Warning ".agents/skills mirror hat Extra-Datei (vs .windsurf/skills): $f"
  }
  foreach ($f in ($srcFiles | Where-Object { $_ -in $mirFiles })) {
    $h1 = (Get-FileHash (Join-Path $src $f) -Algorithm MD5).Hash
    $h2 = (Get-FileHash (Join-Path $mir $f) -Algorithm MD5).Hash
    if ($h1 -ne $h2) { Add-Warning ".agents/skills mirror driftet von .windsurf/skills: $f" }
  }
}

#endregion

#region Main

Write-Host ""
Write-Host "=== Framework Validator ===" -ForegroundColor Cyan
Write-Host "Repository: $repoRoot"
Write-Host "Timestamp:  $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"
Write-Host ""

Write-Host "[1/10] Checking registry vs agent folders..." -ForegroundColor Yellow
Check-RegistryVsFolders

Write-Host "[2/10] Checking mailbox structure..." -ForegroundColor Yellow
Check-MailboxStructure

Write-Host "[3/10] Checking workflow references..." -ForegroundColor Yellow
Check-WorkflowReferences

Write-Host "[4/10] Checking AGENTS.md line limits..." -ForegroundColor Yellow
Check-AgentLineLimits

Write-Host "[5/10] Checking for wrong repository paths..." -ForegroundColor Yellow
Check-WrongPaths

Write-Host "[6/10] Checking for forbidden wiki copies..." -ForegroundColor Yellow
Check-ForbiddenWikiCopies

Write-Host "[7/10] Checking required sections in agent AGENTS.md..." -ForegroundColor Yellow
Check-RequiredSections

Write-Host "[8/10] Checking commit hash in current-framework-status.md..." -ForegroundColor Yellow
Check-OutdatedCommitHash

Write-Host "[9/10] Checking skills structure..." -ForegroundColor Yellow
Check-Skills

Write-Host "[10/10] Checking skills mirror drift (.agents/skills)..." -ForegroundColor Yellow
Check-SkillsMirror

# Report
Write-Host ""
Write-Host "=== Results ===" -ForegroundColor Cyan

$totalErrors   = $errors.Count
$totalWarnings = $warnings.Count

if ($totalErrors -gt 0) {
  Write-Host ""
  Write-Host "ERRORS ($totalErrors):" -ForegroundColor Red
  foreach ($e in $errors) { Write-Host $e -ForegroundColor Red }
}

if ($totalWarnings -gt 0) {
  Write-Host ""
  Write-Host "WARNINGS ($totalWarnings):" -ForegroundColor DarkYellow
  foreach ($w in $warnings) { Write-Host $w -ForegroundColor DarkYellow }
}

Write-Host ""
if ($totalErrors -gt 0) {
  Write-Host "RESULT: $totalErrors error(s), $totalWarnings warning(s)" -ForegroundColor Red
  $exitCode = 2
} elseif ($totalWarnings -gt 0) {
  Write-Host "RESULT: 0 errors, $totalWarnings warning(s)" -ForegroundColor DarkYellow
  $exitCode = 1
} else {
  Write-Host "RESULT: All checks passed. Framework is consistent." -ForegroundColor Green
  $exitCode = 0
}

Write-Host ""
exit $exitCode

#endregion
