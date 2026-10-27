# Governance Change Request: OWS Sync-back Bundle (Framework-Verbesserungen aus Live-Betrieb)

## Metadata

- Date: 2026-10-27
- Proposed By: Orchestrator Agent (auf Basis T-EXP-001 OWS-Analyse + T-EXP-002 Repo-Audit)
- Affected Area: Mailbox-Zuverlässigkeit, Templates, Policies, Subagent-Betrieb, Self-Improvement, Onboarding
- Affected Files:
  - neu: `agent-system/agent-workflow-chains.md`, `agent-system/improvement-backlog.md`, `agent-system/git-delegation-policy.md`
  - `.windsurf/skills/agent-message-routing/{delivery-model,message-id-rules,message-routing-checklist}.md`
  - `agent-system/{agent-communication-policy,subagent-orchestration-policy,self-improvement-policy,research-and-escalation-policy,instruction-budget-policy,completion-checklist,message-template,handoff-prompt-template,subagent-profil-template,agent-registry}.md`
  - `agent-system/agents/{orchestrator,onboarding}/AGENTS.md`
  - `.agents/agents/*.md` + `.devin/agents/*.md` (8 Profil-Paare)
  - `.gitignore` (Mailbox-Negationsmuster)
- Status: Proposed
- Human Approval Required: Yes
- Related: T-EXP-001 TaskResult (`20261027-140000-...`), T-EXP-002 TaskResult (`20261027-134000-...`), OWS-GCRs 016–032 (dort Accepted/Implemented), FO-001 (orchestrator-inbox-archivierung)

## Problem

OWS läuft seit 2026-07-12 mit der Framework-Kopie und hat 30 GCRs produktiv entschieden — die Quelle ist um ~14 Verbesserungen zurückgefallen. Konkrete Defekte in der Quelle (durch OWS-Nutzung bewiesen):

1. **Mailbox-Fragilität**: verlorene Zustellungen (T-GOV-007, T-GOV-017 dokumentieren fehlende Zustellung!), keine Absenz-Behandlung, keine Hash-Verifikationspflicht, `.gitignore` ohne Negationsmuster (R3), kein Namensmuster-Pflichtfeld
2. **Template-Schwächen**: Handoff-Prompts ohne Projekt-Repository-Zeile (Mehr-Projekt-Verwechslungs-Risiko), kein Mindestprofil für Kurzform, kein Selbstcheck, kein `Git-Freigabe:`-Feld, keine `Task-Klasse:`/`Mensch-Action-Items`-Spezifikation
3. **Fehlende Mechanismen**: kein Improvement-Backlog (wiederkehrende Reibung wird nicht gezählt — OWS hat IB-001..009), keine verbindlichen Workflow-Ketten (QS-Trigger nur Beispiel-Inline), kein Fehlversuch-Recherche-Gate
4. **Subagent-Betrieb**: session-gekoppelte TaskResult-Verarbeitung, keine exec-Whitelist, keine Selbst-Archivierungs-Regel, Welle-2-Profile fehlen
5. **Budget-Disziplin**: kein 150er-Pflicht-Audit, keine 170er-Sperre, kein Pointer-/Pflichtlektüre-Modell (OWS-orchestrator 124 Z. vs. Quelle 179 Z.)
6. **Kleinbefunde**: onboarding/AGENTS.md fehlt Abfrage-Punkt 16 (Subagent-Modus), handoff-prompt-template Z.~170 stale Plattform-Referenz

## Proposed Change

Übernahme der generischen OWS-Verbesserungen als **Batch-GCR in zwei Paketen** (B-7-6-Präzedenz: Batch erfüllt Einzel-GCR-Pflicht). Projektspezifisches bleibt in OWS (midpoint-ops, ows-authentik, NUC-Whitelists, jml-test-Regime, Backlog-Inhalte).

### Paket A — Betriebs-Fundament (empfohlen zuerst)

| Nr | Quelle (OWS-GCR) | Änderung |
|----|------|----------|
| A1 | 016+017+026 | **Mailbox-Paket**: R1–R6 (Edit-Freeze beim Senden, Lost-Recovery mit Hash-Verifikation, Typ-Token-Naming inkl. **`addendum`-Token** + `.gitignore`-Negationsmuster, R4 Live-Ops-Bann im Task-Body, R5 Profil-Sichtbarkeits-Regel, R6 Mindest-Redundanz), Absenz-Protokoll, Ziel-Adress-Check, Stale-Original-Regel, Selbst-Archivierung + Orchestrator-Gegenprobe („archiviert durch Agent / nachgeholt") → delivery-model.md, message-id-rules.md, message-routing-checklist.md, agent-communication-policy.md, subagent-orchestration-policy.md, `.gitignore`, completion-checklist.md |
| A2 | 020+021+029 | **Template-Bündel**: `Projekt-Repository:`-Pflichtzeile + Form-Auswahl-Regel + Kurzform-Mindestprofil + Selbstcheck (handoff-prompt-template.md); `Task-Klasse:`, `Git-Freigabe:`, `Erwartetes TaskResult-Namensmuster`, §Mensch-Action-Items, File-Naming (message-template.md) |
| A3 | 022 | **improvement-backlog.md** (neu, leeres Register mit Format) + §Wiederkehrende-Reibung in self-improvement-policy.md (≥2 Belege in ≥2 Sessions → Eskalation) |
| A4 | 016 | Session-Start-Archivierungs-Pflicht → orchestrator/AGENTS.md Inbox-Abschnitt (schließt FO-001) |

### Paket B — Struktur

| Nr | Quelle | Änderung |
|----|------|----------|
| B1 | 023 | **agent-workflow-chains.md** (neu): 10 Task-Klassen + chain-role-Slots + zweistufiger Escape-Hatch; orchestrator/AGENTS.md ersetzt Inline-QS-Trigger durch Pointer; `chain-role:`-Feld in agent-registry.md; `Task-Klasse:` in message-template; Ketten-Check in completion-checklist.md |
| B2 | 025+IB-006/008 | **Budget-Schärfung** → instruction-budget-policy.md: 150er-Pflicht-Audit, 170er-Sperre, Pointer-Fähigkeit, `Pflichtlektüre:`-Marker + **Budget-Prüfpunkt in GCR-Entwurfs-/Review-Checkliste** („Ziel-Datei >200 Z.? → Auslagerung erwägen", OWS IB-008). Sofort-Befund in Quelle: `agent-communication-policy.md` = 273 Z., `self-improvement-policy.md` = 203 Z. — beide >200, Auslagerungs-Pflicht nach neuer Regel. (OWS P2/P3 — common-rules-Auslagerung — NICHT Teil; dort selbst unvollendet) |
| B3 | 027 | **git-delegation-policy.md** (neu): Begriffstrennung Git-Op vs GitHub-Aktion + `Git-Freigabe:`-Feld + Negativliste (main/Secrets/Rewrite/Tags/Merge). **Als verfügbare, per-Opt-in-aktivierbare Policy** — im Quell-Repo selbst NICHT aktiv delegiert (Mensch-Entscheid B2: adapt); Aktivierung pro Projekt/Task |
| B4 | 018+019+028 | **Subagent-Paket**: session-entkoppelte TaskResult-Verarbeitung (subagent-orchestration-policy), exec-Verwendungs-Whitelist + harmonisierte Grenzzeile in allen 8 Profil-Paaren + subagent-profil-template (Selbst-Archivierung, Infix-Naming) |
| B5 | 031-B1 | Fehlversuch-Recherche-Gate → research-and-escalation-policy.md (nach 3 Fehlversuchen Pflicht-Recherche vor weiterem Trial-and-Error) |
| B6 | Repo-Audit+GCR-025(6/7) | **Bug-Fixes + Copy-Disziplin**: onboarding/AGENTS.md Abfrage-Punkt 16 (Subagent-Modus) ergänzen; handoff-prompt-template stale Plattform-Referenz; **Subagent-Adapter-Standardblock** (2-Zeilen-Format: `Subagent-Profil \`kiaf-<name>\` (\`.agents/agents/kiaf-<name>.md\`, Mirror \`.devin/agents/\`) — kanonische Rollen-Definition bleibt diese Datei; Betriebsregeln subagent-orchestration-policy.md.`) konsistent in alle Profil-Träger-AGENTS.md; **plattformneutrale Formulierung** („`agent-system/` + Plattform-Verzeichnis (`.devin/` bzw. `.windsurf/`) immer mitkopieren") ersetzt `.windsurf/`-Hardcodierung in Onboarding-Regeln/Docs; **Verweis-Integritäts-Check** in Onboarding-Prüfliste (referenzierte Dateien müssen mitkopiert werden — OWS-Gegenbeispiel: dort fehlt `docs/framework-sync.md`, governance/AGENTS.md verweist darauf) |

**Explizit NICHT Teil**: OWS-Welle-2-Profil-Dateien selbst (Quelle migriert bedarfsgetrieben nach W1-Verifikation, T-GOV-017); GCR-024-Thema (Session-Handoff-Ökonomie — in OWS selbst unentschieden, IB-004; FO dokumentiert: Ziel-Dateien wären `session-continuity-policy.md` + `orchestrator-session-handoff-template.md`); Parallel-Limit-Wert; projektspezifische Policies.

## Reasoning

- Jede Verbesserung ist **produktiv erprobt** (OWS: ~30 Work Packages, Live-Ops, 3 Monate) — keine Theorie
- Die Defekte sind **in der Quelle reproduziert**: 2× Zustell-Lücke Governance (T-GOV-007/017), fehlende Mailbox-Redundanz
- Ohne Sync erbt das nächste Brownfield-Projekt (geplant!) die bekannten Defekte und erfindet die Lösungen erneut
- Git-Delegation als Opt-in-Policy: Mechanismus verfügbar, Autonomie-Entscheid bleibt projekt-/taskweise beim Menschen

## Affected Agents

orchestrator (Inbox-Ablauf, QS-Trigger→Chains-Pointer, Archivierungs-Pflicht), onboarding (Punkt 16), alle kiaf-*-Subagenten (exec-Whitelist, Selbst-Archivierung), update (keine Änderung), governance (Backlog-Review-Turnus)

## Affected Workflows

`.windsurf/workflows/`: agent-send-message (Delivery-Check + Negationsmuster), agent-process-inbox (Absenz-Protokoll), agent-self-improvement-review (Backlog-Verweis), governance-* (keine funktionale Änderung)

## Risk If Changed

- Paket A berührt den Kommunikations-Kern — Fehler dort bricht Mailbox-Disziplin → Mitigation: Umsetzung in einer koordinierten Edit-Welle + Drift-Check + Validator-Lauf
- `chain-role:`-Pflichtfeld muss in allen 19 Registry-Einträgen nachgezogen werden — Inkonsistenz-Risiko bei Teilumsetzung
- git-delegation-policy könnte als "Autonomie ist aktiv" missverstanden werden → Mitigation: expliziter Opt-in-Vermerk in der Policy-Datei selbst
- Umsetzungsaufwand: ~15 Dateien + 8 Profil-Paare (Edit-Welle)

## Risk If Not Changed

- Quell-Framework driftet dauerhaft hinter OWS → Sync-Lücke wächst, nächstes Projekt erbt Defekte
- Mailbox-Lücken reproduzieren sich (bereits 2× produziert: T-GOV-007, T-GOV-017)
- Wiederkehrende Reibung bleibt ungezählt → keine datenbasierte Priorisierung von Framework-Fixes

## Compatibility Impact

Plattformneutral: alle Änderungen sind Markdown-Regelwerk, keine Plattform-Features. `.devin/`+`.agents/`-Profil-Änderungen betreffen Devin — Multi-Chat-Fallback unverändert funktionsfähig. OWS kann die Sync-Deltas via Update-Paket v1.1 zurückbekommen (Kreis-Sync — manifestiert dann als bestätigender No-Op für bereits implementierte Teile).

## Recommendation

**Accepted (adapt)** empfohlen: Paket A zuerst komplett umsetzen, Paket B in Reihenfolge B1→B2→B3→B4→B5→B6. B3 (git-delegation) als Opt-in-Policy — Aktivierung im Quell-Repo selbst separat entscheiden.

## Human Decision

**Accepted (adapt) — 2026-10-27** (Mensch-Entscheid im Chat: „alles nach Empfehlung")

- Governance-Review T-GOV-018: Accepted adapt, Bedingungen **B-8-1 bis B-8-14** verbindlich vor Umsetzung (siehe TaskResult `20261027-140000-from-governance-to-orchestrator-t-gov-018-taskresult`)
- **OQ-1 (B-8-4): JA** — Quell-Repo committed Action-Typ-Nachrichten (taskassignment/taskresult/reviewrequest/addendum) via `.gitignore`-Negationsmustern; §Versionierung-Amendment bei Umsetzung ergänzen
- **OQ-2 (B-8-3): JA** — `Addendum` als Message-Type in comm-policy aufnehmen
- **B3-Disposition:** `git-delegation-policy.md` als normale Policy mit Dormant-Header (Opt-in, im Quell-Repo nicht aktiv) — kein `-template`-Suffix

## Verifikations-Nachtrag 2026-10-27 (Direkt-Check Orchestrator)

Zusatz-Verifizierung in OWS `agents/governance/`, `governance-change-requests/`, `99_FrameworkVerbesserungen/`:

- **GCR-README identisch** (nur Freigabe-Vermerk) — kein Delta
- **governance/AGENTS.md**: nur Pfad-Deltas + Subagent-Adapter-Sektion (kiaf-governance, W2) — keine neue Regel
- **`addendum`-Token** in OWS-comm-policy Naming-Regel bestätigt (in A1 aufgenommen)
- **IB-008** (Budget-Prüfpunkt) + **IB-006-Klasse** (comm-policy 273, self-improvement-policy 203 — beide >200 in QUELLE verifiziert) → B2 erweitert
- **GCR-025-Bausteine 6+7** (Adapter-Standardblock, plattformneutrale Formulierung) + **Verweis-Integritäts-Check** → B6 erweitert
- **FO session-handoff-Ökonomie**: GCR-024 nie geschrieben — bleibt ausgeklammert (Ziel-Dateien vermerkt)
- **OWS `agent-system/handoffs/`+`workflows/`** existieren dort ebenfalls als tote Duplikate → im Update-Paket v1.1 als `delete`-Manifest-Einträge vormerken
- **OWS `docs/` fehlt `framework-sync.md`** (dangling Ref aus governance/AGENTS.md) → bestätigt Kopierlisten-Fix; für v1.1-Paket als `add`-Eintrag vormerken

## Follow-Up Actions

Bei Accepted:
1. Edit-Welle Paket A → Validator → Drift-Check Profile
2. Edit-Welle Paket B → Validator → Drift-Check
3. `framework-updates/update-v1.1.md` Paket-Entwurf für OWS-Rücksync (Mensch-Entscheid Timing)
4. Registry: chain-role-Felder + Subagent-Tabellen-Update
5. OWS FO-001 als geschlossen markieren (Sync erfolgt)
6. OQ T-GOV-017-3: Governance-Inbox-Lücke als framework-observations/003 registrieren
