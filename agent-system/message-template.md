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
- Live-Ops-Freigabe: (optional; nur TaskAssignments — z.B. `Klasse A+B` bzw. ein projektseitig definiertes Autonom-Profil; leer/none = keine Live-Ops delegiert. In Projekten mit instanziierten Ops-Klassen-Policies: Freigabe-Sonderrechte als **maschinenprüfbare Token** deklarieren — Format `key: allowed(<scope>)`, z.B. `testobject-crud: allowed(jml/e2e-testobjekte)`, `temporary-test-membership: allowed(<gate-gruppe>, purpose=gate-probe)`, `target-residue-cleanup: allowed(<test-objekte>)`; Sonderrechte gelten nur innerhalb des benannten Scopes mit Rückbau-im-Ticket (GCR-2026-12-01-079 + GCR-2026-12-14-091, adaptiert))
- Git-Freigabe: (optional; nur TaskAssignments — z.B. `commit+push (Arbeitsbranch <name>)`; leer/none = keine Git-Schreib-Delegation; Regime: `agent-system/git-delegation-policy.md`, GCR-2026-10-27-027. **In Subagent-TaskAssignments nur die Standardform `none (Orc-Zentralcommit)` gültig** — ein delegierender Wert ist ein Assignment-Fehler → `blocked`, Subagent-Deltas committet zentral der Orchestrator, GCR-2026-12-01-080)
- Task-Klasse: (Pflicht nur bei TaskAssignments — Klasse aus `agent-system/agent-workflow-chains.md`, z.B. `repo-artifact`; bei anderen Message-Types entfällt das Feld. Im TaskResult optionaler Echo der Klasse zur Verifikation)
- Empfohlene Skills: (optional; nur TaskAssignments — passende Skill-Namen aus `agent-system/skill-index.md` bei Profil-Match, sonst `none`; bei anderen Message-Types entfällt das Feld — GCR-2026-11-23-051)
- Erwartetes TaskResult-Namensmuster: (Pflicht nur bei TaskAssignments — benennt das erwartete Namensmuster der TaskResult-Antwort; Pflicht-Elemente: Typ-Token-Infix + Task-ID, Muster z.B. `YYYYMMDD-HHMMSS-from-<source-agent>-to-orchestrator-taskresult-<taskid>-<topic>.md`. Muster statt exaktem Dateinamen, da der Timestamp erst bei Versand bekannt ist; bei anderen Message-Types entfällt das Feld — GCR-2026-10-27-026)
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

## Entscheidungen mit D-Klasse (konditional)

Pflicht nur wenn die Nachricht **Entscheidungs-Anforderungen an den Menschen** enthält (OQ, Entscheidungs-Briefing, Freigabe-Anfrage). **Je Entscheidung** ein Eintrag — nicht je Nachricht (eine Nachricht kann Entscheide unterschiedlicher Klasse enthalten):

- `D-Klasse:` LOW / MED / HIGH
- Entscheidung: <kurze Formulierung>
- Begründung: <1 Zeile — Tragweite, Reversibilität, Domain-Bezug>

Regime und Klassen-Definitionen: `agent-system/decision-classification-policy.md` (GCR-2026-10-28-035).

Pflicht-Deklarationszeile je Entscheidungs-Briefing an den Menschen (Vollform) — im Format-Block unter den D-Klasse-Feldern:

- `Alltagssprache-Gegenprobe:` `durchgeführt` — je Option: 1-Satz-Laien-Test bestanden.

Geltung (GCR-2026-11-23-057): Die Zeile gilt **nur für Entscheidungs-Briefings an den Menschen (Vollform)** — Kurzform-Briefings „mechanische Bestätigung" und Fachagenten-TaskResults/OQ-Blöcke sind ausgenommen. Die Zeile ist sichtbares Prüfartefakt im Briefing-Block: ihr Fehlen ist ein sofort erkennbarer Format-Verstoß (analog fehlender D-Klasse-Tag). Kein neuer Text-Inhalt — nur die Deklaration, dass die bestehende Faustregel (`agents/orchestrator/AGENTS.md` §Entscheidungs-Briefing) angewendet wurde.

## Autonome Entscheidungen (D-LOW)

**Pflicht-Sektion in jedem `TaskResult`** — immer vorhanden, Inhalt `keine` erlaubt. Je autonomer LOW-Entscheidung ein Eintrag:

- Entscheidung: <was wurde entschieden>
- Begründung: <1 Zeile — warum D-LOW; bei konventionsgebundenen Namen: Konventionsquelle zitieren (Datei+§/Konventions-ID)>

Der Orchestrator sichtet diese Sektion bei jedem TaskResult-Eingang und überträgt die Einträge ins Kontroll-Log `agent-system/decision-log/<YYYY-MM>.md` (via `scripts/agent-system/append-decision.sh`). Regime: `agent-system/decision-classification-policy.md` Pflichten 2/5/7.

## Autonome MED-Entscheide (Subdomain)

**Pflicht-Sektion in jedem `TaskResult`** — immer vorhanden, Inhalt `keine` erlaubt. Autonome MED-Entscheide sind **nur** in den gelisteten Subdomains `SD-1`/`SD-2`/`SD-3` erlaubt (harte Obergrenze, nicht auslegbar — Liste wörtlich: `agent-system/decision-classification-policy.md` §MED-Autonomie-Regime B1). Je autonomem MED-Entscheid ein Eintrag:

- Entscheidung: <was wurde entschieden>
- Begründung: <1 Zeile — warum der Entscheid eindeutig der Subdomain zugehört>
- Subdomain-Tag: `SD-1` / `SD-2` / `SD-3`
- Rückbau-Hinweis: <wie der Entscheid zurückgedreht wird>

Der Orchestrator prüft den Subdomain-Abgleich mechanisch, überträgt je Eintrag eine Zeile `MED-auto (SD-n)` ins Kontroll-Log `agent-system/decision-log/<YYYY-MM>.md` (via `scripts/agent-system/append-decision.sh`) und meldet die Entscheide aktiv im nächsten Briefing-Block „Autonome MED-Entscheide (Kurz-Review)" — der Mensch kann rückwirkend vetoes (Korrektur-Eintrag `revoked`). Regime: `agent-system/decision-classification-policy.md` §MED-Autonomie-Regime (GCR-2026-11-16-043).

## Mensch-Action-Items (optional)

SSOT-Sektion für Action-Items, die der **Mensch selbst ausführen** soll (GCR-2026-10-27-029). Jedes Item muss ohne Rückfrage und ohne Quell-Lektüre ausführbar sein — Pflicht-Format je Item:

1. **Was:** konkrete Handlung in einem Satz.
2. **Wie:** copy-paste-fähige Kommandos mit vollständigen Pfaden und Ziel-Host/Shell (z.B. ein konkreter, vollständig ausgeschriebener Cleanup- oder Deploy-Befehl inklusive Ziel-Host), keine Platzhalter ohne konkreten Vorschlag.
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

**Evidenz-Pflicht-Prinzip (GCR-2026-12-14-090, adaptiert):** Evidenz-Artefakte (Screenshots, Test-Läufe, Logs, Hash-Listen) liegen **nie in runner-eigenen Output-Verzeichnissen**, die der Runner je Lauf selbst leert (z. B. Playwright `test-results/`) — projektseitiges Evidenzverzeichnis (z. B. `test-artifacts/`) deklarieren und im TaskResult per Pfad nachweisen.

## Assumptions

- 

## Open Questions

- 

## Risks

- 

## Recommended Next Step

State the next concrete step.

## DelegationRequest-Pflichtfelder (nur Message-Type `DelegationRequest`)

Zusätzlich zu den Standard-Metadaten gelten für `DelegationRequest` (Fachagent → Orchestrator; Regelwerk: `agent-system/delegation-request-policy.md`, GCR-2026-11-16-044) diese Pflichtfelder:

- `Parent-Task-ID` — laufendes Assignment, aus dem delegiert wird (Request ohne Parent-Kontext = Ablehnung)
- `Teil-Arbeitspaket` — Ziel + Scope + Akzeptanzkriterien/DoD (ein Paket je Request)
- `Affected Files (Paket)` — ⊆ Parent-Affected-Files, disjunkt zu den übrigen Parent-Paketen
- `Parallelisierbarkeit` — `parallel` (Default) oder `sequentiell-nach: <Request-/Kind-Task-ID>` mit benannter Abhängigkeit
- `Gewünschtes Profil/Rolle` — `kiaf-<profil>` / Rollen-Name für Multi-Chat / `Orc-Wahl`
- `Begründung / Kontext-Druck` — warum Delegation statt Direktbearbeitung
- `Benötigte Freigaben` — `Live-Ops (Klasse …)` / `Git` / `keine` (Deckelung §B5 der Policy)
- `Ergebnis-Rückfluss-Ziel` — `orc` (Default) oder `parent` (nur Chat-Parent, begründungspflichtig)
- `Context-Excerpt` — Auszugs-Format §B4 der Policy
- `Modus-Wunsch` — `fg` / `bg` (Orc entscheidet)
