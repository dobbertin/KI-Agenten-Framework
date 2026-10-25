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

## Verifikation beim Senden

Die Verifikationspflicht ist doppelt angelegt:

1. **Source Agent:** verifiziert per Datei-Listing, dass die Target-Inbox-Datei physisch existiert. Schreib-Erfolg allein gilt nicht als Zustellnachweis. Pflicht für TaskAssignments und alle Nachrichten mit Handlungspflicht; bei Info-Notizen ohne Handlungspflicht genügt ein stichprobenartiger Check.
2. **Orchestrator:** verifiziert zusätzlich vor Aushändigung eines Handoff-Prompts per Datei-Listing, dass die Target-Inbox-Kopie physisch existiert. Bei einem Handoff-Batch müssen alle Zustellkopien des Batchs verifiziert sein, bevor irgendein Prompt des Batchs ausgehändigt wird.

## Fehlerfall: fehlende Target-Inbox-Kopie

Fehlt die Target-Inbox-Kopie bei Arbeitsbeginn, existiert aber eine passende Source-Outbox-Datei:

1. Der Target Agent darf auf Basis der Source-Outbox-Datei arbeiten.
2. Die Abweichung muss im TaskResult verbindlich gemeldet werden.
3. Der Orchestrator stellt die Kopie nach: als neue Datei in die Target-Inbox (Status: new). Hat das Target bereits verarbeitet, legt er die Kopie direkt ins Target-Archive mit Vermerk „nachträglich zugestellt".

Die Zwei-Kopien-Pflicht bleibt verbindlich — der Fallback ist ein dokumentierter Fehlerfall, keine Abschwächung des Delivery Models.

## Kein done-Ordner

Es gibt keinen `done/`-Ordner.

Erledigte Nachrichten liegen in `archive/` mit Status done.
