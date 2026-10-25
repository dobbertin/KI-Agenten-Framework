# Message Routing Checklist

## Vor dem Senden

- Source Agent bestimmt?
- Target Agent bestimmt?
- Message Type bestimmt?
- Message ID erstellt?
- Conversation ID gesetzt?
- Source-Outbox-Datei erstellt?
- Target-Inbox-Datei erstellt?
- Target-Inbox-Datei per Datei-Listing physisch verifiziert (nicht nur Schreib-Erfolg angenommen)?
- Bei Handoff-Batch: alle Zustellkopien verifiziert, bevor Prompts ausgehändigt werden?
- Beide Dateien enthalten dieselbe Message ID?
- Status der Target-Inbox: new?

## Beim Verarbeiten

- Message ID erhalten?
- Status aktualisiert?
- Bei Erfolg Status done gesetzt?
- Target-Inbox nach archive/ verschoben?
- Bei Blocker Status blocked gesetzt?
- Bei Folgearbeit neue Nachricht erstellt?
- Source-Outbox unverändert erhalten?

## Abschluss

Eine Nachricht ist sauber verarbeitet, wenn:

- Target-Inbox nicht mehr offen ist
- Target-Archive die verarbeitete Nachricht enthält
- Source-Outbox als Sendenachweis existiert
- Folgeaufgaben eigene Nachrichten haben
