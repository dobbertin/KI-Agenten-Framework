# Message Routing Checklist

## Vor dem Senden

- Source Agent bestimmt?
- Target Agent bestimmt?
- Message Type bestimmt?
- Message ID erstellt?
- Conversation ID gesetzt?
- Source-Outbox-Datei erstellt?
- Target-Inbox-Datei erstellt?
- Target-Inbox-Datei per Datei-Listing physisch verifiziert — und liegt sie in der **korrekten** Target-Inbox (`agent-system/agents/<target-agent>/inbox/`, nicht eigenes `archive/`, eigene `inbox/` oder ein anderes Agenten-Verzeichnis)? Schreib-Erfolg allein gilt nicht.
- Bei Handoff-Batch: alle Zustellkopien verifiziert, bevor Prompts ausgehändigt werden?
- Beide Dateien enthalten dieselbe Message ID?
- Dateiname folgt der Naming-Convention mit Typ-Token als **Infix** (`...-to-<dst>-<msgtype>-<short-topic>.md` — z.B. `-taskresult-<topic>`, nicht die Suffix-Form `...-<topic>-taskresult.md`)?
- Bei TaskAssignment/Subagent-Spawn: SHA256 der Target-Inbox-Zustellkopie für das Spawn-Log ermittelt (R2b)?
- Status der Target-Inbox: new?

## Beim Verarbeiten

- Message ID erhalten?
- Vor „nicht gefunden"-Befund: Absenz-Protokoll aus `delivery-model.md` ausgeführt (2× Inbox-Listing mit Mindest-Abstand + repo-weiter Glob `agent-system/agents/*/{inbox,outbox,archive}/*<taskid>*`) und im TaskResult dokumentiert?
- Status aktualisiert?
- Bei Erfolg Status done gesetzt?
- Target-Inbox nach archive/ **verschoben** — nicht kopiert (kein verarbeitetes Original bleibt in `inbox/` zurück)? (Subagent: eigenes verarbeitetes TaskAssignment nach erfolgreichem TaskResult-Versand selbst archiviert — nur das eigene)
- Bei Blocker Status blocked gesetzt?
- Bei Folgearbeit neue Nachricht erstellt?
- Source-Outbox unverändert erhalten?
- Edit-Freeze beachtet — gelieferte Nachricht nicht nachträglich editiert (Korrektur = neue Nachricht oder `superseded`)?

## Abschluss

Eine Nachricht ist sauber verarbeitet, wenn:

- Target-Inbox nicht mehr offen ist
- Target-Archive die verarbeitete Nachricht enthält
- Source-Outbox als Sendenachweis existiert
- Folgeaufgaben eigene Nachrichten haben
