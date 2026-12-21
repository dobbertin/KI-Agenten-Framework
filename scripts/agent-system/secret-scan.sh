#!/usr/bin/env bash
# secret-scan.sh — High-Confidence Secret-Scan fuer getrackte Dateien.
#
# Ziel: verhindern, dass Tokens/Credentials in versionierte Nachrichten
# (agent-system/**/inbox|outbox|archive), Policies, Docs oder sonstige
# Repo-Dateien gelangen. Public-Repo + externe Contributors -> CI-Gate.
#
# Scope: alle per git ls-files getrackten Dateien, selbst-ausschliessend,
# Binärdateien werden von git grep -I uebersprungen.
# Nur High-Confidence-Muster — keine generischen "password"-Treffer in
# Prosa. Ein Fund ist ein Befund: either Fix oder begruendete
# False-Positive-Einordnung im Commit.
#
# Usage: bash scripts/agent-system/secret-scan.sh
# Exit: 0 = sauber, 1 = Treffer
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
cd "$REPO_ROOT"
SELF="scripts/agent-system/secret-scan.sh"

# Token-/Credential-Muster (case-sensitive, high-confidence).
TOKEN_PATTERNS=(
  -e 'sk_live_[A-Za-z0-9]{10,}'
  -e 'rk_live_[A-Za-z0-9]{10,}'
  -e 'whsec_[A-Za-z0-9]{10,}'
  -e 'ghp_[A-Za-z0-9]{20,}'
  -e 'gho_[A-Za-z0-9]{20,}'
  -e 'ghu_[A-Za-z0-9]{20,}'
  -e 'ghs_[A-Za-z0-9]{20,}'
  -e 'ghr_[A-Za-z0-9]{20,}'
  -e 'github_pat_[A-Za-z0-9_]{20,}'
  -e 'AKIA[0-9A-Z]{16}'
  -e 'AIza[0-9A-Za-z_-]{35}'
  -e 'sk-ant-[A-Za-z0-9_-]{20,}'
  -e 'sk-proj-[A-Za-z0-9_-]{20,}'
  -e 'sk-[A-Za-z0-9]{48}'
  -e '-----BEGIN [A-Z0-9 ]*PRIVATE KEY( BLOCK)?-----'
  -e 'xox[baprs]-[A-Za-z0-9-]{10,}'
  -e 'hooks\.slack\.com/services/T[A-Z0-9]+/B[A-Z0-9]+/[A-Za-z0-9]+'
  -e 'discord(app)?\.com/api/webhooks/[0-9]+/[A-Za-z0-9_-]+'
  -e 'eyJ[A-Za-z0-9_-]{8,}\.[A-Za-z0-9_-]{8,}\.[A-Za-z0-9_-]{8,}'
  -e '[a-z][a-z0-9+.-]*://[^/[:space:]"]+:[^/@[:space:]"]+@'
)

# Keyword-Assignment (laengeres Literal) + private/LAN-IPs — case-insensitive.
AUX_PATTERNS=(
  -e '(api[_-]?key|secret|token|passwd|password)[[:space:]]*[:=][[:space:]]*["'"'"'][A-Za-z0-9/+_.=-]{20,}["'"'"']'
  -e '\b(192\.168\.[0-9]{1,3}\.[0-9]{1,3}|10\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}|172\.(1[6-9]|2[0-9]|3[01])\.[0-9]{1,3}\.[0-9]{1,3})\b'
)

HITS=0

count_hits() {
  local out="$1"
  if [ -n "$out" ]; then
    printf '%s\n' "$out"
    HITS=$((HITS + $(printf '%s\n' "$out" | grep -c . || true)))
  fi
}

OUT="$(git grep -n -E "${TOKEN_PATTERNS[@]}" -- . ":(exclude)$SELF" 2>/dev/null || true)"
count_hits "$OUT"
OUT="$(git grep -n -i -E "${AUX_PATTERNS[@]}" -- . ":(exclude)$SELF" 2>/dev/null || true)"
count_hits "$OUT"

if [ "$HITS" -gt 0 ]; then
  echo "" >&2
  echo "ERGEBNIS: $HITS potenzielle Secret-Funde — bitte pruefen!" >&2
  exit 1
fi
echo "secret-scan: sauber (0 Funde)"
exit 0
