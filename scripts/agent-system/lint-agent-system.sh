#!/usr/bin/env bash
# lint-agent-system.sh — Mechanik-Lint des Agent-Systems des KI-Agenten-Frameworks.
# Prüft:
#   1. Mailbox-Dateinamen: Format (YYYYMMDD-HHMMSS-from-...) + Typ-Token (SSOT-Spiegel:
#      agent-communication-policy.md §Message Types, inkl. infonote/addendum/zwischenstand).
#      Altbestand bleibt gültig — Abweichungen sind Warnungen; `--strict` stuft sie als
#      Fehler (Mechanismus für Neue-Datei-Checks, da ohne Baseline nicht unterscheidbar).
#   2. decision-log Zeilenanfänge über alle agent-system/decision-log/*.md: ||/||| = Finding;
#      Reparatur des Bestands = separater Mensch-Entscheid (decision-log.md §Ablage)
#   3. Zeichen-Budgets der Regeldateien gegen instruction-budget-policy.md §Limits
#      (Bytes: Root/Agenten-AGENTS.md + SKILL.md Ziel ≤6000/hart 7500; Policies + Registry/
#      Index Ziel ≤10000/hart 12500; Workflows/Commands Ziel ≤12000/hart 15000; Zeilenlängen-Max
#      Ziel ≤200/hart 250). Overlimit-BESTAND = Warnung mit Ist-Wert (§Bestands-Toleranz,
#      nicht Fehler); Überziehung neuer Werte = Fehler (via --strict, s. o.).
#   4. tote .devin-Pfad-Verweise in aktiven Regeln (Ziel-Datei existiert nicht; Platzhalter-
#      Referenzen wie `.devin/agents/<name>.md` und historische Logs werden nicht geprüft)
#   5. GCR-Status-Formate gegen die Status-Vokabeln des GCR-Templates
#      (Alt-Ära GCR ≤ 052 ohne Status-Feld = Info — Alt-Drafts werden nicht migriert)
# Exit 0 = keine harten Fehler (Warnungen möglich), Exit 1 = harte Fehler.
# Usage: bash scripts/agent-system/lint-agent-system.sh [--strict]
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
cd "$REPO_ROOT"

STRICT=0
if [ "${1:-}" = "--strict" ]; then STRICT=1; fi

# SSOT-Spiegel: agent-system/agent-communication-policy.md §Message Types (lowercase-Token)
TYPES="taskassignment delegationassignment delegationrequest delegationresponse taskresult knowledgeingestrequest decisionrequest reviewrequest riskreviewrequest securityreviewrequest dsgvoreviewrequest governancereviewrequest insightreviewrequest agentimprovementrequest githubactionrequest handoff blocked infonote addendum zwischenstand"
# Altbestand-/Alias-Tokens: nicht mehr gültig für neue Nachrichten
# (z. B. TaskRequest = deprecated Alias laut message-catalog.md §Message Types)
ALIASES="status interim research governancereviewresult taskrequest"
# SSOT: agent-system/governance-change-request-template.md (Status-Vokabeln)
STATUSES="Draft (Proposed)|Accepted|Accepted/Implemented|Rejected|Deferred"

ERR=0
WARN=0

echo "== lint-agent-system =="

echo "-- 1) Mailbox-Dateinamen (Format + Typ-Token)"
# alle Message-Basenames einsammeln (inkl. Archive — Altbestand-Sichtbarkeit)
BASES=$(find agent-system/agents \( -path '*/inbox/*' -o -path '*/outbox/*' -o -path '*/archive/*' \) -type f -name '*.md' ! -name '.gitkeep' -print 2>/dev/null | sed 's|.*/||')
TOTAL=$(printf '%s\n' "$BASES" | grep -c . || true)

# Formatklassen (Batch)
OK_FMT=$(printf '%s\n' "$BASES" | grep -Ec '^[0-9]{8}-[0-9]{6}-from-' || true)
HHMM=$(printf '%s\n' "$BASES" | grep -Ec '^[0-9]{8}-[0-9]{4}-from-' || true)
OTHER_FMT=$((TOTAL - OK_FMT - HHMM))

# Typ-Token (Substring-Match über alle Dateinamen, Batch je Token)
MATCHED=0
for t in $TYPES; do
  c=$(printf '%s\n' "$BASES" | grep -Ec -- "-${t}-|-${t}\.md$" || true)
  MATCHED=$((MATCHED + c))
done
ALIAS=0
for t in $ALIASES; do
  c=$(printf '%s\n' "$BASES" | grep -Ec -- "-${t}-|-${t}\.md$" || true)
  ALIAS=$((ALIAS + c))
done

if [ "$HHMM" -gt 0 ]; then
  echo "WARN: ${HHMM} Dateien mit HHMM statt HHMMSS (Altbestand)"
  WARN=$((WARN+1))
  if [ "$STRICT" = 1 ]; then ERR=$((ERR+1)); fi
fi
if [ "$OTHER_FMT" -gt 0 ]; then
  echo "WARN: ${OTHER_FMT} Dateien ohne gueltiges Praefix-Format (Altbestand/andere Artefakte)"
  WARN=$((WARN+1))
  if [ "$STRICT" = 1 ]; then ERR=$((ERR+1)); fi
fi
if [ "$ALIAS" -gt 0 ]; then
  echo "WARN: ${ALIAS} Dateien mit Altbestand-/Alias-Token (status/interim/research/governancereviewresult/taskrequest) — fuer NEUE Nachrichten ungueltig"
  WARN=$((WARN+1))
  if [ "$STRICT" = 1 ]; then ERR=$((ERR+1)); fi
fi
echo "INFO: ${TOTAL} Messages gesamt; ${OK_FMT} mit korrektem Praefix; ${MATCHED} mit gültigem Typ-Token; Rest = Altbestand ohne Typ-Token (gültig)"

echo "-- 2) decision-log Zeilenanfänge (alle agent-system/decision-log/*.md)"
broken=0
for f in agent-system/decision-log/*.md; do
  if [ -f "$f" ]; then
    c=$(grep -cE '^\|\|' "$f" 2>/dev/null || true)
    broken=$((broken + c))
  fi
done
if [ "$broken" -gt 0 ]; then
  echo "WARN: ${broken} kaputte Zeilenanfänge (||/|||) — Bestands-Finding; Reparatur = separater Mensch-Entscheid (decision-log.md §Ablage)"
  WARN=$((WARN+1))
  if [ "$STRICT" = 1 ]; then ERR=$((ERR+1)); fi
else
  echo "ok"
fi

echo "-- 3) Zeichen-Budgets (instruction-budget-policy.md §Limits: Bytes + Zeilenlängen)"
check_budget() {
  local path="$1" target="$2" hart="$3" typ="$4"
  if [ ! -f "$path" ]; then return 0; fi
  local b
  b=$(wc -c < "$path")
  if [ "$b" -gt "$hart" ]; then
    echo "WARN: ${path} ${b} B > hart ${hart} B (${typ}) — Bestands-Toleranz (instruction-budget-policy.md §Bestands-Toleranz)"
    WARN=$((WARN+1))
    if [ "$STRICT" = 1 ]; then ERR=$((ERR+1)); fi
  elif [ "$b" -gt "$target" ]; then
    echo "WARN: ${path} ${b} B > Ziel ${target} B (${typ})"
    WARN=$((WARN+1))
    if [ "$STRICT" = 1 ]; then ERR=$((ERR+1)); fi
  fi
  return 0
}
check_lines() {
  local path="$1" typ="$2"
  if [ ! -f "$path" ]; then return 0; fi
  local m
  m=$(awk 'BEGIN{max=0} { if (length($0) > max) max = length($0) } END { print max }' "$path")
  if [ "$m" -gt 250 ]; then
    echo "WARN: ${path} max Zeilenlänge ${m} > hart 250 (${typ}) — Bestands-Toleranz (instruction-budget-policy.md §Bestands-Toleranz)"
    WARN=$((WARN+1))
    if [ "$STRICT" = 1 ]; then ERR=$((ERR+1)); fi
  elif [ "$m" -gt 200 ]; then
    echo "WARN: ${path} max Zeilenlänge ${m} > Ziel 200 (${typ})"
    WARN=$((WARN+1))
    if [ "$STRICT" = 1 ]; then ERR=$((ERR+1)); fi
  fi
  return 0
}
check_budget AGENTS.md 6000 7500 "Root-AGENTS"
check_lines AGENTS.md "Root-AGENTS"
check_budget agent-system/AGENTS.md 6000 7500 "AGENTS (agent-system)"
check_lines agent-system/AGENTS.md "AGENTS (agent-system)"
for f in agent-system/agents/*/AGENTS.md; do
  check_budget "$f" 6000 7500 "Rollen-AGENTS"
  check_lines "$f" "Rollen-AGENTS"
done
for f in .agents/skills/*/SKILL.md; do
  check_budget "$f" 6000 7500 "SKILL.md (.agents)"
  check_lines "$f" "SKILL.md (.agents)"
done
for f in .windsurf/skills/*/SKILL.md; do
  check_budget "$f" 6000 7500 "SKILL.md (.windsurf)"
  check_lines "$f" "SKILL.md (.windsurf)"
done
for f in agent-system/*.md; do
  case "$f" in
    agent-system/AGENTS.md) continue ;;                    # eigene Budget-Klasse (AGENTS)
    */inbox/*|*/outbox/*|*/archive/*) continue ;;          # defensiv: Mailbox-Unterordner sind keine Regel-Dateien
  esac
  check_budget "$f" 10000 12500 "Policy/Registry"
  check_lines "$f" "Policy/Registry"
done
for f in .windsurf/workflows/*.md; do
  check_budget "$f" 12000 15000 "Workflow"
  check_lines "$f" "Workflow"
done
for f in .zcode/commands/*.md; do
  check_budget "$f" 12000 15000 "Command"
  check_lines "$f" "Command"
done

echo "-- 4) tote .devin-Pfad-Verweise in aktiven Regeln"
dead=0
while IFS= read -r line; do
  if [ -z "$line" ]; then continue; fi
  loc="${line%%:*}"
  p=$(printf '%s' "$line" | grep -oE '\.devin/[A-Za-z0-9_./-]+' | head -1 || true)
  if [ -z "$p" ]; then continue; fi
  # Platzhalter-/unvollständige Referenzen (endet auf '-' oder enthält '<') nicht prüfen
  case "$p" in
    *-|*'<') continue ;;
  esac
  if [ ! -e "$p" ]; then echo "ERROR: toter Verweis ${p} (${loc})"; dead=1; ERR=1; fi
done < <(grep -rnE '\.devin/[A-Za-z0-9_./-]+' AGENTS.md agent-system .windsurf .agents docs --include='*.md' \
  --exclude-dir=archive --exclude-dir=inbox --exclude-dir=outbox 2>/dev/null \
  | grep -vE 'decision-log|governance-change-requests|docs/platform-compatibility|session-status\.archive-' || true)
if [ "$dead" = 0 ]; then echo "ok"; fi

echo "-- 5) GCR-Status-Formate (Vokabeln laut GCR-Template: ${STATUSES})"
IFS='|' read -ra STATUS_ARR <<< "$STATUSES"
old_era_info=0
for f in agent-system/governance-change-requests/GCR-*.md; do
  [ -f "$f" ] || continue
  st=$(grep -m1 -E '^- \*\*Status\*\*' "$f" 2>/dev/null | sed -E 's/^- \*\*Status\*\*: *//' || true)
  # Markdown-Deko (Fettdruck/Backticks) am Wertanfang abschneiden
  st=$(printf '%s' "$st" | sed -E 's/^\*\*//; s/^`//')
  if [ -z "$st" ]; then
    num=$(printf '%s' "$(basename "$f")" | grep -oE '\-[0-9]{3}-' | head -1 | tr -d '-' || echo "000")
    if [ "$num" -le 052 ] 2>/dev/null; then
      old_era_info=$((old_era_info+1))
    else
      echo "WARN: kein Status-Feld: $(basename "$f")"
      WARN=$((WARN+1))
      if [ "$STRICT" = 1 ]; then ERR=$((ERR+1)); fi
    fi
    continue
  fi
  ok=0
  for a in "${STATUS_ARR[@]}"; do
    case "$st" in "$a"*) ok=1 ;; esac
  done
  if [ "$ok" != 1 ]; then
    echo "WARN: unbekanntes Status-Format '${st%%—*}': $(basename "$f")"
    WARN=$((WARN+1))
    if [ "$STRICT" = 1 ]; then ERR=$((ERR+1)); fi
  fi
done
echo "INFO: ${old_era_info} Alt-Ära-GCRs (≤052) ohne Status-Feld (Altbestand, nicht migriert)"

echo "== Ergebnis: WARN=${WARN} ERR=${ERR} (strict=${STRICT}) =="
if [ "$ERR" = 0 ]; then exit 0; else exit 1; fi
