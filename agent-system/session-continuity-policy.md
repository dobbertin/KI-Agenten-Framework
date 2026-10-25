# Session Continuity Policy

## Zweck

Diese Policy definiert, wie Agenten Session-übergreifend Kontext erhalten.

LLM-Sessions sind stateless. Ohne persistente Status-Datei startet jede Session bei null — der Orchestrator weiß nicht, welche Teilschritte einer Aufgabe schon erledigt sind.

Best Practice (Claude Code, LangGraph, DBOS): kritischer State als strukturierte Datei speichern, die bei Session-Start gelesen wird.

## Grundregel

Der Orchestrator pflegt eine Session-Status-Datei. Alle Agenten contribute durch Inbox-Nachrichten. Bei Session-Start wird die Status-Datei gelesen, nicht die volle Chat-Historie rekonstruiert.

## Session-Status-Datei

Pfad: `agent-system/agents/orchestrator/session-status.md`

Die Datei ist Runtime-Zustand und wird nicht committed (über `.gitignore` ausgeschlossen).

### Pflicht des Orchestrators

**Bei Session-Start**: `session-status.md` lesen bevor Aufgaben entgegengenommen werden.

**Bei jeder Statusänderung**: Datei aktualisieren — nachdem ein Agent fertig gemeldet hat, ein Teilschritt abgeschlossen ist, eine Entscheidung getroffen wurde, oder ein neuer Agent aktiviert wurde.

**Bei Session-Ende**: Datei mit aktuellem Stand aktualisieren, offene Punkte und nächste Schritte dokumentieren.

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

Der Orchestrator vergibt Task IDs (`T-NNN`) und trackt den Task-Status in der Teilschritte-Tabelle.

| Status | Bedeutung |
|---|---|
| `pending` | Task erkannt, noch nicht zugewiesen |
| `assigned` | Handoff-Prompt generiert, wartet auf Agent-Start |
| `in-progress` | Agent arbeitet am Task |
| `done` | Task abgeschlossen, Akzeptanzkriterien erfüllt |
| `blocked` | Task blockiert — Freigabe, Entscheidung oder Klärung nötig |
| `cancelled` | Task abgebrochen — nicht mehr relevant oder superseded |

Details: `agent-system/agent-communication-policy.md` Abschnitt Task-Lifecycle.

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

## Konfliktauflösung

Wenn Inbox-Nachrichten und `session-status.md` widersprüchlich sind:

1. Inbox-Nachrichten sind Quelle der Wahrheit (Agent hat aktuellsten Stand)
2. `session-status.md` wird anhand Inbox aktualisiert
3. Bei Unklarheit: User fragen

## Verboten

- Chat-Historie als einzige Kontextquelle verwenden
- `session-status.md` nicht aktualisieren nach Agent-Abschluss
- Status-Datei commiten (ist Runtime-Zustand)
- Wichtige Entscheidungen nur im Chat belassen (→ Knowledge Preservation Policy)

## Abschlussregel

Session-Kontinuität durch strukturierte Status-Datei, nicht durch Chat-Rekonstruktion. Warm Start ist Standard, Cold Start die Ausnahme.
