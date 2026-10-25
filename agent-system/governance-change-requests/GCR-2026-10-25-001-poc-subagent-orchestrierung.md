# Governance Change Request: PoC Subagent-Orchestrierung (Devin `.devin/agents/`)

## Metadata

- Date: 2026-10-25
- Proposed By: Orchestrator Agent (auf explizite Mensch-Anweisung)
- Affected Area: Agenten-Aktivierungsmodell / Kollaborationsprozess / Multi-Chat-Workflow
- Affected Files:
  - `AGENTS.md` (Root, Abschnitt Multi-Chat-Workflow / Orchestrator-Rolle)
  - `agent-system/agents/orchestrator/AGENTS.md` (Multi-Chat-Workflow, Hauptaufgaben)
  - `agent-system/agent-communication-policy.md` (Delivery Model, Orchestrator-as-Hub)
  - `docs/platform-compatibility.md` (plattformspezifische Aktivierungswege)
  - neu: `.devin/agents/` Subagent-Definitionen (nur im PoC-Umfang)
- Status: Accepted (adapt)
- Governance Review: abgeschlossen 2026-10-25 (KI-Governance Agent, Task T-POC-001) — Empfehlung: **adapt**
- Human Approval Required: Yes

## Problem

Der Multi-Chat-Workflow ist Pflicht-Regel: Jeder Agent-Handoff erfordert, dass der Mensch manuell neue Chat-Fenster öffnet, Handoff-Prompts kopiert und Inbox-Nachrichten als Brücke transportiert. Das ist der größte Reibungspunkt des Frameworks:

- hoher manueller Aufwand pro Handoff (2 Chat-Fenster pro Agent-Handoff seit Orchestrator-Session-Handoff-Pflicht)
- Copy-Paste-Fehleranfälligkeit bei Prompts und Pfaden
- faktisches Skalierungslimit für parallele Agenten und Workflow-Chains
- Latenz: Agenten können erst arbeiten, wenn der Mensch das Fenster geöffnet hat

Gleichzeitig existiert auf der Devin-Plattform ein Mechanismus, der Orchestrator-direkte Agent-Aktivierung ohne manuelles Chat-Fenster ermöglicht: Custom Subagents via `.devin/agents/<name>.md` + `run_subagent`-Tool (Foreground/Background, max-nesting, allowed-tools, model-Pin). `devin.exe` liegt gebündelt vor (`D:\Programme\Windsurf\resources\app\extensions\windsurf\devin\bin\devin.exe`, v3000.10.67). Die Vorab-Evaluierung ist im `session-status.md` (Abschnitt „Kontext PoC") dokumentiert.

Das Potenzial wird derzeit nicht genutzt, weil die Pflicht-Regel „Multi-Chat-Workflow" jede andere Aktivierungsform ausschließt.

## Proposed Change

Begrenzter Proof of Concept, kein Regelwechsel im Voraus:

1. **PoC-Scope**: Eine Subagent-Definition unter `.devin/agents/` (z.B. ein read-only Explore-Profil analog `subagent_explore`), die vom Orchestrator via `run_subagent` auf eine reale, risikoarme Aufgabe angesetzt wird (z.B. Codebase-Recherche, Inbox-Auswertung).
2. **Hybrid-Modus als Prämisse**: Subagent-Aktivierung ist komplementärer Weg neben dem Multi-Chat-Workflow, kein Ersatz. Der Mensch bleibt Entscheidungsinstanz; Freigabe-Regeln (Commits, Pushs, Governance) bleiben unverändert beim Menschen.
3. **Testkriterien** (vom PoC zu beantworten):
   - Kann ein Subagent Inbox/Outbox-Kommunikation und session-status-Konventionen einhalten?
   - Funktioniert das `allowed-tools`-Mapping pro Rolle (read-only vs. write)?
   - Sind Ergebnisse qualitativ vergleichbar mit einem Agenten im Chat-Fenster?
   - Kosten-/Laufzeit-Verhalten akzeptabel?
4. **Nach PoC**: Ergebnisbericht an Orchestrator-Inbox → Mensch-Entscheid adopt / adapt / reject. Erst bei „adopt" folgen Regelanpassungen (Multi-Chat-Workflow → Hybrid-Regel) als separater GCR oder als Umsetzung dieses GCR.

## Reasoning

- Der manuelle Chat-Fenster-Schritt ist reiner Transportaufwand ohne Mehrwert für Entscheidungsqualität — die menschliche Hoheit liegt in Freigaben und Handoff-Freigaben, nicht im Fenster-Öffnen.
- Ein begrenzter PoC liefert belastbare Daten statt Spekulation, bevor eine Pflicht-Regel angefasst wird.
- Hybrid-Modus schützt die Plattformunabhängigkeit: Auf Windsurf/Cascade/Claude Code bleibt der Multi-Chat-Workflow der einzige Weg; `.devin/agents/` ist Devin-spezifisch und optional.
- Der GCR-Prozess selbst demonstriert das gewünschte Verhalten: Vorbereitung ja, Umsetzung erst nach Freigabe.

## Affected Agents

- Orchestrator (primär: neue Aktivierungsoption, Delivery-Check bleibt)
- KI-Governance Agent (Review dieses GCR)
- Alle Fachagenten (potenziell als Subagent-Profile abbildbar)
- Knowledge Agent (PoC-Erkenntnisse → KIR-Kandidat)

## Affected Workflows

- Multi-Chat-Workflow (Handoff-Prompt, Session-Handoff) — bleibt Default, PoC prüft Komplement
- Inbox/Outbox-Delivery-Modell — muss im Subagent-Betrieb verifiziert werden
- `/project-onboarding` (`.devin/agents/` würde optional mit-onboardet, falls adopt)

## Risk If Changed

- **Kontrollverlust**: Subagenten ohne menschliche Brücke könnten Freigabe-Gates unterlaufen → Mitigation: PoC startet read-only, write-Zugriff nur nach gesonderter Freigabe; Freigabe-Regeln bleiben unangetastet.
- **Dateikonflikte**: parallele Subagenten mit Schreibzugriff auf dieselben Dateien → Mitigation: PoC read-only; Dateikonflikt-Prüfung bleibt Orchestrator-Pflicht.
- **Kosten**: `run_subagent`-Aufrufe verbrauchen Kontext/Tokens → Mitigation: PoC misst und dokumentiert.
- **Plattform-Lock-in**: `.devin/agents/` ist Devin-spezifisch → Mitigation: Multi-Chat bleibt kanonischer Pfad; `docs/platform-compatibility.md` dokumentiert den optionalen Devin-Weg.
- **Session-Kontinuität**: Subagenten sind zustandslos → Inbox/Outbox muss als Kommunikationskanal verifiziert werden (Testkriterium).
- **Governance-Umgehung**: `.devin/agents/` müsste selbst dem GCR-Prozess unterliegen → im Follow-Up festzulegen.

## Risk If Not Changed

- Der Handoff-Overhead bleibt das strukturelle Bottleneck; reale Projektnutzung wird durch manuelle Fenster-Arbeit gebremst.
- Parallele Agentenarbeit bleibt praktisch auf wenige Tasks begrenzt.
- Das Framework nutzt eine verfügbare Plattformfähigkeit nicht und verliert an Attraktivität gegenüber einfacheren Setups.

## Compatibility Impact

Betrifft primär Devin (CLI/Desktop). Generic `AGENTS.md`-Kompatibilität bleibt gewahrt, solange der Multi-Chat-Workflow der dokumentierte Default bleibt und `.devin/agents/` als optionaler, plattformspezifischer Ergänzungsweg deklariert wird. Windsurf/Cascade: keine Änderung (kein Subagent-Mechanismus). `docs/platform-compatibility.md` muss im Erfolgsfall um einen Abschnitt „Devin Subagent-Aktivierung (optional)" ergänzt werden.

## Recommendation

**Accept** — als begrenzter PoC mit read-only-Start, dokumentierten Testkriterien und explizitem adopt/adapt/reject-Entscheid danach. Keine Regeländerung vor PoC-Abschluss.

## Human Decision

**Accepted (adapt) — 2026-10-25.** Mensch-Entscheid: GCR angenommen mit den verbindlichen Bedingungen M-1 bis M-5 aus dem Governance Review. Optionale Hinweise E-1 bis E-3 werden im PoC-Design geprüft. Kein Regelwechsel vor PoC-Abschluss + separatem adopt/adapt/reject-Entscheid (M-1).

## Follow-Up Actions

Nach menschlicher Freigabe (Status → Accepted):

1. PoC-Design: `.devin/agents/` Definition + `allowed-tools`-Mapping + Testaufgabe festlegen
2. PoC-Durchführung + Ergebnisbericht (Message an Orchestrator-Inbox)
3. Mensch-Entscheid adopt / adapt / reject
4. Bei adopt: Regelanpassungen (Root AGENTS.md, orchestrator/AGENTS.md, agent-communication-policy.md, platform-compatibility.md) als Umsetzung
5. Bei adopt: Überlegung `.devin/agents/` in Onboarding-Dokumentation aufnehmen
6. Erkenntnisse: KnowledgeIngestRequest-Kandidat (Subagent-Orchestrierung-Erfahrungen)

## Governance Review (2026-10-25, KI-Governance Agent, Task T-POC-001)

**Gesamturteil: ADAPT** — GCR annehmen mit den verbindlichen Bedingungen M-1 bis M-5. Problem ist real und belegt, die Sequenzierung (PoC → Bericht → Mensch-Entscheid → Regeländerung) ist regelkonform vorbildlich. Die Bedingungen schließen dokumentierte Lücken im Scope, ohne den PoC-Charakter zu verändern.

### Klassifizierung

- Governance-relevant: ja (betrifft Aktivierungsmodell/Kollaborationsprozess)
- Root-AGENTS.md-relevant: ja, aber erst bei adopt (Abschnitt „Arbeitsmodus" / Multi-Chat-Workflow-Pflicht für Projekt-Einsatz)
- Plattformspezifisch: ja (Devin-only; `.devin/` wird von Windsurf/Cascade ignoriert)
- Framework-GCR im Quell-Framework (kein Projekt-GCR, kein Beobachtungs-Artefakt)

### Findings

**F-1 — Problem belegt.** Der Handoff-Overhead ist regelseitig verifiziert (`orchestrator/AGENTS.md`: Prompt-Zustellungs-Pflicht + Orchestrator-Session-Handoff = 2 Chat-Fenster pro Agent-Aktivierung) und durch die OWS-Projektpraxis dokumentiert. Technische Annahmen verifiziert: `devin.exe` v3000.10.67 liegt am angegebenen Pfad vor (`--version` bestätigt); Devin-Doku bestätigt `.devin/agents/`, `run_subagent`, `allowed-tools`, `model`, `max-nesting`, Foreground/Background.

**F-2 — PoC-Lokus unterbestimmt.** Root-AGENTS.md: Multi-Chat-Workflow ist im Quell-Framework *optional*, erst im Projekt-Einsatz *verpflichtend*. Zusätzlich normiert `orchestrator/AGENTS.md` „Du steuerst keine Agenten direkt — der User aktiviert sie." → Ein `run_subagent`-Aufruf ist selbst im Quell-Framework eine Abweichung vom Orchestrator-Regeltext. Die Freigabe dieses GCR ist daher als **befristete, dokumentierte Ausnahme vom Aktivierungsmodell für genau diesen PoC-Scope** zu verstehen — nicht als stiller Regelwechsel (→ M-1).

**F-3 — Orchestrator-as-Hub ist kohärent abbildbar.** Der Hub-Konflikt betrifft nur den Aktivierungsmechanismus, nicht die Topologie: Subagenten als orchestrator-delegierte Worker (nur vom Orchestrator spawnbar, berichten an Orchestrator-Inbox, keine eigene Mailbox/Registry-Eintragung) erhalten das Hub-Modell vollständig. Bei adopt ist diese Einordnung in der Policy festzuschreiben.

**F-4 — Menschliche Entscheidungshoheit: Mechanismus verschiebt sich, bleibt gewahrt.** Devin-Fakten: Foreground-Subagenten zeigen dem Menschen weiterhin Tool-Approval-Prompts; Background-Subagenten bekommen nicht-vorab-freigegebene Tools automatisch verweigert (deny-by-default); `ask_user_question` ist Subagenten grundsätzlich entzogen (Eskalation nur über Rückmeldung an den Parent); der Mensch sieht Subagent-Rohoutput nicht direkt — die Parent-Zusammenfassung + file-basiertes Inbox/Outbox-Reporting des Frameworks kompensieren das. Residuum: der Spawn-Moment selbst ist kein Mensch-Gate (anders als das Fenster-Öffnen) → Transparenz-Protokoll-Pflicht (→ M-4).

**F-5 — `.devin/agents/` ist eine neue Governance-Oberfläche.** Subagent-Definitionen kodieren Tool-Permissions (`allowed-tools` ist Durchsetzung, nicht nur Regeltext), Model-Pins und System-Prompts = Verhaltensregeln für Akteure. Änderungen daran müssen dem GCR-Prozess unterliegen — Antwort auf Open Question 1: **ja** (→ M-2). Zusatzbefund: `.devin/` existiert im Quell-Framework bisher nicht; die PoC-Datei ist das erste `.devin/`-Artefakt und muss in `docs/platform-compatibility.md` als optionaler Devin-Pfad dokumentiert werden.

**F-6 — Parallel-Limit-Kohärenz.** „Default: 3 parallele Agenten (projekt-anpassbar)" muss Subagent-Spawns mitzählen — sonst entsteht eine Parallelitäts-Nebenpfad-Lücke (vgl. OWS GCR-015: Deckel-Semantik braucht eindeutige Zählregel). PoC mit 1 Subagent ist trivial konform; `max-nesting` darf im PoC nicht gesetzt werden (Default: Subagenten können nicht nesten) (→ M-3).

**F-7 — Spannung im Scope: read-only vs. Mailbox-Test.** Testkriterium „Inbox/Outbox-Kommunikation einhalten" erfordert Schreibzugriff auf Mailbox-Pfade — ein rein read-only Profil kann das nicht leisten, und `allowed-tools` ist tool-granular, nicht pfad-granular (ein `write`-fähiges Profil kann überall schreiben). Optionen: (a) orchestrierte Ablage — Subagent liefert Nachrichten-Entwurf zurück, Orchestrator legt ihn ab (Delivery-Check bleibt ohnehin Orchestrator-Pflicht); (b) separates, explizit freizugebendes write-Profil. Empfehlung: (a) für PoC-Phase 1 (→ M-5).

**F-8 — Testkriterien größtenteils ausreichend, drei Lücken.** Vorhandene Kriterien (Inbox/Outbox, allowed-tools, Qualität, Kosten) sind valide. Fehlend: Transparenz-Protokoll-Test, Denial-/Failure-Reporting, Model-Determinismus (CLI zeigt das laufende Subagent-Modell nicht an — ohne `model:`-Pin ist Kostenmessung nicht belastbar) (→ M-4).

**F-9 — Weitere Risiken (Ergänzung zu „Risk If Changed").** (a) Custom Subagents sind laut Devin-Doku *experimental* — Format kann sich ändern (gebundener Scope ist die richtige Mitigation). (b) `subagent_general` erbt das Parent-Modell — Kostenmultiplikator bei Premium-Modellen; Custom-Profil mit `model:`-Pin vermeidet das. (c) Framework-Konventionen ([Agent-Name]-Identifikation, Deutsch, message-template) müssen in den Subagent-System-Prompt eingebettet werden — selbst ein impliziter Test der Framework-Tragfähigkeit.

**F-10 — Affected-Files bei adopt unvollständig.** Ergänzen: `agent-registry.md` (Einordnung Subagent-Profile), `agent-system/handoff-prompt-template.md` (Ableitung des Subagent-Task-Prompts), `session-continuity-policy.md`, und voraussichtlich eine neue Policy-Datei (`agent-system/subagent-orchestration-policy.md`) statt AGENTS.md-Wachstum — OWS-Kopie der orchestrator/AGENTS.md liegt bereits bei 177/180 Zeilen (E-Finding).

### Verbindliche Bedingungen (M) bei Annahme

- **M-1 — Ausnahme-Charakter:** GCR-Annahme = befristete, dokumentierte Ausnahme vom Aktivierungsmodell für exakt diesen PoC-Scope. Keine Regeländerung vor PoC-Abschluss + separater Folge-Entscheid.
- **M-2 — `.devin/agents/` GCR-pflichtig:** Dieser GCR deckt genau ein read-only-startendes Profil. Jedes weitere Profil / jede Änderung an `allowed-tools`, `model`, `max-nesting` oder System-Prompt erfordert eigenen GCR.
- **M-3 — Parallel-Limit:** Subagent-Spawns zählen zum Parallel-Agenten-Limit; `max-nesting` bleibt im PoC ungesetzt.
- **M-4 — Erweiterte Testkriterien + Transparenz-Protokoll:** (a) Jeder Spawn wird im Chat angekündigt und als Nachricht im Orchestrator-Outbox/`session-status.md` protokolliert (Profil, Task, Modus, allowed-tools). (b) Denial-/Failure-Verhalten testen und dokumentieren (Background: auto-deny → sauberes Reporting?). (c) `model:` im Profil pinnen für belastbare Kostenmessung. (d) Subagent-Task-Prompt aus `handoff-prompt-template.md` ableiten. (e) Framework-Konventionen im System-Prompt (Identifikation, Sprache, message-template).
- **M-5 — Mailbox-Schreibtest:** Phase 1 orchestriert (Subagent entwirft, Orchestrator legt ab). Direkter Mailbox-Schreibtest nur mit gesondert freigegebenem Profil — Entscheid im PoC-Design-Schritt.

### Optionale Hinweise (E)

- **E-1:** Profil-Namenskonvention (z.B. `kiaf-`-Präfix) erwägen, damit Framework-Subagenten von Built-ins/Projekt-Profilen unterscheidbar bleiben; keine Namenskonflikte mit `subagent_explore`/`subagent_general`.
- **E-2:** Bei adopt Affected-Files um F-10-Liste ergänzen; Budget-präferiert: neue Policy-Datei statt AGENTS.md-Wachstum.
- **E-3:** Auch Prüfung auf `.agents/agents/` (alternativer, plattformneutralerer Pfad laut Devin-Doku) im PoC-Design erwägen — reduziert `.devin/`-Bindung.

### Empfehlung an den Menschen

**adapt** — den PoC freigeben mit M-1 bis M-5 als bindende Auflagen im PoC-Design-Schritt (Follow-Up 1). Reject wäre unverhältnismäßig (Problem real, Risiko bounded); blanker accept ohne Auflagen ließe die dokumentierten Lücken (Governance-Oberfläche, Transparenz-Ersatz, read-only/Widerspruch) unkonditioniert.
