#!/usr/bin/env bash
# sync-profiles.sh — 3-Wege-Profil-Drift-Check des KI-Agenten-Frameworks.
# Ersetzt den manuellen 3-Wege-Drift-Check (Regime: agent-system/subagent-orchestration-policy.md
# §Profil-Ablage: Kanonik und Mirror):
#   (a) Pflicht: .agents/agents/ (kanonisch) <-> .devin/agents/ (Devin-Mirror) byte-identisch (per cmp)
#   (b) Pflicht: .zcode/agents/ fachlich synchron — gleicher Profil-Satz (alle kanonischen Profile)
#       + ZCode-Einheits-Pin (model: account:zai-individual-coding-plan/GLM-5.3-Flash,
#       thoughtLevel: high) in jeder Datei; Frontmatter bleibt harness-spezifisch.
# Usage:
#   bash scripts/agent-system/sync-profiles.sh --check            (Default: nur Prüfung)
#   bash scripts/agent-system/sync-profiles.sh --copy-agents-to-devin
#       (byte-identische Spiegelung des kanonischen .agents-Stands nach .devin)
# Exit: 0 = kein Drift, 1 = Drift gefunden; Copy-Ast: 0 bei Erfolg.
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
AG="$REPO_ROOT/.agents/agents"
DV="$REPO_ROOT/.devin/agents"
ZC="$REPO_ROOT/.zcode/agents"
ZC_MODEL_PIN='account:zai-individual-coding-plan/GLM-5.3-Flash'

MODE="check"
for a in "$@"; do
  case "$a" in
    --check) MODE=check ;;
    --copy-agents-to-devin) MODE=copy ;;
    *) echo "Usage: $0 [--check] [--copy-agents-to-devin]" >&2; exit 2 ;;
  esac
done

if [ "$MODE" = copy ]; then
  for f in "$AG"/*.md; do
    n=$(basename "$f")
    cp "$f" "$DV/$n"
    echo "spiegelt: $n (.agents → .devin)"
  done
  exit 0
fi

ERR=0
echo "== sync-profiles --check =="
echo "-- (a) byte-identisch .agents/agents <-> .devin/agents"
for f in "$AG"/*.md; do
  n=$(basename "$f")
  if [ ! -f "$DV/$n" ]; then echo "DRIFT: $n fehlt in .devin/agents"; ERR=1;
  elif ! cmp -s "$f" "$DV/$n"; then echo "DRIFT: $n (.agents != .devin)"; ERR=1; fi
done
for f in "$DV"/*.md; do
  n=$(basename "$f")
  [ -f "$AG/$n" ] || { echo "DRIFT: $n fehlt in .agents/agents"; ERR=1; }
done

echo "-- (b) .zcode/agents: Profil-Satz (alle kanonischen Profile) + Einheits-Pin (${ZC_MODEL_PIN}, thoughtLevel: high)"
if [ ! -d "$ZC" ]; then
  echo "INFO: .zcode/agents existiert nicht (ZCode-Plattform noch nicht on-boarded) — Satz-/Pin-Check übersprungen"
else
  for f in "$ZC"/*.md; do
    n=$(basename "$f")
    grep -q 'thoughtLevel: high' "$f" || { echo "DRIFT: $n ohne 'thoughtLevel: high'"; ERR=1; }
    grep -qF -- "$ZC_MODEL_PIN" "$f" || { echo "DRIFT: $n ohne ZCode-Einheits-Pin (${ZC_MODEL_PIN})"; ERR=1; }
  done
  for f in "$ZC"/*.md; do
    n=$(basename "$f")
    [ -f "$AG/$n" ] || { echo "DRIFT: $n ohne kanonisches .agents-Profil"; ERR=1; }
  done
  # gleicher Profil-Satz ist Pflicht — fehlender ZCode-Spiegel eines .agents-Profils = DRIFT
  # (abweichend vom OWS-Stand, der dort nur ein INFO ausgab)
  for f in "$AG"/*.md; do
    n=$(basename "$f")
    [ -f "$ZC/$n" ] || { echo "DRIFT: $n fehlt in .zcode/agents (Profil-Satz unvollständig)"; ERR=1; }
  done
fi

if [ "$ERR" = 0 ]; then echo "ok: kein Drift"; exit 0; else exit 1; fi
