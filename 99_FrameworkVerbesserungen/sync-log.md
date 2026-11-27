# Framework Sync-Log

## 2026-11-27 projekt-zu-quelle | OWS Sync-back Bundle 2 umgesetzt (GCR-009, Working Tree)

- Source: D:\Arbeit\Open Workspace Stack (nur gelesen; relevante Bestände: governance-change-requests, governance/outbox+archive, 99_FrameworkVerbesserungen)
- Target: D:\Arbeit\KI-Agenten-Framework
- Action: volles Delta seit 2026-10-27 inventarisiert und als `GCR-2026-11-27-009-ows-sync-back-bundle-2.md` gebündelt; Mensch-Entscheide im Chat: volles Delta, Autonomie-/Security-Neuerungen voll aktiv, OWS-GCR-072–074 sofort übernehmen
- Status: umgesetzt, committed als `e424938` und gepusht (`c846756..b937a02` auf origin/main)
- Notes: übernommen/adaptiert u.a. Welle-2/3-Profile (17 Paare), persona+pm, decision-classification/decision-log, delegation-request, coding-policy, communication-policy-Split in message-catalog/message-routing, skill-index/skill-regime, Session-/Parallelitäts-/Spawn-Freeze-Regime, Self-Spawn + Registry-SSOT + Spawn-Autoritäts-Token, Wiki-Lese-/KA-Write-/Append-/Snapshot-Regime, UI-e2e konditional, generische Dev-Chain, Validator-Update. Ausgeschlossen/abgelehnt: OWS-GCR-047 (rejected), GCR-055 (draft), OWS-projektspezifische Live-Ops-/midPoint-/Authentik-/NUC-/Dell-/admin-ui-Aktivdetails; Live-Ops nur conditional nach projektseitiger Instanziierung.
- Verification: T-EXP-003 read-only Coverage-Matrix über OWS-GCR-031/033–074 vollständig; Nachzug A1 tmp-Helper-Template, A2 README-Status, A3 Parallelitäts-/Offene-Punkte-Doku; Validator 0/0.

## 2026-10-27 projekt-zu-quelle | OWS Sync-back vorbereitet (T-EXP-001, GCR-008)

- Source: D:\Arbeit\Open Workspace Stack (Branch `chore/framework-update-v1.0`, nur gelesen)
- Target: D:\Arbeit\KI-Agenten-Framework
- Action: Vollanalyse OWS (30 GCRs, 10 FOs, 5 neue Policies, 14 Profil-Paare) via T-EXP-001 → 14 generische Sync-Kandidaten als `GCR-2026-10-27-008-ows-sync-back-bundle.md` gebündelt (Paket A Fundament / Paket B Struktur); GovernanceReviewRequest T-GOV-018 zugestellt
- Status: GCR Proposed — Governance-Review + Mensch-Entscheid ausstehend
- Notes: Projektspezifisches explizit ausgeklammert (midpoint-ops, ows-authentik, NUC-Whitelists, jml-test, Backlog-Inhalte); Git-Delegation (OWS-GCR-027) als adapt/Opt-in-Policy vorgeschlagen; Welle-2-Profile + GCR-024-Thema ausgeklammert; Repo-Cleanup parallel umgesetzt (handoffs/+workflows/ → _archive, Validator-Fixes, INSTALL.md neu, current-framework-status aktualisiert, 181 Trailing-Space-Zeilen)

## 2026-10-25 projekt-zu-quelle | OWS Update-Pilot Dry-Run (T-UPD-001)

- Source: D:\Arbeit\Open Workspace Stack (Update Agent, TaskResult `20261025-210937`)
- Target: D:\Arbeit\KI-Agenten-Framework
- Action: Pilot-Befunde P-1..P-6 registriert (`framework-observations/002-update-pilot-dry-run-befunde.md`)
- Status: registriert — GCR-Kandidaten offen (Update-Mechanismus: Frische-Check, Substitutions-Whitelist, Manifest-Vollständigkeit, Meta-Agent-Identität, Dry-Run-Verifikation)
- Notes: OWS-Entscheide 2026-10-25: Opt-in Subagent-Modus ✓, Konflikt-Auflösung wie empfohlen, Go echter Lauf auf `chore/framework-update-v1.0`. Paket-Stand `79800c5` vs. Quell `bda99a7` (Welle 1) — Welle-1-Delta kommt nicht über dieses Paket → Folge-Paket-Kandidat.

## 2026-10-25 quelle-zu-projekt | GCR-002/003-Umsetzung → OWS Sync-Kandidat

- Source: D:\Arbeit\KI-Agenten-Framework
- Target: D:\Arbeit\Open Workspace Stack
- Action: Sync-Kandidat registriert — GCR-002 Messaging-Fixes (TaskAssignment/TaskResult-Kanonik, Verifikations-Doppelregel, optionales Findings-Feld, github-README) + GCR-003 Subagent-Orchestrierung (neue Policy, Profile `.agents/`+`.devin/`, kiaf-explore-Agent, model-whitelist)
- Status: umgesetzt — Commit `85a9b3b` auf OWS-Branch `chore/framework-update-v1.0` gepusht (2026-10-25); Opt-in Subagent-Modus JA inkl. Welle-1-Profile
- Notes: Subagent-Modus für OWS = Opt-in (A-5): OWS-Root-AGENTS.md deklariert „Multi-Chat-Workflow verpflichtend" — Übernahme nur mit expliziter Freigabe im OWS-Projekt; Multi-Chat bleibt Fallback. devin ≥ v3000.11.1 nötig für write-fähige Profile.

## 2026-10-25 quelle-zu-projekt | GCR-004/005/006/007-Übertragung → OWS Sync-Kandidat

- Source: D:\Arbeit\KI-Agenten-Framework
- Target: D:\Arbeit\Open Workspace Stack
- Action: Sync-Kandidat umgesetzt — GCR-004 (Verifikations-Spawn-Ausnahme + Muster-Klausel), GCR-005 (Subagent-First Devin-Default + Inbox-First), GCR-006 (Update-Mechanismus: Update Agent + `framework-updates/`), GCR-007 Welle 1 (`subagent-profil-template` + 7 `kiaf-*`-Profile + Adapter-Verweise)
- Status: umgesetzt — Commit `85a9b3b` (`chore/framework-update-v1.0`), Opt-in-Entscheid Mensch 2026-10-25
- Notes: 7 Welle-1-Profil-Paare (`kiaf-architect`/`kiaf-code-reviewer`/`kiaf-documentation`/`kiaf-dsgvo`/`kiaf-license`/`kiaf-reviewer`/`kiaf-security` × `.agents/`+`.devin/`) als Konsistenz-Bestandteil mitübertragen — nicht in ursprünglicher Opt-in-Liste, erforderlich gegen dangling Verweise (P-7).

## 2026-10-25 projekt-zu-quelle | OWS Sync-back (T-SYNC-001)

- Source: D:\Arbeit\Open Workspace Stack (Onboarding 2026-07-12, Quell-Stand 316876a)
- Target: D:\Arbeit\KI-Agenten-Framework (Working Tree, Baseline d4dda09)
- Action: Sync-back-Triage von 5 Beobachtungen + 13 GCRs; Umsetzung der freigegebenen Pakete A–F (Mensch-Entscheide B1–B8 vom 2026-10-25)
- Status: umgesetzt — Commits paketweise nach Mensch-Freigabe
- Notes: adopt S1–S5, S7, S8; adapt S6 (License Agent generalisiert), S9 (`Live-Ops-Freigabe` als optionales Template-Feld); P1–P3 → `agent-system/server-operations-policy-template.md` (schlankes Gerüst); B5: Parallel-Limit „Default: 3 (projekt-anpassbar)"; B6 (Framework-Beobachtung 001) NICHT umgesetzt — läuft projektseitig; Klasse 3 ausgeschlossen; Folge-GCR-Kandidaten: O2 (||-Tabellen), O3 (Mailbox-Durability), O4 (DecisionRequest-Format)
