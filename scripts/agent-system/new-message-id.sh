#!/usr/bin/env bash
# new-message-id.sh — Message-ID-Generator des KI-Agenten-Frameworks.
# SSOT-Regel: Message-IDs werden NUR über dieses Skript erzeugt, nie manuell ausgedacht
# (agent-system/agent-communication-policy.md §Message File Naming — erfundene IDs
# (menschlich geratene Timestamps) sind ein Qualitätsdefekt: Kollisionen, Sortier-Bruch).
# Typ-Token-Liste unten = SSOT-Spiegel von agent-system/agent-communication-policy.md §Message Types
# (lowercase-Token; inkl. der operationale Tokens infonote/addendum/zwischenstand).
# Aufrufreihenfolge folgt der Framework-Policy: <msgtype> <source> <target> <topic>
# (abweichend vom OWS-Stand <from> <to> <msgtype> <topic> — Policy ist SSOT).
# Usage: bash scripts/agent-system/new-message-id.sh <msgtype> <from-agent> <to-agent> <short-topic>
# Output: YYYYMMDD-HHMMSS-from-<from>-to-<to>-<msgtype>-<topic>.md
set -euo pipefail

usage() { echo "Usage: $0 <msgtype> <from-agent> <to-agent> <short-topic>" >&2; exit 2; }
[ $# -eq 4 ] || usage
MSGTYPE="$1"; FROM="$2"; TO="$3"; TOPIC="$4"

# SSOT-Spiegel: agent-system/agent-communication-policy.md §Message Types (lowercase-Token)
TYPES="taskassignment delegationassignment delegationrequest delegationresponse taskresult knowledgeingestrequest decisionrequest reviewrequest riskreviewrequest securityreviewrequest dsgvoreviewrequest governancereviewrequest insightreviewrequest agentimprovementrequest githubactionrequest handoff blocked infonote addendum zwischenstand"

ok=0
for t in $TYPES; do
  [ "$MSGTYPE" = "$t" ] && ok=1
done
if [ "$ok" != 1 ]; then
  echo "FEHLER: msgtype '$MSGTYPE' ist kein erlaubter Typ-Token (SSOT: agent-system/agent-communication-policy.md §Message Types)" >&2
  exit 1
fi

norm() { printf '%s' "$1" | tr '[:upper:]' '[:lower:]' | sed -E 's/[^a-z0-9]+/-/g; s/^-+//; s/-+$//'; }
FROM=$(norm "$FROM"); TO=$(norm "$TO"); TOPIC=$(norm "$TOPIC")
[ -n "$FROM" ] || { echo "FEHLER: from normalisiert zu leer" >&2; exit 1; }
[ -n "$TO" ] || { echo "FEHLER: to normalisiert zu leer" >&2; exit 1; }
[ -n "$TOPIC" ] || { echo "FEHLER: topic normalisiert zu leer" >&2; exit 1; }

TS=$(date +%Y%m%d-%H%M%S)
echo "${TS}-from-${FROM}-to-${TO}-${MSGTYPE}-${TOPIC}.md"
