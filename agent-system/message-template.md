# Agent Message Template

Use this template for agent-to-agent communication.

## Template

# Agent Message: <short-title>

File Naming: Dateiname = Message ID + `.md` — `YYYYMMDD-HHMMSS-from-<source-agent>-to-<target-agent>-<msgtype>-<short-topic>.md` (`<msgtype>` = Message-Type als lowercase-Token; `agent-communication-policy.md` §Message File Naming).

Pfadkonvention: Alle Pfadangaben in der Nachricht (Source Outbox Path, Target Inbox Path, Related/Affected Files) sind relativ zum Projekt-Repository.

## Metadata

- Message ID:
- Conversation ID:
- Task ID:
- Message Type:
- Source Agent:
- Target Agent:
- Created:
- Priority: low / medium / high / critical
- Status: new / in-progress / blocked / done / archived / cancelled / superseded
- Human Approval Required: yes / no / unclear
- Live-Ops-Freigabe: (optional; nur TaskAssignments in Projekten mit Ops-Klassen-Policy — z.B. `Klasse A`, `A+`; leer/none = keine Live-Ops delegiert)
- Git-Freigabe: (optional; nur TaskAssignments — z.B. `commit+push (Arbeitsbranch <name>)`; leer/none = keine Git-Schreib-Delegation; Regime: `agent-system/git-delegation-policy.md` — Opt-in, im Quell-Framework nicht aktiv)
- Task-Klasse: (Pflicht nur bei TaskAssignments — Klasse aus `agent-system/agent-workflow-chains.md`, z.B. `repo-artifact`; bei anderen Message-Types entfällt das Feld. Im TaskResult optionaler Echo der Klasse zur Verifikation)
- Erwartetes TaskResult-Namensmuster: (Pflicht nur bei TaskAssignments — benennt das erwartete Namensmuster der TaskResult-Antwort; Pflicht-Elemente: Typ-Token-Infix + Task-ID, Muster z.B. `YYYYMMDD-HHMMSS-from-<source-agent>-to-orchestrator-taskresult-<taskid>-<topic>.md`. Muster statt exaktem Dateinamen, da der Timestamp erst bei Versand bekannt ist; bei anderen Message-Types entfällt das Feld — GCR-2026-10-27-008)
- Source Outbox Path:
- Target Inbox Path:
- Related Message ID:

## Context

Briefly explain why this message exists.

## Requested Action

Describe exactly what the target agent should do.

## Expected Output

Describe the expected result.

## Ergebnis / Findings (optional)

Optionaler Abschnitt für Ergebnis-Meldungen (z.B. `TaskResult`): Findings, Belege, Abweichungen — mit Datei-/Zeilen-Referenzen wo möglich.

## Mensch-Action-Items (optional)

SSOT-Sektion für Action-Items, die der **Mensch selbst ausführen** soll (GCR-2026-10-27-008). Jedes Item muss ohne Rückfrage und ohne Quell-Lektüre ausführbar sein — Pflicht-Format je Item:

1. **Was:** konkrete Handlung in einem Satz.
2. **Wie:** copy-paste-fähige Kommandos mit vollständigen Pfaden und Ziel-Host/Shell (z.B. `ssh <host> "rm ~/<projekt>/.escrow-transit-<taskid>.xml"`), keine Platzhalter ohne konkreten Vorschlag.
3. **Warum (1 Satz):** Grund/Risiko bei Nicht-Ausführung (z.B. „secret-trägend", „Müll").
4. **Erwartetes Ergebnis:** wie der Mensch Erfolg erkennt (z.B. „kein Output = Erfolg", „Datei weg").
5. **Quittierung:** was der Mensch zurückmeldet bzw. was der Agent danach nachpflegt (z.B. Registry-Vermerk).

Scope: nur Mensch-**Ausführungs**-Items (Taten auf Hosts/Dateien). Agent-interne Freigabe-Anfragen sind nicht im Scope; Freigabe-/Richtungs-Entscheide an den Menschen → Entscheidungs-Briefing (Taten → dieses Format, Entscheide → Entscheidungs-Briefing). Bei mehreren Dateien/Hosts: ein Item je Einheit oder nummerierte Kommandoliste.

## Related Files

-

## Affected Files

Dateien die voraussichtlich geändert werden (für Konfliktprüfung bei parallelen Agenten):

-

## Knowledge Routing

If this message involves durable knowledge, suggest one:

- project-wiki
- domain-wiki
- agent-knowledge-wiki
- agent-system
- not applicable
- unclear

## Source / Evidence

List sources, references, logs, files, or observations.

## Assumptions

-

## Open Questions

-

## Risks

-

## Recommended Next Step

State the next concrete step.
