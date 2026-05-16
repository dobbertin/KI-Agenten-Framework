# Backfill Outbox Procedure

## Zweck

Diese Prozedur repariert alte Nachrichten, die nur in Target-Inbox oder Target-Archive liegen, aber keine Source-Outbox-Datei haben.

## Wann nutzen

Nutze diese Prozedur, wenn:

- eine archivierte Nachricht existiert
- keine passende Source-Outbox-Datei existiert
- Source Agent eindeutig erkennbar ist

## Schritte

1. Suche archivierte Nachrichten unter:

   `agent-system/agents/*/archive/*.md`

2. Lies Source Agent, Target Agent und Message ID.
3. Prüfe Source-Outbox:

   `agent-system/agents/<source-agent>/outbox/`

4. Wenn keine passende Outbox-Datei existiert, erstelle eine Backfill-Datei.
5. Backfill-Datei enthält:
   - Message ID
   - Conversation ID, falls vorhanden
   - Source Agent
   - Target Agent
   - Original Target Archive Path
   - Status: archived
   - Hinweis: Backfilled from archived target message
6. Bestehende Dateien nicht überschreiben.
7. Wenn Source Agent unklar ist, GovernanceReviewRequest erstellen.

## Abschluss

Backfill ist abgeschlossen, wenn jede nachvollziehbare historische Nachricht eine Source-Outbox-Spur hat.
