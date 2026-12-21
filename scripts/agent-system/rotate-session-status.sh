#!/usr/bin/env bash
# rotate-session-status.sh — Hot-State-Rotation der Orchestrator-session-status.
# Trigger (agent-system/session-continuity-policy.md §Status-Rotation):
#   >15.000 Bytes (primär) ODER >1.200 Zeilen (sekundär) ODER monatsweise (--force für Turnus)
#   — was zuerst eintritt; dieses Skript prüft Bytes/Zeilen, der Monats-Turnus läuft über --force.
# Verbleib in der Hot-Datei: Head-Zone (alles vor dem ersten '## SESSION'-Block) + letzte 2 Session-Blöcke.
# Archiv: agent-system/agents/orchestrator/session-status.archive-<YYYY-MM>.md
# (chronologisch appended, kein Überschreiben) — Pfad folgt der Quelldatei (auch bei Test-Override).
# Verweigert (Exit 2) bei unbekannter Struktur (kein '## SESSION'-Marker) oder <3 Blöcken.
# Editorial bleibt Orchestrator-Pflicht: Header-Block 'Aktueller Stand' neu aufbauen + Durable-Sweep (B4).
# Usage: bash scripts/agent-system/rotate-session-status.sh [--dry-run] [--force]
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
FILE="${KIAF_SESSION_STATUS:-$REPO_ROOT/agent-system/agents/orchestrator/session-status.md}"
ARCHIVE_DIR="$(dirname "$FILE")"
MAX_BYTES=15000
MAX_LINES=1200

DRY=0; FORCE=0
for a in "$@"; do
  case "$a" in
    --dry-run) DRY=1 ;;
    --force) FORCE=1 ;;
    *) echo "Usage: $0 [--dry-run] [--force]" >&2; exit 2 ;;
  esac
done

[ -f "$FILE" ] || { echo "FEHLER: $FILE fehlt" >&2; exit 1; }

BYTES=$(wc -c < "$FILE")
LINES=$(wc -l < "$FILE")

if [ "$FORCE" != 1 ]; then
  if [ "$BYTES" -le "$MAX_BYTES" ] && [ "$LINES" -le "$MAX_LINES" ]; then
    echo "keine Rotation nötig (${BYTES} B <= ${MAX_BYTES} und ${LINES} Z <= ${MAX_LINES})"
    exit 0
  fi
fi

MARKS=$(grep -n '^## SESSION' "$FILE" | cut -d: -f1 || true)
if [ -z "$MARKS" ]; then
  echo "VERWEIGERT: kein '## SESSION'-Marker gefunden — Struktur unbekannt, manuelle Rotation" >&2
  exit 2
fi
COUNT=$(printf '%s\n' "$MARKS" | wc -l)
if [ "$COUNT" -lt 3 ]; then
  echo "VERWEIGERT: nur ${COUNT} Session-Blöcke gefunden (mind. 3 nötig, damit Head + 2 Blöcke verbleiben)" >&2
  exit 2
fi

FIRST_MARK=$(printf '%s\n' "$MARKS" | head -1)
KEEP_START=$(printf '%s\n' "$MARKS" | tail -2 | head -1)
ARCHIVE="$ARCHIVE_DIR/session-status.archive-$(date +%Y-%m).md"

if [ "$DRY" = 1 ]; then
  echo "DRY-RUN: würde archivieren Z.${FIRST_MARK}–$((KEEP_START-1)) (${COUNT} Blöcke, 2 bleiben) → ${ARCHIVE}"
  echo "DRY-RUN: Datei neu = Head Z.1–$((FIRST_MARK-1)) + letzte 2 Blöcke ab Z.${KEEP_START} + Rotations-Vermerk (${BYTES} B / ${LINES} Z jetzt)"
  exit 0
fi

TMP=$(mktemp)
{
  head -n $((FIRST_MARK-1)) "$FILE"
  sed -n "${KEEP_START},\$p" "$FILE"
  printf '\n'
  printf -- "- **Rotations-Vermerk %s:** Blöcke Z.%s–%s nach %s verschoben (Trigger: %s B / %s Z).\n" \
    "$(date +%Y-%m-%d\ %H:%M)" "$FIRST_MARK" "$((KEEP_START-1))" "$(basename "$ARCHIVE")" "$BYTES" "$LINES"
} > "$TMP"

# Archiv-Teil unverändert und chronologisch anhängen
if [ -n "$(tail -c 1 "$ARCHIVE" 2>/dev/null || true)" ]; then printf '\n' >> "$ARCHIVE"; fi
sed -n "${FIRST_MARK},$((KEEP_START-1))p" "$FILE" >> "$ARCHIVE"

mv "$TMP" "$FILE"
NEWB=$(wc -c < "$FILE")
echo "Rotation ok: $(basename "$ARCHIVE") +$((KEEP_START-FIRST_MARK)) Zeilen; Hot-Datei neu ${NEWB} B (vorher ${BYTES} B)"
echo "Erinnerung (Orchestrator-Pflicht): Header-Block 'Aktueller Stand' neu aufbauen + Durable-Sweep (B4) über den rotierten Bestand."
