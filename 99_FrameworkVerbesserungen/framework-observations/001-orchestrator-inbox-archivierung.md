# Framework Observation: Orchestrator archiviert Inbox-Nachrichten nicht

## Datum
2026-07-12

## Projekt
Open Workspace Stack (Greenfield-Onboarding)

## Beobachtung
Der Orchestrator hat beim Session-Start die Inbox geprüft und Nachricht 001 (Onboarding-Complete) gelesen und im Session-Status dokumentiert. Die Nachricht wurde jedoch **nicht nach `archive/** verschoben. Sie bleibt in `inbox/` stehen.

## Erwartetes Verhalten
Die Delivery Model-Regel in `agent-system/agent-communication-policy.md` besagt: verarbeitete Nachrichten müssen nach `archive/` verschoben werden. Der Orchestrator-AGENTS.md sagt: "Nach Verarbeitung: Status dokumentieren, Ergebnisse zusammenfassen, betroffene Agenten identifizieren, erledigte Nachrichten archivieren."

## Tatsächliches Verhalten
- Inbox geprüft: ja
- Nachricht gelesen: ja
- Session-Status dokumentiert: ja
- Nachricht archiviert: **nein**

## Mögliche Ursache
Die Archivierungs-Pflicht ist in der AGENTS.md als Bullet-Point formuliert, aber nicht als expliziter Schritt im Session-Start-Ablauf. Der Orchestrator hat die Inbox "verarbeitet" (gelesen, dokumentiert) aber den letzten Schritt (archivieren) übersprungen.

## Vorschlag
1. Im Orchestrator-AGENTS.md den Session-Start-Ablauf expliziter formulieren: "1. session-status.md lesen → 2. inbox/ prüfen → 3. Nachrichten verarbeiten → 4. Verarbeitete Nachrichten nach archive/ verschieben → 5. session-status.md aktualisieren"
2. Oder: Die Archivierung als separaten expliziten Schritt in der Inbox-Verarbeitung-Sektion hervorheben.

## Priorität
Medium — funktionskritisch ist es nicht, aber bei vielen Nachrichten wird die Inbox unübersichtlich.

## Status
Open — wartet auf Governance Change Request oder direkte Framework-Korrektur.
