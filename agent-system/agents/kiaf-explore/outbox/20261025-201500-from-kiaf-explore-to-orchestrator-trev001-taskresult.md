# Agent Message: T-REV-001 Lücken-Review Subagent-Orchestrierungs-Modus

## Metadata

- Message ID: 20261025-201500-from-kiaf-explore-to-orchestrator-trev001-taskresult
- Conversation ID: T-REV-001
- Task ID: T-REV-001
- Message Type: TaskResult
- Source Agent: kiaf-explore
- Target Agent: Orchestrator
- Created: 2026-10-25 20:15
- Priority: high
- Status: new
- Human Approval Required: yes (Findings betreffen Regel-/Policy-Dateien — Fixes sind GCR-/Freigabe-pflichtig)
- Source Outbox Path: agent-system/agents/kiaf-explore/outbox/20261025-201500-from-kiaf-explore-to-orchestrator-trev001-taskresult.md
- Target Inbox Path: agent-system/agents/orchestrator/inbox/20261025-201500-from-kiaf-explore-to-orchestrator-trev001-taskresult.md

## Context

Lücken-Review der GCR-2026-10-25-003-Umsetzung (Adoption Subagent-Orchestrierung, Bedingungen A-1..A-6, Hinweise E-1..E-3) plus GCR-002-Nebenbedingungen. Alle im Task genannten Dateien wurden vollständig gelesen; zusätzlich Querschnitt-Grep über das Repo (`subagent|run_subagent`, `Chat-Fenster`, `PoC`) sowie nicht gelistete Interaktions-Dateien geprüft (Workflows, Checklisten, architecture.md, current-framework-status.md, .gitignore, model-whitelist).

## Requested Action

Prüfen, ob bei der Adoption des Hybrid-Modus etwas vergessen oder inkonsistent umgesetzt wurde (Bedingungen A-1..A-6, Widersprüche, Drift-Check `.agents/`↔`.devin/`, Lücken, Onboarding-Konsistenz).

## Expected Output

TaskResult mit Findings F-n, Schweregrad, Datei-/Zeilen-Beleg, Fix-Vorschlag.

## Ergebnis / Findings

### Bedingungs-Check A-1 bis A-6

- **A-1 ✅** — `agent-system/agents/orchestrator/AGENTS.md` = 177 Zeilen (≤180). Edits in Verweis-Form (Z. 7, Z. 99).
- **A-2 ✅** — `agent-system/agents/kiaf-explore/AGENTS.md` Z. 5 „regulärer Subagent ... ursprünglich als PoC-Agent eingeführt (T-POC-001, GCR-2026-10-25-001)"; `agent-system/agent-registry.md` Z. 319-339 „regulärer Subagent ... historisch PoC". Herkunft erhalten. Rest: siehe F-11.
- **A-3 ✅** — Policy Z. 18-23 (Kanonik `.agents/`, Mirror `.devin/`, Identitäts-Pflicht, Drift-Check). **Drift-Check durchgeführt: `.agents/agents/kiaf-explore.md` und `.devin/agents/kiaf-explore.md` sind inhaltsidentisch** (beide 41 Zeilen, gleicher Frontmatter `model: swe-2`, allowed-tools read/grep/glob/write, gleicher Body).
- **A-4 ✅ (minimal)** — Policy Z. 38 referenziert `handoff-prompt-template.md`; Z. 55 referenziert `session-continuity-policy.md`; session-continuity-policy Z. 117 enthält die Spawn-Log-Zeile. Template selbst unverändert (erlaubt: „mindestens als Referenzen") — Praxis-Lücke siehe F-9.
- **A-5 ⚠️ teilweise** — Policy Z. 77-81 + `docs/onboarding-greenfield.md` Z. 32/56 korrekt (neu = Opt-out dokumentierbar). **Aber `docs/onboarding-brownfield.md` wendet fälschlich Opt-in an** → F-1. Zusätzlich Workflow `/project-onboarding` nicht angepasst → F-2.
- **A-6 ✅** — Policy Z. 61-63 (QS-Pflicht, Stichproben-Verifikation, e2-Beleg).
- **E-1 ✅** — Policy Z. 39 (Verifikations-Spawns ohne TaskResult) — aber Konflikt mit Profil-Regel → F-7.
- **E-2 ✅** — Policy = 89 Zeilen (≤200).
- **E-3 ✅** — Policy Z. 28 + Z. 75 verweisen auf `model-whitelist.md` statt zu paraphrasieren; Whitelist-Eintrag `swe-2` konsistent zum Profil-Pin.

### Findings

**F-1 (mittel) — Brownfield-Onboarding wendet Opt-in statt Opt-out an.**
`docs/onboarding-brownfield.md` Z. 32: „bestehende Projekte: Opt-in" und Z. 68: „nur bei Opt-in des Projekts zum Subagent-Modus". Laut Policy Z. 79-80 gilt Opt-in nur für Projekte mit **laufender Onboarding-Kopie**; ein Brownfield-Onboarding ist ein **neues Onboarding** → Opt-out dokumentierbar, Profile sind Teil der Kopie. Zudem fehlt die Greenfield-Anweisung „Opt-out in der Root-AGENTS.md dokumentieren" (vgl. greenfield Z. 56).
*Fix:* Z. 32 wie Greenfield formulieren (Opt-out dokumentierbar); Z. 68 analog zu greenfield Z. 56 (nur weglassen bei Opt-out + Opt-out in Root-AGENTS.md dokumentieren).

**F-2 (mittel) — Workflow `/project-onboarding` nicht nachgezogen.**
`.windsurf/workflows/project-onboarding.md`: Abfrage-Liste Z. 37-52 hat nur 15 Punkte — die Subagent-Frage (Punkt 16 der Docs) fehlt; Kopie-Liste Z. 66-72 ohne `.agents/agents/` + `.devin/agents/`. GCR-003 listete `/project-onboarding` explizit unter Affected Workflows (GCR-003 Z. 78).
*Fix:* Punkt 16 in Schritt 3 + bedingten Kopie-Eintrag in Schritt 5 ergänzen.

**F-3 (mittel) — Root-AGENTS.md Z. 66 widerspricht Hybrid-Modus.**
`AGENTS.md` Z. 66: „Der Mensch ... aktiviert jeden Agenten manuell." Z. 40 wurde korrekt auf Hybrid aktualisiert, Z. 66 nicht — dort steht die pauschale Alt-Regel. Bei `run_subagent` aktiviert der Orchestrator den Subagent direkt.
*Fix:* Satz relativieren, z.B. „... aktiviert Agenten im Multi-Chat-Modus manuell; Subagent-Spawns folgen `agent-system/subagent-orchestration-policy.md`."

**F-4 (mittel) — `docs/architecture.md` komplett auf Alt-Stand.**
Z. 96: „Multi-Chat-Workflow ist verpflichtend" (Projekt-Einsatz); Z. 140: „Der Orchestrator steuert keine Agenten direkt"; Z. 144: „Der Orchestrator startet keine Agenten und öffnet keine Chats selbst"; Z. 146-159 verbindlicher Ablauf ohne Subagent-Pfad. Die Datei war nicht in GCR-003 Affected Files → bei der Umsetzung übersehen. Direkter Widerspruch zu Policy Z. 14 (`run_subagent`).
*Fix:* Hybrid-Satz + Policy-Verweis in den Abschnitten „Orchestrator als Directory-Router" und „Mensch als zentrale Steuerungsinstanz" einbauen; Projekt-Einsatz-Bullet um Opt-in/Opt-out ergänzen.

**F-5 (mittel) — `docs/platform-compatibility.md` Z. 169 überholt.**
„Der Mensch bleibt auch bei Devin für Agentenaktivierung und Workflow-Start verantwortlich." — seit Subagent-Aktivierung nicht mehr pauschal richtig (Orchestrator spawnt selbst). Z. 170 („kein Suggerieren, dass Devin den gesamten Multi-Chat-Prozess orchestriert") bleibt für Multi-Chat korrekt.
*Fix:* Z. 169 präzisieren: Mensch verantwortlich für Workflow-Start und Multi-Chat-Aktivierung; Subagent-Spawns via `run_subagent` sind Orchestrator-Aufgabe (Verweis auf Abschnitt Z. 96-105 / Policy).

**F-6 (mittel) — `agent-communication-policy.md` ohne jede Subagent-Einordnung.**
GCR-003 Z. 11 nannte die Datei explizit als Affected File („Subagent-Einordnung, Delivery"). Ist-Zustand: kein einziges Vorkommen von „Subagent"/`run_subagent` (Grep-verifiziert). Task-Lifecycle Z. 219 („assigned: Orchestrator generiert Handoff-Prompt") und Delivery-Model Z. 243-263 beschreiben nur den Chat-Agenten-Flow. Retry-Regel wird zwar von der Policy referenziert (Z. 85), aber umgekehrt fehlt jeder Zeiger auf `subagent-orchestration-policy.md`.
*Fix:* Kurzer Absatz (z.B. im Delivery-Model): „Subagent-TaskResults folgen demselben Zwei-Kopien-Modell; Aktivierung per Spawn statt Handoff-Prompt; Sonderregeln (Verifikations-Spawns, M-5a-Fallback, QS-Pflicht) in `agent-system/subagent-orchestration-policy.md`."

**F-7 (mittel) — Verifikations-Spawn vs. Profil-Pflicht „jeder Task endet mit TaskResult".**
Policy Z. 39 erlaubt Verifikations-Spawns ohne Mailbox-TaskResult (E-1). `.agents/agents/kiaf-explore.md` Z. 23 + `agent-system/agents/kiaf-explore/AGENTS.md` Z. 21 fordern ausnahmslos ein TaskResult pro Task. Wenn der Orchestrator einen Verifikations-Spawn deklariert, bekommt der Subagent widersprüchliche Pflichten.
*Fix:* Ausnahme-Klausel in Profil + AGENTS.md: „außer der Spawn-Prompt kennzeichnet den Task ausdrücklich als Verifikations-Spawn". Achtung: Profil-/System-Prompt-Änderung ist per Policy Z. 27 GCR-pflichtig — Fix nur via GCR oder mit dem nächsten Profil-GCR bündeln.

**F-8 (mittel) — Orchestrator-Session-Handoff-Pflicht unklar bei Spawns.**
`agent-system/agents/orchestrator/AGENTS.md` Z. 95 + `orchestrator-session-handoff-template.md` Z. 5/70: „Bei jedem Agent-Handoff" ein Session-Handoff + neues Chat-Fenster. Ob ein Subagent-Spawn ein „Agent-Handoff" in diesem Sinn ist, ist nirgends definiert — strikte Lesart erzwänge pro Spawn ein neues Orchestrator-Fenster (widerspricht dem Zweck: Parent-Session läuft weiter). Policy schweigt dazu.
*Fix:* Klarstellen (orchestrator/AGENTS.md Z. 95 oder Policy): Session-Handoff gilt nur für Multi-Chat-Handoffs; bei Spawn genügt der Spawn-Log-Eintrag.

**F-9 (kosmetisch) — `handoff-prompt-template.md` ohne Spawn-Ableitungshinweis.**
Policy Z. 38: Spawn-Prompt „aus dem Handoff-Prompt abgeleitet ... ohne Chat-Fenster-Anweisungen". Welche Sektionen konkret entfallen (Start-Bestätigung, Workflows-Sektion, Branch, Session-Handoff) bleibt Interpretation → Varianz-Risiko bei Spawn-Prompts.
*Fix:* Kurzer Absatz „Ableitung für Subagent-Spawn-Prompts" im Template (Pflicht-Felder: Task ID, Aufgabe, Kontext, Affected Files, Akzeptanzkriterien; entfällt: Chat-Fenster-/User-Anweisungen, Start-Bestätigung, Session-Handoff; Workflows nur wenn Subagent-relevant).

**F-10 (kosmetisch) — `docs/current-framework-status.md` veraltet.**
Z. 159/180-184: Projekt-Einsatz = Multi-Chat verpflichtend, kein Wort zu Subagent-Modus/Policy/kiaf-explore-Agent. (Assumption: „Policies (12 Dateien)" Z. 40 zählt `*-policy.md`-Dateien — aktuell 12, zufällig noch stimmig; `model-whitelist.md` nicht mitgezählt.)
*Fix:* Beim nächsten Status-Doc-Update Subagent-Absatz + Verweis auf `subagent-orchestration-policy.md` ergänzen.

**F-11 (kosmetisch) — kiaf-explore ist jetzt der einzige Agent ohne README.md.**
`agent-system/agents/` — 17 Agenten mit README.md, nur `kiaf-explore/` ohne (Verifikation per Datei-Listing). GCR-002 Finding D hatte kiaf-explore unter PoC-Sonderstatus ausgenommen; github/README wurde inzwischen angelegt.
*Fix:* README.md nach Muster anderer Agenten anlegen.

**F-12 (kosmetisch) — Preflight-/Completion-Checklisten ohne Subagent-Bezug.**
`agent-system/preflight-checklist.md` (kein Operationstyp „Subagent-Spawn", kein Drift-Check-Reminder bei Profil-Änderungen — Policy Z. 23 legt den Drift-Check dem „bearbeitenden Agent" auf, ohne Checklisten-Anker) und `completion-checklist.md` (Punkt 13 Delivery-Check generisch OK, aber kein Spawn-Log-/Drift-Item).
*Fix:* Optional 1-2 Checklist-Items: „Bei Änderung an `.agents/agents/` oder `.devin/agents/`: Identität beider Kopien per diff verifizieren" + „Orchestrator: Spawn-Log-Eintrag vor/nach Spawn".

### Positiv-Befunde (keine Findings)

- Drift-Check `.agents/` ↔ `.devin/` kiaf-explore.md: **inhaltsidentisch**.
- GCR-002-Fixes verifiziert umgesetzt: Typenliste kanonisiert (comm-policy Z. 64-65), Verifikations-Doppelregel deckungsgleich (comm-policy Z. 256-261 ↔ delivery-model.md Z. 33-38), Findings-Feld im Template (Z. 38-40), github/README.md existiert.
- `model-whitelist.md` konsistent: `swe-2` whitelisted + gepinnt; Router-Hinweis Z. 22.
- `session-continuity-policy.md` Z. 117 Spawn-Log-Referenz vorhanden; `session-status.md` enthält Spawn-Log-Eintrag für T-REV-001.
- `.gitignore` deckt Mailbox-Runtime ab; Profile sind (korrekt) versionierbar.
- `99_FrameworkVerbesserungen/sync-log.md` Z. 7-9 dokumentiert OWS-Opt-in korrekt (A-5).
- `skill-policy.md`, `knowledge-preservation-policy.md`, `preflight-checklist.md`, `runtime-context.md`: keine Widersprüche zum Subagent-Modus gefunden.
- Budget: orchestrator/AGENTS.md 177/180 (A-1); Policy 89/200 (E-2).

## Related Files

- `agent-system/subagent-orchestration-policy.md`
- `agent-system/governance-change-requests/GCR-2026-10-25-003-adoption-subagent-orchestrierung.md`
- `docs/onboarding-brownfield.md`, `.windsurf/workflows/project-onboarding.md`
- `AGENTS.md`, `agent-system/agents/orchestrator/AGENTS.md`
- `docs/architecture.md`, `docs/platform-compatibility.md`, `docs/current-framework-status.md`
- `agent-system/agent-communication-policy.md`, `agent-system/handoff-prompt-template.md`, `agent-system/orchestrator-session-handoff-template.md`
- `.agents/agents/kiaf-explore.md`, `.devin/agents/kiaf-explore.md`, `agent-system/agents/kiaf-explore/AGENTS.md`
- `agent-system/preflight-checklist.md`, `agent-system/completion-checklist.md`

## Affected Files

(none — reine Recherche; Fixes wären GCR-/Freigabe-pflichtig)

## Knowledge Routing

- agent-knowledge-wiki (Review-Muster „Adoption-Lücken-Check" wäre als Wiki-Learning geeignet — Empfehlung an Orchestrator, nicht direkt)

## Source / Evidence

- Volltext-Lesen aller im Task gelisteten Dateien + `agent-system/instruction-budget-policy.md`, `skill-policy.md`, `runtime-context.md`, `orchestrator-session-handoff-template.md`, `.gitignore`, `.windsurf/workflows/project-onboarding.md`, `agent-select-target.md`, `agent-send-message.md`, `.windsurf/skills/agent-message-routing/SKILL.md`, `docs/architecture.md`, `docs/current-framework-status.md`, `agent-system/agents/orchestrator/session-status.md` (Spawn-Log-Ausschnitt).
- Grep-Scans: `subagent|run_subagent|Subagent`, `PoC|T-POC`, `Chat-Fenster|manuell aktiviert|Mensch.*Brücke` über gesamtes Repo.
- Datei-Listings: `.agents/**`, `.devin/**`, `agent-system/agents/*/README.md`, `agent-system/*-policy.md`.

## Assumptions

- Zeilenzahl orchestrator/AGENTS.md = 177 aus Tool-Anzeige (deckt sich mit session-status-Angabe 177/180).
- „Policies (12 Dateien)" in current-framework-status.md Z. 40 bezieht sich mutmaßlich auf `*-policy.md`-Dateien (aktuell 12) — nicht sicher interpretierbar, als kosmetisch eingestuft.
- F-1: Annahme, dass „bestehende Projekte" in Policy Z. 79 nur Projekte mit laufender Framework-Kopie meint — Brownfield-Onboarding ist ein neues Onboarding. Wortlaut der Policy stützt das („Neue Onboardings" ohne Greenfield-Einschränkung), aber die Feinheit „Brownfield-Neuonboarding = neu" ist interpretierbar → siehe Open Questions.

## Open Questions

- GCR-003 Follow-Up #6 (KnowledgeIngestRequest: PoC-Erkenntnisse ins Wiki) — Wiki liegt außerhalb des Repos, Umsetzung hier nicht verifizierbar. session-status Z. 47 vermerkt KIR-Empfehlungen als „registriert, Routing an Knowledge Agent nach Mensch-Zustimmung" → Status offen?
- F-1: War die Brownfield-Opt-in-Formulierung bewusst anders gemeint (z.B. „Brownfield-Projekt ist per Definition ein bestehendes Projekt")? Falls ja, sollte die Policy den Begriff „Bestehende Projekte" präzisieren (Kopie vorhanden vs. Projekt existiert).
- F-8: Ist der Orchestrator-Session-Handoff bei Spawns bewusst ungeregelt gelassen worden, oder übersehen?

## Risks

- F-3/F-4/F-5 erzeugen in Summe ein veraltetes Aktivierungs-Narrativ in drei verbindlichen/referenzierten Dokumenten — ein streng-regelbefolgender Agent könnte `run_subagent` als regelwidrig einstufen oder der Mensch erwartet weiter Fenster-Pflicht.
- F-7 ist latent (wird erst beim ersten Verifikations-Spawn aktiv), aber dann ein direkter Regelkonflikt für den Subagenten.

## Recommended Next Step

Fix-Paket vorschlagen und menschliche Freigabe einholen:

1. **Sofort-Fixes ohne Profil-Eingriff** (Doc-Edits): F-1 (brownfield), F-2 (workflow), F-3 (root Z. 66), F-4 (architecture.md), F-5 (platform-compatibility Z. 169), F-6 (comm-policy Absatz), F-9, F-10, F-11.
2. **Profil-GCR** (GCR-pflichtig wegen System-Prompt-Änderung): F-7 — Ausnahme-Klausel Verifikations-Spawn in `.agents/agents/kiaf-explore.md` + Mirror + `kiaf-explore/AGENTS.md`; ggf. F-8-Klarstellung mit in denselben GCR (betrifft orchestrator/AGENTS.md — AGENTS.md-Änderung sowieso freigabepflichtig).
3. **Optional:** F-12 Checklisten-Items.
4. **Open Question klären:** Wiki-Ingest-Status (Follow-Up #6) dem Menschen bestätigen lassen.
