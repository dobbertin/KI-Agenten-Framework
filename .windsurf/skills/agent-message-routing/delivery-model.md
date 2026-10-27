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
4. Target-Inbox-Nachricht nach Target-Archive **verschieben** — nicht kopieren: ein verarbeitetes Original darf nicht als Stale-Original in `inbox/` verbleiben (GCR-2026-10-27-008).
5. Bei Blocker: Status blocked und Nachricht bleibt in Target-Inbox.
6. Bei Antwortbedarf: neue Nachricht an Source-Agent-Inbox erstellen.

## Verifikation beim Senden

Die Verifikationspflicht ist doppelt angelegt:

1. **Source Agent:** verifiziert per Datei-Listing, dass die Target-Inbox-Datei physisch existiert **und in der korrekten Target-Inbox liegt** — `agent-system/agents/<target-agent>/inbox/`, nicht das eigene `archive/`, die eigene `inbox/` oder ein anderes Agenten-Verzeichnis (Ziel-Adress-Check, GCR-2026-10-27-008). Schreib-Erfolg allein gilt nicht als Zustellnachweis. Pflicht für TaskAssignments und alle Nachrichten mit Handlungspflicht; bei Info-Notizen ohne Handlungspflicht genügt ein stichprobenartiger Check.
2. **Orchestrator:** verifiziert zusätzlich vor Aushändigung eines Handoff-Prompts per Datei-Listing, dass die Target-Inbox-Kopie physisch existiert. Bei einem Handoff-Batch müssen alle Zustellkopien des Batchs verifiziert sein, bevor irgendein Prompt des Batchs ausgehändigt wird.

## Fehlerfall: fehlende Target-Inbox-Kopie

Fehlt die Target-Inbox-Kopie bei Arbeitsbeginn, existiert aber eine passende Source-Outbox-Datei:

1. Der Target Agent darf auf Basis der Source-Outbox-Datei arbeiten.
2. Die Abweichung muss im TaskResult verbindlich gemeldet werden.
3. Der Orchestrator stellt die Kopie nach: als neue Datei in die Target-Inbox (Status: new). Hat das Target bereits verarbeitet, legt er die Kopie direkt ins Target-Archive mit Vermerk „nachträglich zugestellt".

Die Zwei-Kopien-Pflicht bleibt verbindlich — der Fallback ist ein dokumentierter Fehlerfall, keine Abschwächung des Delivery Models.

Erweitert durch R2/R2b (beidseitiger Verlust, Hash-Pflicht) — siehe nächster Abschnitt.

## Durability- und Integritätsregeln (GCR-2026-10-27-008)

### R1 Edit-Freeze

Nach verifizierter Zustellung (Delivery-Check) ist eine Nachricht eingefroren. Korrekturen erfolgen niemals als nachträglicher Einzel-Edit einer Kopie, sondern:

- als neue Nachricht mit Related Message ID auf die Original-ID (Message-Type `Addendum`), und/oder
- durch Status `superseded` auf der ersetzten Kopie (Mailbox-Lifecycle der `agent-communication-policy.md`).

Der R2-Backfill — eine neue physische Datei mit identischem Inhalt — ist kein Edit im R1-Sinn.

### R2 Lost-Assignment-Recovery

- Assignment fehlt in der Target-Inbox, die Source-Outbox-Kopie existiert → Backfill aus der Source-Outbox mit Vermerk „nachträglich zugestellt" (hash-/byte-identisch, siehe R2b).
- Beidseitiger Verlust (Source-Outbox **und** Target-Inbox) → Task `blocked`. Rekonstruktion aus `session-status.md` nur mit explizitem Vermerk, kein Regelfall.

### R2b Assignment-Hash

Der Orchestrator dokumentiert den SHA256 der Target-Inbox-Zustellkopie im Spawn-Log (Delivery-Check). Ein R2-Backfill muss hash-/byte-identisch zur Source-Outbox-Datei sein; bei Abweichung kein stiller Backfill, sondern Befund-Meldung (Spawn-Log + Nachricht an den Orchestrator).

### Selbst-Archivierung (Subagenten)

Der Subagent verschiebt sein verarbeitetes TaskAssignment nach erfolgreichem Zwei-Kopien-TaskResult-Versand selbst in die eigene `archive/` — nur das eigene Assignment, nie andere Inbox-Nachrichten. Die Orchestrator-Gegenprobe bei TaskResult-Eingang bleibt Pflicht (`agent-system/subagent-orchestration-policy.md` §Inbox-First-Ablauf Schritt 5).

### Persistenz (R3, GCR-2026-10-27-008, Mensch-Entscheid OQ-1)

Naming-Convention mit Typ-Token `<msgtype>` im Dateinamen (`agent-system/agent-communication-policy.md` §Message File Naming). `.gitignore`-Negationsmuster committed `*-taskassignment-*`, `*-taskresult-*`, `*-reviewrequest-*`, `*-addendum-*`; InfoNotizen dürfen lokal bleiben. Altbestand ohne Typ-Token bleibt ignored (bewusst akzeptiert).

## Absenz-Protokoll — „nicht gefunden" ist ein Befund, keine Vermutung (GCR-2026-10-27-008)

Gilt auf Reader-Seite für alle Agenten inkl. Orchestrator. Bevor das Nichtvorhandensein einer erwarteten Nachricht (z.B. TaskResult, Zustellkopie) gemeldet wird, sind beide Schritte Pflicht:

1. **2× physisches Listing der Ziel-Inbox mit Mindest-Abstand** — zwischen beiden Listings liegt mindestens ein weiterer Arbeitsschritt; zwei Listings direkt hintereinander erfüllen die Pflicht nicht.
2. **Repo-weiter Glob über alle Mailboxen**: `agent-system/agents/*/{inbox,outbox,archive}/*<taskid>*` — erkennt Fehl-Ablagen (falsche Target-Inbox, `archive/` statt `inbox/`, nur-Outbox-Zustellung).

Erst nach beiden Schritten darf Absenz behauptet werden; beide Schritte sind im TaskResult zu dokumentieren (Listing-Ergebnisse + Glob-Ergebnis).

**Nicht-Ersatz-Notiz:** Das Protokoll reduziert Fehl-Absenzbefunde, ersetzt aber nicht die Root-Cause-Diagnose der zugrunde liegenden Ursache (z.B. transiente Unsichtbarkeit); ursächliche Belege bleiben eigenständig zu dokumentieren.

## Kein done-Ordner

Es gibt keinen `done/`-Ordner.

Erledigte Nachrichten liegen in `archive/` mit Status done.
