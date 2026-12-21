# Session Continuity Policy

## Zweck

Diese Policy definiert, wie Agenten Session-übergreifend Kontext erhalten.

LLM-Sessions sind stateless. Ohne persistente Status-Datei startet jede Session bei null — der Orchestrator weiß nicht, welche Teilschritte einer Aufgabe schon erledigt sind.

Best Practice (Claude Code, LangGraph, DBOS): kritischer State als strukturierte Datei speichern, die bei Session-Start gelesen wird.

## Grundregel

Der Orchestrator pflegt eine Session-Status-Datei. Alle Agenten contribute durch Inbox-Nachrichten. Bei Session-Start wird die Status-Datei gelesen, nicht die volle Chat-Historie rekonstruiert.

## Session-Status-Datei

Pfad: `agent-system/agents/orchestrator/session-status.md`

Die Datei ist Runtime-Zustand, aber versioniert geführt (getrackt) — die monatlichen Archiv-Dateien (§Status-Rotation) bleiben dadurch im Repo durchsuchbar.

### Pflicht des Orchestrators

**Bei Session-Start**: Head-Zone (Abschnitte „Aktueller Stand" + „Session-Plan" — d.h. alles **vor** dem „Session-Log"-Tail) plus die letzten 2 Session-Blöcke des Tails lesen — nicht die volle Datei. Der Rest des Tails ist on-demand-Speicher: durchsuchbar, wird bei Bedarf gezielt nachgeladen (grep/Select-String auf Tail + `session-status.archive-*.md`). (B1, GCR-2026-11-26-061, inkl. C-061-1 T-GOV-088-089-rev)

**Bei jeder Statusänderung**: Datei aktualisieren — nachdem ein Agent fertig gemeldet hat, ein Teilschritt abgeschlossen ist, eine Entscheidung getroffen wurde, oder ein neuer Agent aktiviert wurde.

**Bei Session-Ende**: Datei mit aktuellem Stand aktualisieren, offene Punkte und nächste Schritte dokumentieren — dabei die Head-Zone abgleichen (Vollständigkeits-Check statt Tail-Vertrauen, B2, GCR-2026-11-26-061).

### Format

```markdown
# Session Status

## Aktuelle Aufgabe
<kurze Beschreibung der übergeordneten Aufgabe>

## Teilschritte

| # | Task ID | Schritt | Agent | Status | Modus | Ordner | Datum |
|---|---------|---------|-------|--------|-------|--------|-------|
| 1 | T-001 | <schritt> | <agent> | pending/assigned/in-progress/done/blocked/cancelled | sequential/parallel | <ordner> | YYYY-MM-DD |

## Aktive Agenten
- <Agent-Name>: <was er gerade tut> (seit YYYY-MM-DD HH:MM)

## Offene Entscheidungen
- <entscheidung>: <kontext>, wer entscheidet, Status

## Decision Log
- [YYYY-MM-DD] <entscheidung>: <was wurde entschieden und warum> | Quelle: <URL/Datei/Wiki/Message-ID>

## Warnings & Gotchas
- <fallstricke, rate limits, bekannte probleme>

## Nächste Schritte
1. <priorität 1>
2. <priorität 2>
3. <priorität 3>

## Letzte Aktualisierung
YYYY-MM-DD HH:MM by Orchestrator
```

Die Head-Zone ist das verbindliche Inhaltsverzeichnis (Pointer-Index): aktive Ketten, offene Mensch-Items, Queue, MED-Zähler/-Backlog und stehende Vorgaben müssen dort vollständig stehen — was operativ gebraucht wird, darf nicht nur im Tail existieren. (B2, GCR-2026-11-26-061)

### Session-Plan-Pflicht (Session-Start)

Nach der Pflichtlektüre erstellt der Orchestrator einen kompakten **Session-Plan** im session-status (3–6 Zeilen): geplante Ketten/Tickets dieser Session, geplante maximale Spawn-Anzahl (Budget-Ableitung aus erwarteten TaskResult-Verarbeitungen), erwartete Multi-Chat-Fenster und erwartetes Handoff-Kriterium. Der Plan ist Prüfartefakt, kein Gate — Abweichungen werden im session-status dokumentiert (stehende Pflicht). Fehlender Plan ohne Begründung = Hygiene-Befund, kein Verstoß. (B2, GCR-2026-11-05-042)

**Session-Start-Inventur geparkter Arbeit (IB-022, GCR-2026-11-23-059):** Zum Session-Plan gehört eine Inventur geparkter Arbeit: (a) **geparkte TaskAssignments** — in Agenten-Inboxes liegende, nicht gestartete Aufträge mit Park-Vermerk im session-status — und (b) **parkende Mensch-Entscheide** — offene Freigaben, OQ-Batches und angefragte Overrides, die auf einen Mensch-Entscheid warten. Beide werden dem Menschen im Session-Briefing proaktiv mit Dispositions-Optionen vorgelegt (aktivieren / weiter parken mit Datum / verwerfen). Park-Vermerke dürfen nie still in den Folgestand übernommen werden — jedes geparkte Item erhält je Session-Start eine bewusste Disposition.

Die Inventur ist Prüfschritt + Briefing-Inhalt, kein zusätzliches Pflicht-Artefakt — das Format des Session-Plans (3–6 Zeilen) bleibt unverändert.

### Referenz-Anker-Stichprobe (Turnus, IB-023)

Der Orchestrator prüft **bei jedem Governance-Touch** (IMPL/Edit an `agent-system/**`) und spätestens beim Turnus-Gate (improvement-backlog-Review bzw. Monats-Rotation) **N=3–5 Referenz-Anker** auf noch-gültige Zielstellen: benannte §-Referenzen in AGENTS.md-/Policy-Dateien werden aufgelöst und die Existenz des Ziel-Abschnitts verifiziert (grep/Select-String). Auswahlverfahren: Anker der gerade editierten Datei(en) plus 2–3 weitere (Mischung). Fund → Finding-Vermerk + Fix-Ticket an den Datei-Owner bzw. Governance bei Policy-Drift; Ergebnis = 1-Zeilen-Vermerk im session-status (Datum, geprüfte Anker, Befund ok/Fund). Stichprobe, kein Vollabgleich — kein Audit-Anspruch. (GCR-2026-11-26-064)

### Status-Rotation

`session-status.md` wird rotiert, sobald sie **15.000 Bytes** überschreitet, **>1200 Zeilen** erreicht oder monatsweise — **was zuerst eintritt** (Bytes = primärer Trigger, messbar via `wc -c`; Zeilen-Schwelle = Sekundärkriterium; GCR-2026-12-21-010, adaptiert aus OWS GCR-2026-12-21-097a).

**Hot-State-Ziel: ≤ 12.000 Bytes.** Hot-State-Regel: Spawn-Logs erledigter Punkte und abgeschlossene TaskResult-Verarbeitungen werden sofort kompakt archiviert/gekürzt — nicht erst bei Rotation; die aktive Datei hält nur laufende und offene Posten plus die letzten 2 Session-Blöcke.

- **Verbleibend:** (a) neu geschriebener Header-Block „Aktueller Stand" (aktive Ketten, offene Mensch-Entscheide, Queue, MED-Zähler, Spawn-Log der laufenden Session, stehende Vorgaben) + (b) Tail-Einträge der letzten **2 Session-Blöcke** (verbindliche Kappung, GCR-2026-11-26-061 — ausreichend für Trend-Erkennung wie IB-001-Belegzählung).
- **Archiv:** ältere Einträge wandern vollständig und unverändert nach `session-status.archive-<YYYY-MM>.md` (eine Datei pro Monat, **chronologisch appended** — Rotation mitten im Monat hängt an bestehende Datei an, kein Überschreiben). Das Archiv bleibt im Repo durchsuchbar (session-status ist getrackt); dauerhaftes Wissen bleibt kanonisch im Obsidian-Wiki.
- **Mechanik:** Rotation läuft über `scripts/agent-system/rotate-session-status.sh` (Head-Zone + letzte 2 Session-Blöcke bleiben, Rest appendet ins Monatsarchiv; verweigert bei unbekannter Struktur; Header-Neuaufbau und Durable-Sweep bleiben Orchestrator-Editorial).
- **Durable-Sweep (B4, GCR-2026-11-26-061):** Bei jeder (Monats-)Archivierung prüft der Orchestrator den rotierten Bestand auf dauerhaftes Wissen (Patterns, Entscheidungen, stehende Learnings) und erstellt bei Fund eine KIR-Empfehlung an den Knowledge Agent — dauerhaftes Wissen wandert ins Wiki statt im Tagebuch zu verfallen (Routing: `knowledge-routing.md`).
- **Vermerk:** Rotations-Ereignis = 1-Zeilen-Vermerk in der aktiven Datei (Datum, Umfang, Ziel-Archiv); der Header-Block wird bei Rotation neu geschrieben, nicht archiviert.
- Rotation ist mechanische Orchestrator-Pflege (D-LOW, dokumentiert) — kein eigener GCR je Rotation.
- **Verworfen (B5, GCR-2026-11-26-061):** Die Option „Lauf-Status ins Wiki / Live-Wiki-Pointer" (T-EXP-011 V1/V2) ist verworfen — Schreibpfad-Asymmetrie (KA-exklusiv, Turnus Tage–Wochen), permanente Staleness, Zwei-Orte-Wahrheit, Pointer-Verbot für Kernpflichten (`instruction-budget-policy.md` §Pointer-Fähigkeit); Begründungskette im GCR-Draft/Archiv.

**Neustart-Nachwelle mit frischem Secret-Scan (GCR-2026-12-03-085 B4, adaptiert):** Nach Session-Neustart/Handoff läuft die Nachwelle (Rest-Tickets) erst nach einem **frischen Secret-Scan** (`git diff --cached` bzw. Staging-Prüfung auf `.env*`, Key-Material, Token-Muster) — der Neustart ersetzt keine vorherige Prüfung. Details: `agent-system/git-delegation-policy.md`.

## Fünf-Schichten-Modell

Jede Status-Aktualisierung muss diese fünf Schichten enthalten (best practice aus Production-Systemen):

1. **State Snapshot** — aktueller Stand der Teilschritte (Tabelle)
2. **Narrative Context** — 3-5 Sätze warum der State so aussieht
3. **Decision Log** — was wurde entschieden/aufgeschoben und warum, **mit Quellenangabe** (URL, Datei, Wiki-Seite, Agent-Nachricht-ID)
4. **Priority Queue** — was die nächste Session zuerst tun soll
5. **Warnings & Gotchas** — institutionelles Wissen über Fallstricke

## Pflichten aller Agenten

Alle Agenten müssen nach Aufgabenabschluss:

1. **Inbox-Nachricht an Orchestrator** — was wurde getan, was ist offen, was ist blockiert, **welche Quellen wurden genutzt**
2. **Status-Update-Vorschlag** — kurze Zusammenfassung für `session-status.md` in der Inbox-Nachricht
3. **Offene Entscheidungen** — explizit markieren wenn menschliche Freigabe nötig ist
4. **Quellen** — externe Recherche (URL), Wiki-Seiten, Dateien, andere Agent-Nachrichten (Message-ID) als Referenz angeben

Der Orchestrator aggregiert die Inbox-Nachrichten und aktualisiert `session-status.md`.

## Warm Start vs Cold Start

**Warm Start**: Session-Start mit `session-status.md` → Orchestrator kennt Aufgabe, Teilschritte, offene Entscheidungen, nächste Schritte. Sofort produktiv.

**Cold Start**: Keine `session-status.md` vorhanden → Orchestrator fragt User nach Aufgabenbeschreibung, erstellt neue Status-Datei.

## Task-Lifecycle

Der Orchestrator vergibt Task IDs (`T-NNN`) und trackt den Task-Status in der Teilschritte-Tabelle. Status-Werte: `pending`, `assigned`, `in-progress`, `done`, `blocked`, `cancelled`.

Details (Tabelle + Übergänge): `agent-system/message-catalog.md` §Task-Lifecycle.

## Audit-Log

Der Orchestrator dokumentiert im `session-status.md` pro Agent-Run:

- Agent-Name
- Task ID
- Start-Zeit
- Ende-Zeit
- Ergebnis (done/blocked/cancelled)
- betroffene Dateien
- Retry-Nummer (falls zutreffend)
- Subagent-Spawns: Spawn-Log-Einträge (Profil, fg/bg, Modus, Verifikations-Spawn-Kennzeichnung) — Details `agent-system/subagent-orchestration-policy.md`

Dies ermöglicht Nachverfolgbarkeit von Agentenläufen über Sessions hinweg.

## Kontext-Budget-Regel (proaktiver Handoff)

Der Orchestrator behandelt Kontext als **Budget-Ressource** (B4, GCR-2026-11-05-042):

- Vor Start eines neuen schweren Tickets (Implementierung, Multi-QS-Welle) wird geprüft, ob das Ticket voraussichtlich bis zu einem sauberen Checkpoint innerhalb der Rest-Kapazität reicht; wenn nein → sauberer Handoff-Punkt zuerst.
- **Proaktive Handoff-Schwelle:** ab ~70 % Kontext-Verbrauch wird kein neues großes Arbeitspaket mehr begonnen — die Session bereitet den Handoff-Punkt vor (Handoff-Prompt erst bei 0 laufenden Spawns; `subagent-orchestration-policy.md` §Spawn-Regeln B1: Freeze verhindert neue Spawns nach Schwelle).
- Über der Schwelle bleiben kleine Abschluss-Schritte erlaubt: Verarbeitung wartender TaskResults, delegierter Commit, session-status-Pflege, Briefings — sie sind der Weg zum sauberen Handoff-Punkt, nicht neue Arbeit.
- **Endwellen-Sequenz (GCR-2026-11-26-065; Mensch-Vorgabe „Arbeitspaket definieren, Agenten starten, Agenten-Run abwarten, neue Orchestrator-Session"):**
  Bei Kontext-Annäherung (~70 %-Schwelle) gilt: (a) der Orc definiert und startet **ein letztes abgeschlossenes Arbeitspaket** als Endwelle — sie ist ausdrücklich erlaubt und schließt laufende Entscheide sauber ab; der Spawn-Freeze (B1) bindet alle weiteren neuen Aktivierungen erst ab Endwellen-Start.
  (b) Danach **keine neuen Pakete** mehr — nur noch Ergebnis-Verarbeitung.
  (c) TaskResults der Endwelle werden **vollständig abgewartet und verarbeitet** (Verifikation, decision-log, Archivierung).
  (d) **Dann** erfolgt der Session-Handoff — bei 0 laufenden Spawns und mit sauberem Session-Plan für die Folge-Session.
  Klarstellung: ~70 %-Schwelle, 0-Spawn-Kriterium und Freeze-Mechanik (B1, E-1–E-3) bleiben unverändert — dieser Absatz definiert nur die Sequenz zwischen Schwellen-Erreichen und Handoff-Vollzug.
- Die Schwelle ist **Richtwert, kein hartes Gate** (Selbsteinschätzung des Agenten, keine externe Messung); eine ticket-basierte Rest-Heuristik ist als dokumentierte Ergänzung zulässig, nicht als Ersatz.

## Konfliktauflösung

Wenn Inbox-Nachrichten und `session-status.md` widersprüchlich sind:

1. Inbox-Nachrichten sind Quelle der Wahrheit (Agent hat aktuellsten Stand)
2. `session-status.md` wird anhand Inbox aktualisiert
3. Bei Unklarheit: User fragen

## Verboten

- Chat-Historie als einzige Kontextquelle verwenden
- `session-status.md` nicht aktualisieren nach Agent-Abschluss
- `session-status`-Einträge löschen statt archivieren — Rotation nur nach §Status-Rotation
- Wichtige Entscheidungen nur im Chat belassen (→ Knowledge Preservation Policy)

## Abschlussregel

Session-Kontinuität durch strukturierte Status-Datei, nicht durch Chat-Rekonstruktion. Warm Start ist Standard, Cold Start die Ausnahme.
