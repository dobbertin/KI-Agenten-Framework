# Agent Message: TaskAssignment — OWS Live-Projekt-Analyse für Framework-Verbesserungen

## Metadata

- Message ID: 20261027-131000-from-orchestrator-to-kiaf-explore-t-exp-001-ows-improvement-analysis
- Conversation ID:
- Task ID: T-EXP-001
- Message Type: TaskAssignment
- Source Agent: Orchestrator Agent
- Target Agent: kiaf-explore
- Created: 2026-10-27 13:10
- Priority: high
- Status: new
- Human Approval Required: no (reine Lese-Analyse)
- Live-Ops-Freigabe: none
- Source Outbox Path: agent-system/agents/orchestrator/outbox/
- Target Inbox Path: agent-system/agents/kiaf-explore/inbox/
- Related Message ID:

## Context

Der Mensch will das Quell-Framework (D:\Arbeit\KI-Agenten-Framework) für ein weiteres Brownfield-Onboarding aufräumen. Vorher sollen Verbesserungen aus dem Live-Projekt Open Workspace Stack (OWS, `D:\Arbeit\Open Workspace Stack`) extrahiert werden. OWS läuft seit 2026-07-12 mit einer Framework-Kopie und hat dort 31 GCRs, 5 neue Policies und 10+ Framework-Beobachtungen produziert, die nie vollständig zurückgesynct wurden.

## Requested Action

Lese-Analyse im OWS-Repo (NUR LESEN, nichts ändern):

1. Alle GCRs in `D:\Arbeit\Open Workspace Stack\agent-system\governance-change-requests\` lesen (31 Dateien + README). Pro GCR: Titel, Status (Accepted/Rejected/Offen), Kernaussage in 1–2 Sätzen.
2. Alle Dateien in `D:\Arbeit\Open Workspace Stack\99_FrameworkVerbesserungen\` lesen (sync-log.md, framework-observations/*, Einzeldateien).
3. Neue Policies lesen, die es im Quell-Framework NICHT gibt: `agent-workflow-chains.md`, `git-delegation-policy.md`, `improvement-backlog.md`, `server-operations-policy.md` (instanziiert), `midpoint-operations-policy.md`.
4. `D:\Arbeit\Open Workspace Stack\.devin\` und `.agents\` durchsehen (Skills, Agents, Workflows — was hat OWS hinzugefügt?).
5. Wichtige divergente Dateien gegen Quell-Pendants diffen (Stichproben): `agent-system/agents/orchestrator/AGENTS.md`, `agent-system/agent-registry.md`, `agent-system/runtime-context.md`, Root-`AGENTS.md`.
6. Klassifiziere jedes Finding: (a) **Sync-Kandidat generisch** (Framework-Verbesserung, ins Quell-Framework übernehmen), (b) **projektspezifisch** (midPoint, Authentik, Docker-Ops — nicht syncen), (c) **bereits übernommen** (prüfe gegen Quell-Framework-Stand: GCR-001..007 dort existieren, subagent-orchestration-policy, server-operations-policy-template etc.).

## Expected Output

Strukturierter Findings-Report (als Chat-Antwort — M-5a-Fallback, Profil ist read-only):

- Tabelle aller OWS-GCRs mit Status + Klassifikation (a/b/c)
- Liste der Sync-Kandidaten mit: was genau, welche Quell-Datei betroffen, Priorität
- Liste der explizit projektspezifischen Artefakte (zur Dokumentation, damit sie im Brownfield-Onboarding nicht mitkopiert werden)
- Auffälligkeiten: Prozess-Verstöße, Inkonsistenzen, offene GCRs in OWS

## Related Files

- D:\Arbeit\Open Workspace Stack\agent-system\governance-change-requests\
- D:\Arbeit\Open Workspace Stack\99_FrameworkVerbesserungen\
- D:\Arbeit\Open Workspace Stack\agent-system\ (neue Policies)
- D:\Arbeit\KI-Agenten-Framework\agent-system\ (Quell-Stand zum Vergleich)

## Affected Files

Keine — reine Lese-Analyse.

## Knowledge Routing

agent-system

## Source / Evidence

- OWS .framework-source.md: Framework-Version v1.0, Onboarding 2026-07-12 greenfield
- Session-Status: T-SYNC-001 Sync-back-Triage hat 14 OWS-GCRs + 5 Beobachtungen bereits bewertet (7× adopt, 2× adapt, 3× adapt-als-Template) — neuere GCRs (018–032) sind unbewertet

## Assumptions

- OWS-Branch `chore/framework-update-v1.0` ist der aktuelle relevante Stand

## Open Questions

- Welche OWS-GCRs nach 017 wurden bereits entschieden vs. sind noch offen?

## Risks

- Umfang: 31 GCRs — bei Zeitdruck priorisieren: GCR-018 bis GCR-032 + neue Policies + framework-observations; GCR-001–017 grob (T-SYNC-001-Triage existiert teilweise)

## Recommended Next Step

Findings-Report als Chat-Antwort liefern; Orchestrator leitet daraus den Verbesserungs-Report für den Menschen ab.
