# Git Delegation Policy

> **Geltung: Opt-in — im Quell-Framework NICHT aktiv.** Aktivierung pro Projekt per GCR/Mensch-Entscheid oder pro TaskAssignment via `Git-Freigabe:`-Feld. Bis dahin gelten alle Git-Schreibaktionen als freigabepflichtig.

## Zweck

Stehende Delegation von `git commit` + `git push` auf Arbeits-Branches an den Orchestrator und — per TaskAssignment-Vermerk — an Chat-Fachagenten.

Rechtsgrundlage: GCR-2026-10-27-008 (Accepted adapt 2026-10-27; adaptiert aus OWS-Live-Betrieb). Änderungen an dieser Datei sind GCR-pflichtig.

## Begriffstrennung (normativ)

- **GitHub-Schreibaktion** = GitHub-API-/Plattform-Aktionen: PRs, Reviews, Merges, Issues, Releases, Branch-Protection, Repo-Settings → **weiterhin explizite Mensch-Freigabe** (kein Delegations-Objekt).
- **Git-Operation** = `git commit` / `git push` auf Arbeits-Branches → **delegierbar** unter diesem Regime.

## Erlaubt autonom (nur bei aktivem Regime)

Unter den Bedingungen unten:

- `git commit` auf Arbeits-Branches (`feat/*`, `chore/*`, `fix/*`, `docs/*` etc.)
- `git push` dieser Commits nach `origin` auf denselben Arbeits-Branch

## Niemals autonom (weiterhin explizite Mensch-Freigabe)

- Direkte Commits/Pushes auf `main`
- Secrets/`.env`-Inhalte committen; verbotene Ordner (`project-wiki`, `domain-wiki`, `agent-knowledge-wiki`)
- History-Rewrite: `--amend` auf gepushte Commits, `rebase` publizierter Historie, `push --force`, `push --force-with-lease`
- Branch-Löschung und Tag-Erstellung (generell, nicht nur Release-Ebene)
- ADR-Status-Übergänge (Dokumenten-Freigabe ≠ Commit — bleibt Mensch-Entscheid)
- Merge von Feature-Branches
- GitHub-Schreibaktionen (siehe Begriffstrennung)
- Destruktive Nicht-Commit-Ops (`git clean -fd`, `git checkout`/`restore` auf Arbeitsdateien): außerhalb des Delegations-Scope — bestehende Freigabe-Regeln gelten

## Scope

- **Gilt für**: Orchestrator stehend (sobald Regime aktiv); Chat-Fachagenten nur via TaskAssignment mit explizitem Delegations-Vermerk `Git-Freigabe: commit+push (Arbeitsbranch <name>)` (Pflichtfeld bei delegiertem Git-Scope, `agent-system/message-template.md` — Analogon `Live-Ops-Freigabe`).
- **Gilt nicht für**: `run_subagent`-Subagenten — zustandslose Worker; Git-Schreib bleibt zentral beim Orchestrator/Parent (`agent-system/subagent-orchestration-policy.md` §Grenzen der Subagenten). Dieser Ausschluss gilt unabhängig vom Aktivierungsstatus als dauerhafte Restriktion.
- Ohne `Git-Freigabe:`-Vermerk gilt für Fachagenten die bisherige Freigabe-Pflicht unverändert.

## Bedingungen (Pflicht je delegierter Aktion)

1. **Preflight**: `git -C "<repo>" rev-parse --show-toplevel`, `branch --show-current`, `status --short`, `diff --check` — Ziel muss das Projekt-Repository auf dem erwarteten Arbeits-Branch sein; verbotene Dateimuster prüfen.
2. **Secret-Scan**: `git diff --cached`-Scan auf `.env*`, Key-Material und Token-Muster — Pflicht vor jedem Commit.
3. **Commit-Konventionen**: conventional-style mit Task-ID-Bezug.
4. **Nachweis**: jede delegierte Git-Aktion nachweisbar dokumentieren — Orchestrator im `session-status.md`; Fachagenten im TaskResult (Commit-Hashes), Übernahme in den session-status durch den Orchestrator.
5. **Widerruf**: jederzeit per Mensch-Ansage, wirksam sofort.

## Workflow-Chains

`[Mensch: Commit]`-Glieder in `agent-system/agent-workflow-chains.md` bleiben echte Freigabe-Punkte und sind als Audit-Anker markiert — sie werden nicht gestrichen. Erst unter aktivem Delegations-Regime ist der ehemalige Freigabe-Punkt im delegierten Scope durch die Bedingungen oben ersetzt.

## Änderungshistorie

- 2026-10-27: Datei angelegt, dormant (IMPL GCR-2026-10-27-008 via T-IMPL-001).
