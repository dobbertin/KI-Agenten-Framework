# Agent Message Delivery Model

## Zweck

Dieses Dokument beschreibt das verbindliche Zustellmodell für Agenten-Nachrichten.

## Grundregel

Jede Agent-zu-Agent-Nachricht muss auf Sender- und Empfängerseite nachvollziehbar sein.

## Zustellung

Beim Senden gilt:

1. Erstelle eine Nachricht in der Source-Outbox.
2. Erstelle eine Zustellkopie in der Target-Inbox.
3. Beide Dateien enthalten dieselbe Message ID.
4. Beide Dateien enthalten dieselbe Conversation ID, falls sie Teil einer Unterhaltung sind.
5. Die Target-Inbox-Nachricht erhält Status: new.
6. Die Source-Outbox-Nachricht bleibt als Sendenachweis erhalten.

## Verarbeitung

Beim Verarbeiten gilt:

1. Target Agent liest Target-Inbox-Nachricht.
2. Target Agent verarbeitet die Aufgabe.
3. Bei Erfolg: Status done.
4. Target-Inbox-Nachricht nach Target-Archive verschieben.
5. Bei Blocker: Status blocked und Nachricht bleibt in Target-Inbox.
6. Bei Antwortbedarf: neue Nachricht an Source-Agent-Inbox erstellen.

## Kein done-Ordner

Es gibt keinen `done/`-Ordner.

Erledigte Nachrichten liegen in `archive/` mit Status done.
