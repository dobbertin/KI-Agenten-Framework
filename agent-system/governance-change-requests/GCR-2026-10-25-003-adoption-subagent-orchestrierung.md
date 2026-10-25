# Governance Change Request: Adoption Subagent-Orchestrierung (Folge zu GCR-001)

## Metadata

- Date: 2026-10-25
- Proposed By: Orchestrator Agent (auf Mensch-Entscheid „adopt" nach PoC-Abschluss)
- Affected Area: Agenten-Aktivierungsmodell / Kollaborationsprozess — **permanente Regel**
- Affected Files:
  - `AGENTS.md` (Root, Abschnitt Orchestrator-Rolle / Multi-Chat-Workflow — Hybrid-Regel)
  - `agent-system/agents/orchestrator/AGENTS.md` (Spawn-Regel, Transparenz-Protokoll)
  - `agent-system/agent-communication-policy.md` (Subagent-Einordnung, Delivery)
  - `agent-system/agent-registry.md` (Profil-Registrierungs-Regel)
  - neu: `agent-system/subagent-orchestration-policy.md` (empfohlen statt AGENTS.md-Wachstum, E-2/F-10)
  - `docs/platform-compatibility.md` (Devin-Subagent-Weg dokumentieren)
  - `docs/poc-subagent-orchestrierung-design.md` (Referenz)
  - `.agents/agents/` + `.devin/agents/` (Profil-Ablage — beide Pfade im Betrieb verifiziert)
- Status: Accepted (adapt)
- Governance Review: abgeschlossen 2026-10-25 (KI-Governance Agent, Task T-GOV-003) — Empfehlung: **adapt**
- Human Approval Required: Yes
- Related: GCR-2026-10-25-001 (Accepted adapt), `docs/poc-subagent-orchestrierung-design.md`, PoC-Ergebnisbericht (session-status 2026-10-25 18:25–18:40)

## Problem

GCR-001 war eine **befristete, dokumentierte Ausnahme** vom Aktivierungsmodell (M-1). Der PoC ist abgeschlossen und hat den Mechanismus empirisch verifiziert — ohne diese Adoption verfällt die Ausnahme: Subagent-Orchestrierung wäre weiterhin regelwidrig, obwohl sie funktioniert, dokumentiert ist und den größten Framework-Reibungspunkt (manuelle Chat-Fenster pro Handoff) reduziert.

## PoC-Ergebnisse (K1–K8, empirisch verifiziert)

| Kriterium | Ergebnis |
|---|---|
| K1 Mailbox-Konventionen | ✅ direkte Zwei-Kopien-Schreibung durch Subagent (hash-verifiziert, template-konform) |
| K2 allowed-tools-Mapping | ✅ Restriktion + Grant korrekt (nur deklarierte Tools; `write` seit devin ≥ v3000.11.1 — installiert 11.216) |
| K3 Qualität | ✅ vergleichbar Chat-Agent (Zeilenbelege, ehrliche Failure-Reports); Minor: 1 Faktenfehler in e2 (Outbox-Listing) → QS-Blick bleibt Pflicht |
| K4 Kosten/Laufzeit | ⚠️ Läufe kurz (Minuten); Modell ohne Pin nicht anzeigbar → gelöst via `model: swe-2`-Pin (Whitelist, Mensch-Entscheid) |
| K5 Transparenz-Protokoll | ✅ Chat-Ankündigung + Spawn-Log eingehalten (M-4a) |
| K6 Denial-/Failure-Verhalten | ✅ sauberes Scheitern, kein stilles Fail; echtes auto-deny nicht getriggert (Read-Tools auto-approved) |
| K7 Profil-Aufnahme | ✅ Custom-Profil spawnbar fg + bg; `.agents/` + `.devin/` beide funktional (identische Kopien) |
| K8 Framework-Konventionen | ✅ [kiaf-explore]-Präfix, Deutsch, message-template, Open Questions |

**Zusätzlich verifiziert (Mensch-Anfragen):** Parallel-Spawn (2 bg-Subagenten gleichzeitig, parallele Mailbox-Schreibung hash-verifiziert), Modell-Determinismus (`model: swe-2`-Pin funktioniert, Router-Varianz eliminiert).

**Bekannte Grenzen:** devin ≥ v3000.11.1 erforderlich für `write`-Grant (unter 10.67: M-5a-Fallback nötig); laufendes Modell ohne Pin nicht anzeigbar; Subagenten zustandslos.

## Proposed Change

**Subagent-Orchestrierung wird permanenter, komplementärer Aktivierungsweg** — Hybrid-Regel:

1. **Neue Policy `agent-system/subagent-orchestration-policy.md`** (statt AGENTS.md-Wachstum, F-10/E-2):
   - Orchestrator darf Agenten via `run_subagent` mit registrierten `kiaf-`-Profilen aktivieren — als Alternative zum Multi-Chat-Handoff.
   - Transparenz-Protokoll bindend: Chat-Ankündigung + Spawn-Log im session-status vor jedem Spawn.
   - Subagent-Spawns zählen zum Parallel-Limit (M-3 → Regel).
   - Jedes Profil = eigene Mailbox `agent-system/agents/<name>/` + Registry-Eintrag + Zwei-Kopien-Pflicht (Mensch-Amendment M-5b).
   - Profil-Governance: jedes neue Profil / jede Änderung an `allowed-tools`, `model`, `max-nesting`, System-Prompt = eigener GCR (M-2 → Regel). Ausnahme: `model:`-Pin-Wechsel auf bereits whitelisted Modelle (Whitelist-Regime = der Freigabeweg).
   - `max-nesting` bleibt ungesetzt (keine Subagent-Nests).
   - Multi-Chat-Workflow bleibt Default und plattformneutraler Fallback; Subagent-Weg ist Devin-spezifisch + optional.
   - Freigabe-Regeln unverändert: Commits, Pushs, Deployments, Governance-Entscheide bleiben Mensch-Sache.
2. **Root AGENTS.md + orchestrator/AGENTS.md:** Verweis auf die neue Policy + Aktualisierung „steuert keine Agenten direkt" → „aktiviert via Handoff oder registriertem Subagent-Profil".
3. **agent-registry.md:** Regel „Subagent-Profile erhalten Registry-Eintrag + Mailbox wie Fachagenten".
4. **docs/platform-compatibility.md:** Abschnitt „Devin Subagent-Aktivierung (optional)".
5. **Mindestversion:** `devin ≥ v3000.11.1` für write-fähige Subagent-Profile dokumentieren.

## Reasoning

- Empirie statt Spekulation: alle M-Bedingungen wurden unter Auflagen getestet und erfüllt; der PoC fand nebenbei 4 reale Framework-Defekte (→ GCR-002) — der Mechanismus erwies sich selbst als QS-Werkzeug.
- Hub-Modell bleibt kohärent (F-3 des Governance-Reviews): Subagenten sind orchestrator-delegierte Worker, kein zweiter Kommunikationspfad.
- Plattformneutralität gewahrt: `.agents/` + Multi-Chat-Fallback; kein Zwang für Projekte ohne Devin.
- Menschliche Hoheit verschiebt sich nicht: Transparenz-Protokoll ersetzt das Fenster-Gate dokumentarisch; Freigaben bleiben.

## Affected Agents

- Orchestrator (primär: permanente zweite Aktivierungsoption)
- kiaf-explore (PoC → regulärer Subagent-Agent)
- Alle künftigen `kiaf-`-Profile (per eigenem GCR)
- Governance (Review + künftige Profil-GCRs), Knowledge Agent (PoC-Learnings → Wiki)

## Affected Workflows

- Multi-Chat-Workflow (bleibt Default + Fallback)
- `/project-onboarding` — optional: `.devin/agents/` + `.agents/agents/` in Kopie-Checkliste aufnehmen
- Onboarding: Projekte können Subagent-Modus deaktivieren (Opt-out dokumentieren)

## Risk If Changed

- **Experimentelles Format:** Devin Custom Subagents sind experimental — Mitigation: Multi-Chat bleibt Fallback; Profil-Dateien trivial portierbar.
- **Kosten:** Subagent-Fan-out multipliziert Inferenz — Mitigation: `model:`-Pin + Whitelist-Regime + Parallel-Limit + Kosteneffizienz-Prinzip.
- **Regelverfall:** „Subagent ist bequemer" könnte Freigabe-Gates weichspülen — Mitigation: Policy festschreibt, dass Mensch-Freigaben unverändert gelten; Subagenten können `ask_user_question` nicht nutzen (Eskalation über Parent).
- **Qualitäts-Drift:** zustandslose Worker ohne Review-Kultur — Mitigation: QS-Blick des Orchestrators Pflicht (e2-Faktenfehler als Beleg).

## Risk If Not Changed

- Ausnahme läuft aus → funktionierende, getestete Infrastruktur wird formal regelwidrig; kiaf-explore-Profil müsste entfernt werden.
- Framework verschenkt dokumentierten Produktivitätsgewinn (Handoff-Overhead bleibt Bottleneck, vgl. OWS-Praxis).

## Compatibility Impact

Devin-spezifisch, optional. Generic `AGENTS.md`-Kompatibilität: Multi-Chat bleibt dokumentierter Default — Windsurf/Cascade unverändert. `.agents/agents/` ist plattformneutraler Ablageort (E-3), `.devin/agents/` gespiegelte Kopie für Devin-Discovery.

## Recommendation

**Accept** — die befristete Ausnahme hat ihre Bedingungen erfüllt; permanente Regel in neuer Policy-Datei bündelt alle verifizierten Auflagen (M-1 bis M-5 + Mensch-Amendments) statt sie über AGENTS.md-Dateien zu streuen.

## Human Decision

**Accepted (adapt) — Mensch-Entscheid 2026-10-25.**

Die verbindlichen Bedingungen A-1 bis A-6 aus dem Governance Review gelten als Teil der Annahme; die optionalen Hinweise E-1 bis E-3 werden bei der Umsetzung berücksichtigt. Umsetzungsreihenfolge: neue Policy → AGENTS.md-Verweise → Registry/Status-Bereinigung → platform-compatibility.

## Follow-Up Actions

Nach menschlicher Freigabe:

1. `agent-system/subagent-orchestration-policy.md` erstellen (Konditionen konsolidieren)
2. Root AGENTS.md + orchestrator/AGENTS.md minimal ergänzen (Verweis)
3. agent-registry.md Einordnungs-Regel
4. docs/platform-compatibility.md Devin-Abschnitt
5. Onboarding-Dokumente: `.agents/` + `.devin/` in Kopie-Checkliste
6. KnowledgeIngestRequest: PoC-Erkenntnisse ins Wiki

## Governance Review (2026-10-25, KI-Governance Agent, Task T-GOV-003)

**Gesamturteil: ADAPT** — die permanente Hybrid-Regel ist fachlich gerechtfertigt und empirisch belegt; 6 verbindliche Bedingungen sichern die Regelqualität bei der Umsetzung.

### Klassifizierung

- Governance-relevant: ja (permanenter Wechsel des Aktivierungsmodells)
- Root-AGENTS.md-relevant: ja (Abschnitt Orchestrator-Rolle)
- Plattformspezifisch: ja (Devin-only, optional; Multi-Chat bleibt Default/Fallback)
- Framework-GCR im Quell-Framework

### Findings-Verifikation

- **PoC-Belege ✅** — TaskResults 001a–e2 physisch in orchestrator/archive + kiaf-explore/outbox verifiziert (Zwei-Kopien, template-konform); K1–K8-Befunde deckungsgleich mit session-status-Spawn-Log. Der e2-Faktenfehler (falsche Outbox-Behauptung) ist verifiziert → QS-Blick-Pflicht ist berechtigt, kein Papierrisiko.
- **Profil-Stand ✅** — `.agents/agents/kiaf-explore.md` + `.devin/agents/kiaf-explore.md` identisch (40 Z., `model: swe-2`, allowed-tools read/grep/glob/write, max-nesting ungesetzt).
- **Mindestversion ✅** — write-grant via allowed-tools ab devin v3000.11.1 (changelog-dokumentiert; installiert 3000.11.216; unter 11.1 → M-5a-Fallback orchestrierte Ablage).
- **Hub-Kohärenz ✅** — Subagenten sind orchestrator-delegierte Worker (kein zweiter Kommunikationspfad, eigene Mailbox, berichten an Orchestrator-Inbox); `ask_user_question` entzogen → Eskalation über Parent/Open Questions dokumentiert.
- **Budget-Problem ⚠️** — orchestrator/AGENTS.md steht bei 177/180 Zeilen (harte Grenze instruction-budget-policy) → netto max. +3 Zeilen (→ A-1).
- **PoC-Status-Reste ⚠️** — kiaf-explore/AGENTS.md („Du bist ein PoC-Agent") + Registry-Eintrag („PoC-Subagent") müssen bei Adoption auf regulären Status umgestellt werden (→ A-2).
- **Affected-Files-Lücke ⚠️** — `handoff-prompt-template.md` (M-4d-Ableitung) + `session-continuity-policy.md` (Spawn-Log) fehlen in der Liste (→ A-4).

### Verbindliche Bedingungen (A) bei Annahme

- **A-1 — Budget-Limit:** orchestrator/AGENTS.md darf 180 Zeilen nicht überschreiten (Ist: 177 → max. +3 netto). Edit in Verweis-Form; alle Detailregeln in die neue Policy. Bei Mehrbedarf: kompensierende Kürzung im selben Edit, kein Limit-Bruch.
- **A-2 — PoC-Status bereinigen:** kiaf-explore/AGENTS.md + agent-registry.md-Eintrag von „PoC-Subagent (T-POC-001)" auf regulären Subagent-Status umstellen; GCR-001-Bezug als historische Herkunft erhalten.
- **A-3 — Kanonik/Mirror:** `.agents/agents/` ist der kanonische Profil-Ablageort, `.devin/agents/` die gespiegelte Kopie für Devin-Discovery. Die neue Policy schreibt Identitäts-Pflicht + Drift-Check bei jeder Profil-Änderung fest.
- **A-4 — Affected-Files ergänzen:** `agent-system/handoff-prompt-template.md` (Ableitung des Subagent-Task-Prompts, M-4d) und `agent-system/session-continuity-policy.md` (Spawn-Log-Verankerung) — mindestens als Referenzen in der neuen Policy, ggf. Minimal-Edits.
- **A-5 — Projekt-Modus-Klarstellung:** Für bestehende Projekte ist der Subagent-Modus Opt-in (Sync + menschliche Freigabe — OWS-Root-AGENTS.md deklariert „Multi-Chat-Workflow verpflichtend"); bei neuen Onboardings ist Opt-out dokumentierbar. Multi-Chat bleibt überall der dokumentierte Fallback.
- **A-6 — QS-Pflicht:** Der Orchestrator verifiziert jedes Subagent-TaskResult auf Plausibilität/Fakten vor Weiterverarbeitung (e2-Faktenfehler als Beleg) — verbindlich in die neue Policy.

### Optionale Hinweise (E)

- **E-1:** T-POC-001f (Modell-Pin-Verifikation) hat kein Mailbox-TaskResult — reine Verifikations-Spawns im Spawn-Log als solche kennzeichnen (kein TaskResult nötig).
- **E-2:** Neue `subagent-orchestration-policy.md` ≤ 200 Zeilen halten (instruction-budget-policy).
- **E-3:** `model:`-Pin-Regel in der Policy explizit auf `model-whitelist.md` verweisen statt paraphrasieren (Single Source).

### Beantwortung der offenen Frage aus dem Request

- **Parallel-Limit:** Die M-3-Zählregel genügt — kein eigenes Subagent-Deckel nötig. Empirie: 2 parallele bg-Spawns hash-verifiziert erfolgreich; das generelle Limit (Default 3, projekt-anpassbar) deckt Fan-out ab. Ein separates Deckel würde doppelte Zählsemantik erzeugen.

### Empfehlung

**adapt** — Adoption mit A-1 bis A-6. Reject wäre unverhältnismäßig (die M-1-Ausnahme liefe aus; verifizierte Infrastruktur würde formal regelwidrig). Blanker adopt ließe Budget-Grenze, PoC-Status-Reste, Kanonik/Mirror und Projekt-Modus unkonditioniert.
