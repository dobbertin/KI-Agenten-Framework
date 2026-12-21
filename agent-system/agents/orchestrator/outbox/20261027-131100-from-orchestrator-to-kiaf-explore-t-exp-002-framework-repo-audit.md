# Agent Message: TaskAssignment — Repo-Struktur-Audit KI-Agenten-Framework für Cleanup

## Metadata

- Message ID: 20261027-131100-from-orchestrator-to-kiaf-explore-t-exp-002-framework-repo-audit
- Conversation ID:
- Task ID: T-EXP-002
- Message Type: TaskAssignment
- Source Agent: Orchestrator Agent
- Target Agent: kiaf-explore
- Created: 2026-10-27 13:11
- Priority: high
- Status: new
- Human Approval Required: no (reine Lese-Analyse)
- Live-Ops-Freigabe: none
- Source Outbox Path: agent-system/agents/orchestrator/outbox/
- Target Inbox Path: agent-system/agents/kiaf-explore/inbox/
- Related Message ID:

## Context

Der Mensch will das Quell-Framework `D:\Arbeit\KI-Agenten-Framework` aufräumen, um es in ein weiteres Projekt per Brownfield-Onboarding zu kopieren. Dafür braucht es: (1) ein Audit des Ist-Zustands (was ist drin, was ist veraltet/redundant/Runtime-Müll), (2) einen Aufräum-Vorschlag, (3) Bewertung ob `docs/onboarding-brownfield.md` als Install-Anleitung taugt bzw. was fehlt.

## Requested Action

Lese-Analyse NUR im Quell-Repo `D:\Arbeit\KI-Agenten-Framework` (nichts ändern):

1. **Vollständiges Inventar**: Verzeichnisbaum bis Tiefe 3 (Dateien auflisten, keine Inhalte nötig außer bei Punkt 2–4).
2. **Cleanup-Kandidaten identifizieren**:
   - `git -C` NICHT nötig — aber prüfe ob Mailbox-Runtime-State (inbox/outbox/archive-Inhalte jenseits von .gitkeep) im Repo liegt und ob `.gitignore` sie ausschließt (lies `.gitignore`).
   - `agent-system/handoffs/` und `agent-system/workflows/` — Inhalt? Obsolet?
   - `framework-updates/` — Inhalt, noch relevant?
   - `scripts/` — was drin, funktionsfähig, dokumentiert?
   - `docs/` — alle Dateien auflisten + 1-Zeilen-Zweck; veraltete Docs erkennen (z.B. architecture.md vs. aktuellem Stand, current-framework-status.md Aktualität).
   - `.windsurf/` vs `.devin/` — Welche Workflows/Skills existieren wo; `.agents/` Mirror-Struktur.
   - Root: `README.md` Qualität lesen, `KI-Agenten-Framework.code-workspace` (uncommitted!) — gehört das ins Repo?
   - `_archive/` vorhanden? Wiki-Ordner (verboten: project-wiki, domain-wiki, agent-knowledge-wiki) aktiv?
   - `99_FrameworkVerbesserungen/` Inhalt.
   - `agent-system/agents/*/` — welche Mailboxen enthalten committed Nachrichten-Dateien (Stichprobe)?
3. **Onboarding-Bereitschaft prüfen**: `docs/onboarding-brownfield.md`, `docs/onboarding-greenfield.md`, `docs/framework-sync.md` lesen + `agent-system/agents/onboarding/AGENTS.md` — was fehlt für eine eigenständige „INSTALL/Anleitung", die ein Mensch ohne Framework-Kenntnis befolgen kann? Liste konkrete Lücken (z.B. Datei-Kopierliste, Pfad-Substitutionen, .framework-source.md-Anlage, Opt-out-Abfrage Subagent-Modus).
4. **Struktur-Bewertung**: Verstöße gegen `agent-system/project-structure-policy.md` erkennen; Vorschlag Zielstruktur.

## Expected Output

Strukturierter Audit-Report (Chat-Antwort — M-5a-Fallback):

- Inventar-Verzeichnisbaum (kompakt)
- Tabelle Cleanup-Kandidaten: Pfad | Befund | Empfehlung (löschen/archivieren/behalten/aktualisieren) | Freigabe nötig?
- Gap-Analyse Install-Anleitung: was steht schon in onboarding-brownfield.md, was fehlt konkret für einen Brownfield-Kopier-Ablauf
- Vorschlag Ziel-Verzeichnisstruktur des aufgeräumten Repos

## Related Files

- D:\Arbeit\KI-Agenten-Framework\ (gesamtes Repo)
- agent-system/project-structure-policy.md
- docs/onboarding-brownfield.md, docs/onboarding-greenfield.md, docs/framework-sync.md

## Affected Files

Keine — reine Lese-Analyse.

## Knowledge Routing

agent-system

## Source / Evidence

- Root-Listing bereits bekannt: .agents, .devin, .windsurf, 99_FrameworkVerbesserungen, agent-system, docs, framework-updates, scripts + AGENTS.md, README.md, code-workspace (untracked), .gitignore, .gitattributes
- Git-Status: 1 modified (sync-log), 2 untracked (framework-observations/002, code-workspace)

## Assumptions

- Runtime-State (Mailboxen) sollte nicht committed sein — verifizieren

## Open Questions

- Ist `KI-Agenten-Framework.code-workspace` gewollt im Repo?
- Enthält `framework-updates/` noch aktive Pakete?

## Risks

- Viele Dateien — Inventar kompakt halten, Inhaltstiefe nur bei Cleanup-relevanten Dateien

## Recommended Next Step

Audit-Report als Chat-Antwort; Orchestrator leitet Cleanup-Plan + Install-Guide-Bedarfsliste für den Menschen ab.
