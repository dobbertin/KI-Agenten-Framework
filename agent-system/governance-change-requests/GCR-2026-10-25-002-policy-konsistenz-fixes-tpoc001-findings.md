# Governance Change Request: Policy-Konsistenz-Fixes aus T-POC-001-Findings

## Metadata

- Date: 2026-10-25
- Proposed By: Orchestrator Agent (Findings gemeldet von kiaf-explore-Subagenten, Tasks T-POC-001a/b)
- Affected Area: Mailbox-/Messaging-Regelwerk (Dokumentationskonsistenz)
- Affected Files:
  - `agent-system/agent-communication-policy.md` (Message-Type-Liste, Verifikationspflicht)
  - `.windsurf/skills/agent-message-routing/delivery-model.md` (Terminologie, Verifikationspflicht)
  - `agent-system/message-template.md` (Findings-/Ergebnis-Feld)
  - optional: `agent-system/agents/github/` (fehlendes README.md)
- Status: Accepted (adopt)
- Governance Review: abgeschlossen 2026-10-25 (KI-Governance Agent, Task T-GOV-002) — Empfehlung: **adopt**
- Human Approval Required: Yes

## Problem

Die PoC-Subagenten fanden vier dokumentierte Inkonsistenzen im Messaging-Regelwerk — alle klein, aber agentenverwirrend, weil zwei autoritative Dokumente widersprüchliche oder unvollständige Vorgaben machen:

### Finding A — Terminologie `TaskAssignment` vs. `TaskRequest` (F-1 aus T-POC-001a + erweitert durch T-POC-001b)

- `delivery-model.md` Z. 38 verwendet „TaskAssignments"; die Message-Type-Liste in `agent-communication-policy.md` Z. 64–76 enthält `TaskRequest` — nicht `TaskAssignment`.
- Zusätzlich (Fund T-POC-001b): **`TaskResult` fehlt ebenfalls in der Policy-Typenliste** — obwohl `TaskResult` der häufigste produktive Message-Type ist (verwendet in kiaf-explore/AGENTS.md Z. 13/21, Subagent-Profil, delivery-model.md Z. 38).
- Folge: Ein Agent, der die Policy als verbindlich liest, weiß nicht, ob `TaskAssignment`/`TaskResult` legale Types sind.

### Finding B — Verifikationspflicht divergent zugeordnet (F-2 aus T-POC-001a)

- `agent-communication-policy.md` Z. 255: „der Orchestrator verifiziert" die Target-Inbox-Kopie.
- `delivery-model.md` Z. 37: „Der Source Agent verifiziert" die Zustellung.
- Folge: Verantwortung unklar — wer führt den Delivery-Check im Normalbetrieb durch? (Im Multi-Chat-Workflow verifiziert der Orchestrator nach orchestrator/AGENTS.md Schritt 2; die Skill-Doku sagt etwas anderes.)

### Finding C — Kein Findings-/Ergebnis-Feld im message-template (Fund T-POC-001b)

- `message-template.md` definiert Context, Requested Action, Expected Output, Source/Evidence, Risks — aber keinen dedizierten „Ergebnis/Findings"-Abschnitt.
- Profile/AGENTS.md fordern „Findings/Abweichungen" als TaskResult-Inhalt (kiaf-explore-Profil Z. 39–40; Governance-TaskResults verwenden eigene Findings-Sektionen).
- Folge: Jeder Agent bildet Findings ad hoc auf unterschiedliche Felder ab (Source/Evidence, Risks, eigene Sektionen) — erschwert maschinelle/menschliche Auswertung.

### Finding D — github-Agent ohne README.md (F-3 aus T-POC-001a, kosmetisch)

- `agent-system/agents/github/` ist der einzige Agent-Ordner ohne `README.md` (kiaf-explore hat ebenfalls keines, ist aber PoC-Status). Optional mitfixbar.

## Proposed Change

Kleine Dokumentations-Fixes, kein Verhaltenswechsel:

1. **Terminologie kanonisieren:** Eine Benennung pro Nachrichtenart festlegen — Vorschlag: `TaskAssignment` (Auftrag) + `TaskResult` (Ergebnis) als kanonische Types; `TaskRequest` entweder als Alias deklarieren oder ersetzen. Betroffen: Policy-Typenliste + delivery-model.md.
2. **Typenliste ergänzen:** `TaskResult` und `TaskAssignment` in die Message-Type-Liste der Policy aufnehmen.
3. **Verifikationspflicht eindeutig zuordnen:** Eine Verantwortung festlegen — Vorschlag: **Source Agent verifiziert die eigene Zustellung** (Zwei-Kopien-Pflicht), Orchestrator verifiziert zusätzlich bei Handoff-Batches (Delivery-Check im Multi-Chat-Workflow). Policy + delivery-model.md angleichen.
4. **Findings-Sektion ins Template:** Optionaler Abschnitt `## Ergebnis / Findings` in `message-template.md` aufnehmen (nur für TaskResult-typische Nachrichten relevant).
5. Optional: `agent-system/agents/github/README.md` nachziehen (Muster anderer Agenten).

## Reasoning

- Alle vier Findings sind belegt (Zeilenangaben durch unabhängige Subagent-Läufe T-POC-001a + T-POC-001b doppelt verifiziert).
- Doku-Konsistenz ist Verhaltensgrundlage: Agenten lesen diese Dateien als Regeln — Widersprüche erzeugen Interpretationsvarianz.
- Bündelung in einem GCR: alle Findings betreffen dieselbe Dateien-Gruppe (Policy + delivery-model + template), ein Review-Durchlauf reicht.

## Affected Agents

- Alle Agenten mit Mailbox (17 + kiaf-explore): einheitliche Typenliste + Verifikationsverantwortung
- kiaf-explore + künftige Subagenten: Findings-Feld direkt relevant
- Governance (Review), Knowledge Agent (bei Umsetzung ggf. Wiki-Hinweis)

## Affected Workflows

- `.windsurf/workflows/agent-send-message.md` + `agent-process-inbox.md` — referenzieren Template/Policy; keine Änderung erwartet, nur Konsistenz.

## Risk If Changed

- Minimal: Terminologie-Umbenennung kann bestehende Nachrichten in `archive/` referenzieren, die den alten Type-Namen tragen → historische Dateien bleiben unangetastet, Regel gilt nur für neue Nachrichten (Festhalten im GCR-Umsetzungstext).
- Bei Entscheidung `TaskRequest`→`TaskAssignment`: Verweise in OWS-Projektkopie veralten → Sync-back beachten (framework-sync.md).

## Risk If Not Changed

- Weiterhin Interpretationsvarianz bei Message-Types (Subagenten haben die Divergenz eigenständig als Finding gemeldet — reale Verwirrung empirisch gezeigt).
- Findings landen weiterhin in heterogenen Template-Feldern.

## Compatibility Impact

Reine Dokumentations-/Regeltext-Änderung im Quell-Framework. Bei Umsetzung: Sync-Kandidat für OWS-Projektkopie (`99_FrameworkVerbesserungen/` bzw. regulärer Sync).

## Recommendation

**Accept** — kleine, belegte Konsistenz-Fixes mit klarer Umsetzungsliste. Keine Verhaltenswechsel, keine neuen Pflichten außer eindeutiger Terminologie.

## Human Decision

**Accepted (adopt) — Mensch-Entscheid 2026-10-25.**

Die verbindlichen Bedingungen B-1 bis B-5 aus dem Governance Review gelten als Teil der Annahme. Umsetzung im selben Arbeitspaket.

## Follow-Up Actions

Nach menschlicher Freigabe:

1. Policy- und Skill-Datei-Edits nach Abschnitt „Proposed Change"
2. message-template.md ergänzen
3. Optional github/README.md
4. Sync-Kandidat für OWS registrieren (sync-log)
5. Erkenntnis „Subagenten als QS-Detektoren" → ggf. KnowledgeIngestRequest

## Governance Review (2026-10-25, KI-Governance Agent, Task T-GOV-002)

**Gesamturteil: ADOPT** — alle vier Findings mit Zeilen-Belegen selbst verifiziert; die vorgeschlagenen Fixes sind minimal, korrekt und verhaltensneutral.

### Klassifizierung

- Dokumentarisch (Policy-/Template-Konsistenz), framework-relevant, kein Verhaltenswechsel
- Betrifft alle Mailbox-Agenten; Root-AGENTS.md nicht betroffen; kein Workflow-Eingriff

### Findings-Verifikation

- **A (Terminologie) ✅** — Policy Z. 64–76 listet `TaskRequest`; `TaskAssignment` und `TaskResult` fehlen. `TaskAssignment` ist de-facto der dominierende Begriff (5 Stellen: delivery-model.md Z. 38, message-template.md Z. 21, kiaf-explore/AGENTS.md Z. 13, server-operations-policy-template.md Z. 89, poc-design Z. 78) vs. `TaskRequest` (1 Stelle: Policy Z. 64).
- **B (Verifikationspflicht) ✅** — Policy Z. 255 (Orchestrator verifiziert) vs. delivery-model.md Z. 37 (Source Agent verifiziert). Beide Pflichten sind fachlich vereinbar, aber je einseitig dokumentiert → Divergenz real.
- **C (Findings-Feld) ✅** — message-template.md hat keinen Ergebnis-/Findings-Abschnitt; Profile fordern ihn (kiaf-explore-Profil „Ergebnisformat"; Governance-TaskResults nutzen eigene Findings-Sektionen).
- **D (github/README) ✅** — verifiziert: 16 von 18 Agenten haben README.md; fehlen: github + kiaf-explore (PoC-Sonderstatus).

### Verbindliche Bedingungen bei Annahme

- **B-1 — Kanonisierung:** `TaskAssignment` (Auftrag) + `TaskResult` (Ergebnis) werden kanonische Types; `TaskRequest` wird in der Policy als deprecated Alias vermerkt. Historische Nachrichten/Archive bleiben unangetastet — die Regel gilt nur für neue Nachrichten.
- **B-2 — Verifikationspflicht deckungsgleich formulieren** (Policy + delivery-model): Source Agent verifiziert die eigene Zustellung (immer bei Handlungspflicht); der Orchestrator verifiziert zusätzlich alle Zustellkopien vor Aushändigung von Handoff-Prompts (bei Info-Notizen stichprobenartig).
- **B-3 — Template:** `## Ergebnis / Findings` als optionaler Abschnitt in message-template.md (Position nach „Expected Output").
- **B-4 — github/README.md:** optional, nach Muster bestehender Agenten-READMEs; kein Muss-Bestandteil.
- **B-5 — Sync:** OWS-Projektkopie als Sync-Kandidat im Umsetzungsschritt registrieren (Terminologie + Typenliste betreffen dort aktive Nachrichten).

### Empfehlung

**adopt** — Doku-Konsistenz ist Verhaltensgrundlage; die Fixes schließen empirisch belegte Verwirrungsstellen ohne neue Pflichten.
