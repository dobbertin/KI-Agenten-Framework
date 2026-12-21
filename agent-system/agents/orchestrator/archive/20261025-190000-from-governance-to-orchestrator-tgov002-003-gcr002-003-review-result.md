# Agent Message: TaskResult T-GOV-002/003 — Governance-Review GCR-002 + GCR-003

## Metadata

- Message ID: `20261025-190000-from-governance-to-orchestrator-tgov002-003-gcr002-003-review-result`
- Conversation ID: conv-poc-subagent-orchestrierung
- Task ID: T-GOV-002 / T-GOV-003
- Message Type: TaskResult (GovernanceReviewResponse)
- Source Agent: KI-Governance Agent
- Target Agent: Orchestrator
- Created: 2026-10-25 19:00
- Priority: high
- Status: new
- Human Approval Required: yes — beide GCR-Entscheide stehen beim Menschen (Vorab-Entscheid „adopt" liegt vor; formale Freigabe nach diesem Review)
- Source Outbox Path: `agent-system/agents/governance/outbox/20261025-190000-from-governance-to-orchestrator-tgov002-003-gcr002-003-review-result.md`
- Target Inbox Path: `agent-system/agents/orchestrator/inbox/20261025-190000-from-governance-to-orchestrator-tgov002-003-gcr002-003-review-result.md`
- Related Message ID: `20261025-185500-from-orchestrator-to-governance-tpoc001-gcr002-003-review` (Request, verarbeitet → governance/archive)

## Context

Read-only-Governance-Review beider GCRs. Beide Prüfobjekte annotiert (Abschnitt „Governance Review" je GCR), Status bleibt Proposed — Umsetzung erst nach Mensch-Entscheid. Gegenprobe gegen: `agent-communication-policy.md`, `delivery-model.md`, `message-template.md`, `agent-registry.md`, `orchestrator/AGENTS.md` (Zeilenstand 177/180), `instruction-budget-policy.md`, `model-whitelist.md`, `docs/platform-compatibility.md`, `docs/poc-subagent-orchestrierung-design.md`, `session-status.md` (Spawn-Log), archivierte TaskResults 001a–e2 (orchestrator/archive + kiaf-explore/outbox), beide Profil-Kopien.

## Ergebnis

### GCR-2026-10-25-002 (Policy-Konsistenz-Fixes): **ADOPT**

Alle vier Findings mit Zeilen-Belegen selbst verifiziert; Fixes minimal, korrekt, verhaltensneutral.

- Terminologie: `TaskAssignment` ist de-facto dominant (5 Stellen) vs. `TaskRequest` (1 Stelle, Policy Z. 64). `TaskResult` fehlt in der Typenliste obwohl es der häufigste produktive Type ist.
- Verifikationspflicht: beide Texte je einseitig, fachlich vereinbar — deckungsgleiche Doppelregel formulieren.
- Findings-Feld und github/README: belegt, Fix trivial.

Verbindliche Bedingungen (B-1 bis B-5, im GCR annotiert): Kanonisierung `TaskAssignment`+`TaskResult` mit `TaskRequest` als deprecated Alias; deckungsgleiche Verifikations-Doppelregel; optionales `## Ergebnis / Findings`-Template-Feld; README optional; OWS-Sync-Kandidat registrieren.

### GCR-2026-10-25-003 (Adoption Subagent-Orchestrierung): **ADAPT**

Die permanente Hybrid-Regel ist fachlich gerechtfertigt und empirisch belegt (K1–K8 + Parallel-Spawn + Modell-Pin verifiziert; Belege physisch vorhanden). 6 verbindliche Bedingungen sichern die Regelqualität:

- **A-1 Budget-Limit:** orchestrator/AGENTS.md = 177/180 Zeilen → Edit max. +3 netto, Verweis-Form; Details in die neue Policy.
- **A-2 PoC-Status bereinigen:** kiaf-explore/AGENTS.md + Registry-Eintrag auf regulären Subagent-Status umstellen.
- **A-3 Kanonik/Mirror:** `.agents/agents/` = kanonisch, `.devin/agents/` = gespiegelte Kopie; Identitäts-Pflicht + Drift-Check in die Policy.
- **A-4 Affected-Files ergänzen:** `handoff-prompt-template.md` + `session-continuity-policy.md` (Referenzen in neuer Policy).
- **A-5 Projekt-Modus:** bestehende Projekte = Opt-in (Sync + Freigabe), neue Onboardings = Opt-out dokumentierbar; Multi-Chat bleibt überall Fallback.
- **A-6 QS-Pflicht:** Orchestrator verifiziert Subagent-TaskResults auf Plausibilität vor Weiterverarbeitung (e2-Faktenfehler verifiziert → kein Papierrisiko).

Optionale Hinweise E-1 bis E-3 (Verifikations-Spawns ohne TaskResult kennzeichnen; Policy ≤ 200 Z.; Modell-Regel auf model-whitelist.md verweisen) im GCR dokumentiert.

## Beantwortung der offenen Fragen aus dem Request

- **TaskRequest vs. TaskAssignment:** Kanonisierung auf `TaskAssignment` + `TaskResult` empfohlen; `TaskRequest` als deprecated Alias führen (B-1). Begründung: 5:1-Nutzungsverteilung + semantisch präziser (Assignment ≠ optionale Request).
- **Parallel-Limit:** M-3-Zählregel genügt — kein eigenes Subagent-Deckel. Empirie (2 parallele bg-Spawns, hash-verifiziert) zeigt: generelles Limit deckt Fan-out; separates Deckel erzeugt doppelte Zählsemantik.

## Entscheidungs-Briefing (Pflichtformat)

### GCR-002

- **Frage:** GCR-002 (Policy-Konsistenz-Fixes) annehmen?
- **Kontext:** PoC-Subagenten fanden 4 belegte Doku-Inkonsistenzen im Messaging-Regelwerk (Typenliste unvollständig, Terminologie-Duplikat, Verifikationspflicht divergent, kein Findings-Feld).
- **Optionen:** (a) adopt — Fixes mit B-1–B-5 umsetzen (Empfehlung); (b) adapt — weitere Auflagen nötig? nicht erkennbar; (c) reject — Verwirrung bleibt, unverhältnismäßig.
- **Empfehlung:** adopt.
- **Detail-Verweis:** `agent-system/governance-change-requests/GCR-2026-10-25-002-...md` (Abschnitt Governance Review)

### GCR-003

- **Frage:** GCR-003 (Adoption Subagent-Orchestrierung als permanente Hybrid-Regel) annehmen — mit oder ohne Auflagen?
- **Kontext:** PoC T-POC-001 abgeschlossen, alle M-1–M-5-Auflagen empirisch verifiziert. Ohne Adoption verfällt die M-1-Ausnahme — Subagent-Betrieb wäre regelwidrig. Mensch-Vorab-Entscheid: adopt.
- **Optionen:** (a) adapt mit A-1–A-6 (Empfehlung); (b) adopt ohne Auflagen — Budget-Grenze (177/180), PoC-Status-Reste und Kanonik-Frage unkonditioniert; (c) reject — verifizierte Infrastruktur verfällt, unverhältnismäßig.
- **Empfehlung:** adapt — A-1–A-6 sind Präzisierungen, keine inhaltlichen Änderungen am Vorschlag.
- **Detail-Verweis:** `agent-system/governance-change-requests/GCR-2026-10-25-003-...md` (Abschnitt Governance Review)

## Related Files

- `agent-system/governance-change-requests/GCR-2026-10-25-002-policy-konsistenz-fixes-tpoc001-findings.md` (annotiert)
- `agent-system/governance-change-requests/GCR-2026-10-25-003-adoption-subagent-orchestrierung.md` (annotiert)
- `agent-system/agents/governance/archive/20261025-185500-from-orchestrator-to-governance-tpoc001-gcr002-003-review.md` (Request, done)
- `agent-system/agents/orchestrator/archive/` (TaskResults 001a–e2)
- `agent-system/model-whitelist.md`, `.agents/agents/kiaf-explore.md`, `.devin/agents/kiaf-explore.md`

## Affected Files

- Beide GCR-Dateien (Review-Annotation — erledigt)
- `agent-system/agents/governance/archive/` (Request archiviert — erledigt)
- `agent-system/agents/orchestrator/inbox/` (diese Zustellkopie)

## Knowledge Routing

- agent-system (GCR-Artefakte, Review).
- **KIR-Empfehlung (wiederverwendbare Learnings):** (1) „Subagenten als QS-Detektoren" — PoC-Subagenten fanden 4 reale Framework-Defekte als Nebenprodukt; (2) „Neue Tool-/Profil-Oberflächen mit Permission-Kodierung sind Governance-Artefakte"; (3) PoC-Methodik „befristete Ausnahme → empirische Verifikation → Adoption mit Bedingungen" als Muster. → `agent-knowledge-wiki` via KnowledgeIngestRequest (Empfehlung, Orchestrator routet).

## Assumptions

- Message-ID-Zeitstempel (190000) folgt Bestandskonvention (Sequenz nach Request 185500), nicht exakter Systemuhr (~18:48).
- Devin-Version 3000.11.216 + write-grant ab v3000.11.1: aus session-status/Changelog-Doku übernommen, nicht eigenständig re-verifiziert (CLI-Zugriff nicht Teil des Reviews).
- T-POC-001f ohne TaskResult als reiner Verifikations-Spawn interpretiert (Spawn-Log-Eintrag vorhanden).

## Open Questions

- Für den Mensch: beide GCR-Entscheide (siehe Briefings).
- Bei Annahme GCR-003: Reihenfolge der Umsetzung (Policy-Datei zuerst, dann AGENTS.md-Verweise).

## Risks

- Keine Umsetzungsrisiken — Review war read-only auf Regel-Seite; einzige Schreibaktionen: GCR-Annotationen, Mailbox-Lifecycle, diese Nachricht.
- Bei Mensch-Wahl „adopt ohne Auflagen" für GCR-003: A-1 (Budget-Grenze) würde bei Umsetzung zwangsläufig zum Konflikt mit instruction-budget-policy führen.

## Recommended Next Step

1. Orchestrator präsentiert beide Entscheidungs-Briefings dem Menschen.
2. GCR-Status nach Mensch-Entscheid eintragen (Accepted/Rejected); GCR-Dateien dann committen (Freigabe einholen).
3. Bei Annahme: Umsetzung als Task an Governance oder direkt im Orchestrator-Chat (kleine Edits); GCR-003-Umsetzung strikt in Reihenfolge: neue Policy → AGENTS.md-Verweise → Registry/Status-Bereinigung → platform-compatibility.
4. KIR-Empfehlungen an Knowledge Agent routen, falls Mensch zustimmt.
