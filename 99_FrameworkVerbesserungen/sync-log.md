# Framework Sync-Log

## 2026-10-25 quelle-zu-projekt | GCR-002/003-Umsetzung → OWS Sync-Kandidat

- Source: D:\Arbeit\KI-Agenten-Framework
- Target: D:\Arbeit\Open Workspace Stack
- Action: Sync-Kandidat registriert — GCR-002 Messaging-Fixes (TaskAssignment/TaskResult-Kanonik, Verifikations-Doppelregel, optionales Findings-Feld, github-README) + GCR-003 Subagent-Orchestrierung (neue Policy, Profile `.agents/`+`.devin/`, kiaf-explore-Agent, model-whitelist)
- Status: ausstehend — erfordert menschliche Freigabe + OWS-seitige Umsetzung (OWS-GCR-Prozess)
- Notes: Subagent-Modus für OWS = Opt-in (A-5): OWS-Root-AGENTS.md deklariert „Multi-Chat-Workflow verpflichtend" — Übernahme nur mit expliziter Freigabe im OWS-Projekt; Multi-Chat bleibt Fallback. devin ≥ v3000.11.1 nötig für write-fähige Profile.

## 2026-10-25 projekt-zu-quelle | OWS Sync-back (T-SYNC-001)

- Source: D:\Arbeit\Open Workspace Stack (Onboarding 2026-07-12, Quell-Stand 316876a)
- Target: D:\Arbeit\KI-Agenten-Framework (Working Tree, Baseline d4dda09)
- Action: Sync-back-Triage von 5 Beobachtungen + 13 GCRs; Umsetzung der freigegebenen Pakete A–F (Mensch-Entscheide B1–B8 vom 2026-10-25)
- Status: umgesetzt — Commits paketweise nach Mensch-Freigabe
- Notes: adopt S1–S5, S7, S8; adapt S6 (License Agent generalisiert), S9 (`Live-Ops-Freigabe` als optionales Template-Feld); P1–P3 → `agent-system/server-operations-policy-template.md` (schlankes Gerüst); B5: Parallel-Limit „Default: 3 (projekt-anpassbar)"; B6 (Framework-Beobachtung 001) NICHT umgesetzt — läuft projektseitig; Klasse 3 ausgeschlossen; Folge-GCR-Kandidaten: O2 (||-Tabellen), O3 (Mailbox-Durability), O4 (DecisionRequest-Format)
