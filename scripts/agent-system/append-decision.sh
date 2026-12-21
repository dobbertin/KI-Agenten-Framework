#!/usr/bin/env bash
# append-decision.sh — Anhängen an das Kontroll-Log decision-log.
# Schreibt in die aktive Monatsdatei agent-system/decision-log/<YYYY-MM>.md (Split-Regime,
# Konvention-SSOT: agent-system/decision-log.md §Ablage); erzeugt die Monatsdatei mit
# korrektem ein-Pipe-Tabellenkopf, falls sie fehlt.
# Format-Schutz: Felder dürfen kein '|' und keinen Zeilenumbruch enthalten;
# die erzeugte Zeile beginnt mit exakt einem '|' (kaputte ||/|||-Anfänge sind Bestands-Finding,
# Reparatur = separater Mensch-Entscheid — dieses Skript erzeugt neue kaputte Zeilen nie).
# Verweigert (Exit 2), wenn eine bestehende Monatsdatei eine unbekannte Struktur hat
# (kanonischer Tabellenkopf fehlt) — kein Raten (decision-log.md §Ablage).
# Usage: bash scripts/agent-system/append-decision.sh [--dry-run] <YYYY-MM-DD> <task-id> <agent> <d-klasse> <entscheidung> <begruendung>
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
LOG_DIR="${KIAF_DECISION_LOG_DIR:-$REPO_ROOT/agent-system/decision-log}"
TABLE_HEADER='| Datum | Task-ID | Agent | D-Klasse | Entscheidung | Begründung / Konventionsquelle |'

usage() { echo "Usage: $0 [--dry-run] <YYYY-MM-DD> <task-id> <agent> <d-klasse> <entscheidung> <begruendung>" >&2; exit 2; }

DRY=0
if [ $# -gt 0 ] && [ "$1" = "--dry-run" ]; then DRY=1; shift; fi
[ $# -eq 6 ] || usage

DATE="$1"; TASK="$2"; AGENT="$3"; DKLASSE="$4"; ENTSCH="$5"; GRUND="$6"

printf '%s' "$DATE" | grep -Eq '^[0-9]{4}-[0-9]{2}-[0-9]{2}$' || { echo "FEHLER: Datum nicht YYYY-MM-DD" >&2; exit 1; }
MONTH="${DATE:0:7}"

for f in "$DATE" "$TASK" "$AGENT" "$DKLASSE" "$ENTSCH" "$GRUND"; do
  case "$f" in
    *'|'*) echo "FEHLER: Feld enthält '|' (Format-Schutz) — '|' in Feldern nicht verwenden (statt dessen '·')" >&2; exit 1 ;;
    *$'\n'*|*$'\r'*) echo "FEHLER: Feld enthält Zeilenumbruch" >&2; exit 1 ;;
  esac
  [ -n "$f" ] || { echo "FEHLER: leeres Feld" >&2; exit 1; }
done

LINE="| ${DATE} | ${TASK} | ${AGENT} | ${DKLASSE} | ${ENTSCH} | ${GRUND} |"
case "$LINE" in
  '||'*) echo "FEHLER: erzeugte Zeile würde mit mehr als einem '|' beginnen" >&2; exit 1 ;;
esac
[ "${LINE:0:1}" = "|" ] || { echo "FEHLER: Zeile beginnt nicht mit '|'" >&2; exit 1; }

FILE="$LOG_DIR/${MONTH}.md"

# Format-/Struktur-Schutz: bestehende Monatsdatei muss den kanonischen Tabellenkopf tragen
if [ -f "$FILE" ]; then
  grep -qF -- "$TABLE_HEADER" "$FILE" || {
    echo "VERWEIGERT: ${FILE} hat unbekannte Struktur (kanonischer Tabellenkopf fehlt) — manuelle Klärung, kein Append" >&2
    exit 2
  }
fi

if [ "$DRY" = 1 ]; then
  if [ -f "$FILE" ]; then
    echo "DRY-RUN: würde anhängen an ${FILE}#Log:"
  else
    echo "DRY-RUN: würde ${FILE} mit kanonischem Header neu anlegen und anhängen:"
  fi
  echo "$LINE"
  exit 0
fi

mkdir -p "$LOG_DIR"
if [ ! -f "$FILE" ]; then
  {
    echo "# Decision Log ${MONTH} (aktive Monatsdatei)"
    echo ""
    echo "Append-only via \`scripts/agent-system/append-decision.sh\` — Konventionen: \`agent-system/decision-log.md\`."
    echo ""
    echo "${TABLE_HEADER}"
    echo "|---|---|---|---|---|---|"
  } > "$FILE"
fi

# kein doppeltes/fehlendes Zeilenende vor dem Append
if [ -n "$(tail -c 1 "$FILE")" ]; then printf '\n' >> "$FILE"; fi
printf '%s\n' "$LINE" >> "$FILE"
echo "angehängt: ${FILE}"
