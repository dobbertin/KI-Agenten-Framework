# Governance Change Request: Verifikations-Spawn-Ausnahme im kiaf-explore-Profil

## Metadata

- Date: 2026-10-25
- Proposed By: Orchestrator Agent (Finding F-7 aus T-REV-001, kiaf-explore Lücken-Review)
- Affected Area: Subagent-Profil / System-Prompt — GCR-pflichtig nach `agent-system/subagent-orchestration-policy.md` (Profil-Governance)
- Affected Files:
  - `.agents/agents/kiaf-explore.md` (kanonisch)
  - `.devin/agents/kiaf-explore.md` (Mirror — Identitätspflicht)
  - `agent-system/agents/kiaf-explore/AGENTS.md` (Abschnitt „Pflicht: Abschluss")
- Status: Accepted (adapt)
- Human Approval Required: Yes
- Related: GCR-2026-10-25-003 (Accepted adapt), T-REV-001 TaskResult `20261025-201500-from-kiaf-explore-to-orchestrator-trev001-taskresult` (Finding F-7)

## Problem

Regelkonflikt zwischen Policy und Profil:

- `agent-system/subagent-orchestration-policy.md` („Spawn-Regeln") erlaubt **Verifikations-Spawns ohne Mailbox-TaskResult** (E-1-Umsetzung: reine Laufzeit-Verifikationen werden im Spawn-Log gekennzeichnet).
- `.agents/agents/kiaf-explore.md` („Pflicht: Mailbox-Abschluss") und `agent-system/agents/kiaf-explore/AGENTS.md` („Pflicht: Abschluss") fordern ausnahmslos: „Jeder Task endet mit einer TaskResult-Datei."

Deklariert der Orchestrator einen Spawn als Verifikations-Spawn, bekommt der Subagent widersprüchliche Pflichten. Der Konflikt ist latent (wird erst beim ersten Verifikations-Spawn aktiv), dann aber ein direkter Regelverstoß — egal wie der Subagent sich verhält.

## Proposed Change

Ausnahme-Klausel in allen drei Dateien ergänzen:

- Profil `.agents/agents/kiaf-explore.md` + Mirror `.devin/agents/kiaf-explore.md`, Abschnitt „Pflicht: Mailbox-Abschluss (Zwei-Kopien-Modell)": Hinweis „**Ausnahme:** Kennzeichnet der Spawn-Prompt den Task ausdrücklich als *Verifikations-Spawn*, entfällt die TaskResult-Pflicht — kurze Chat-Rückmeldung an den Parent genügt."
- `agent-system/agents/kiaf-explore/AGENTS.md`, Abschnitt „Pflicht: Abschluss": dieselbe Ausnahme-Klausel analog.

Beide Profil-Kopien im selben Edit ändern + Drift-Check (Identität) verifizieren.

## Reasoning

- Der Konflikt ist belegt (T-REV-001 F-7 mit Zeilenbelegen).
- Die Ausnahme ist fachlich gewollt (E-1): Verifikations-Spawns erzeugen kein Arbeitsergebnis, ein leeres TaskResult wäre Bürokratie.
- Profil-/System-Prompt-Änderungen sind per `subagent-orchestration-policy.md` GCR-pflichtig — daher dieser GCR statt Direkt-Fix.

## Affected Agents

- kiaf-explore (Profil + AGENTS.md)
- Orchestrator (Spawn-Prompt muss Verifikations-Spawns ausdrücklich kennzeichnen — bereits in Policy verankert)
- Alle künftigen `kiaf-`-Profile (Klausel als Muster)

## Risk If Changed

- Minimal: Subagent könnte Tasks als „Verifikation" umdeuten — Mitigation: die Kennzeichnung kommt vom Orchestrator im Spawn-Prompt, nicht vom Subagenten selbst; Spawn-Log dokumentiert jeden Verifikations-Spawn.

## Risk If Not Changed

- Latenter Regelkonflikt: erster Verifikations-Spawn erzeugt garantierten Regelverstoß (TaskResult-Pflicht vs. Policy-Ausnahme).

## Compatibility Impact

Gering — Klarstellung, kein Verhaltenswechsel. Mirror-Identität `.agents/`↔`.devin/` wird im selben Edit gewahrt (Drift-Check).

## Recommendation

**Accept** — kleine, gezielte Konfliktauflösung; GCR-Weg ist wegen Profil-Governance formal nötig.

## Human Decision

**Accepted (adapt) — 2026-10-25** nach Governance-Review T-GOV-004 (Urteil: ADAPT).

Verbindliche Umsetzungsbedingungen:

- **B-4-1 Markierungsquelle neutral formulieren:** „Kennzeichnet der Auftrag — Spawn-Prompt bzw. die referenzierte Inbox-TaskAssignment — den Task ausdrücklich als Verifikations-Spawn, entfällt die TaskResult-Pflicht; kurze Chat-Rückmeldung an den Parent genügt." (Deckt Hybrid- und Inbox-First-Modus ab.)
- **B-4-2 Koordinierter Edit:** beide Profil-Kopien im selben Edit + `kiaf-explore/AGENTS.md`; danach Drift-Check per diff. Bei gleichzeitiger Freigabe von GCR-005: eine gemeinsame Edit-Welle für alle drei Dateien, ein Drift-Check am Ende.
- **B-4-3 Muster-Verankerung:** die Klausel als Muster-Textbaustein für künftige `kiaf-`-Profile in `subagent-orchestration-policy.md` vermerken. Jedes neue Profil enthält sie bei Erstellung; der Profil-GCR prüft sie mit.

## Follow-Up Actions

Nach menschlicher Freigabe:

1. Ausnahme-Klausel in `.agents/agents/kiaf-explore.md` + `.devin/agents/kiaf-explore.md` (identisch) einfügen
2. Analoge Klausel in `agent-system/agents/kiaf-explore/AGENTS.md`
3. Drift-Check beider Profil-Kopien (diff)
