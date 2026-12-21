# Agent Preflight Checklist

## Purpose

This checklist must be used before non-trivial file, Git, GitHub, or Wiki operations.

It prevents agents from working in the wrong directory or repository.

## General Preflight

Before acting, agents must:

1. Read `agent-system/runtime-context.md`.
2. Identify the intended operation type:
   - product repository change
   - Git operation
   - GitHub operation
   - Obsidian wiki operation
   - documentation update
   - workflow update
3. Verify the correct target path.
4. Verify forbidden paths are not used.
5. Stop if the target is unclear.

## File Operation Preflight

For project repository changes:

- target path must be inside the project repository
- active wiki folders must not be recreated
- `_archive/` must not be modified unless explicitly requested
- backups must be created before replacing files
- bei Änderung an `.agents/agents/`, `.devin/agents/` oder `.zcode/agents/`: 3-Wege-Drift-Check ausführen (`scripts/agent-system/sync-profiles.sh --check` — `.agents`↔`.devin` byte-identisch, `.zcode` fachlich synchron: gleicher Profil-Satz + Einheits-Pin; dokumentierte Harness-Abweichungen bleiben whitelisted, `agent-system/subagent-orchestration-policy.md`)
- bei Mechanik-Touch (Mailbox/Decision-Log/session-status/Profile): `bash scripts/agent-system/lint-agent-system.sh` ausführen bzw. wissen lassen

## Git Operation Preflight

For all Git commands:

- never rely on current terminal directory
- always use:

`git -C "D:\Arbeit\KI-Agenten-Framework" ...`

Before Git write actions, verify:

- `rev-parse --show-toplevel` 
- `branch --show-current` 
- `status --short` 
- staged files
- forbidden file patterns
- **Secret-Scan**: `git diff --cached` auf `.env*`, Key-Material und Token-Muster — Pflicht vor jedem Commit (auch delegiertem)

Forbidden Git targets:

- parent repository
- Obsidian wiki
- unrelated sibling projects

Delegations-Regime (GCR-2026-10-27-027): `git commit`/`git push` auf Arbeits-Branches ist unter `agent-system/git-delegation-policy.md` delegierbar (Orchestrator stehend; Chat-Fachagenten per `Git-Freigabe:`-Vermerk im TaskAssignment). `main`, Tags, Force-Push (`--force`/`--force-with-lease`), History-Rewrite und destruktive Ops bleiben freigabe-pflichtig.

## GitHub Operation Preflight

„GitHub-Schreibaktion" = API-/Plattform-Aktionen (PRs, Reviews, Merges, Issues, Releases, Branch-Protection, Repo-Settings). `git commit`/`git push` auf Arbeits-Branches ist **keine** GitHub-Schreibaktion, sondern eine Git-Operation unter `agent-system/git-delegation-policy.md` (Begriffstrennung, GCR-2026-10-27-027).

Before GitHub write actions, verify:

- GitHub owner
- repository name
- repository visibility
- remote URL
- branch
- user approval

GitHub write actions require explicit human approval.

## Obsidian Wiki Operation Preflight

For wiki operations:

- target path must be inside:
  `D:\Dokumente\Obsidian\KI-Agenten-Framework` 

- do not modify files inside `raw/` 
- update `wiki/index.md` when needed
- update `wiki/log.md` when needed
- mark assumptions clearly
- preserve source references

## Live-Ops Preflight

- Live-Ops geplant? → Ops-Klasse + `Live-Ops-Freigabe`-Feld im TaskAssignment prüfen; die projektseitig instanziierte Kommando-Whitelist einhalten — nicht-gelistetes Kommando oder fehlende Instanziierung → Task `blocked`.
- **Kanal-Vorprüfung vor jedem Spawn mit Live-Ops-Bezug** (GCR-2026-12-02-083 B1, adaptiert): der Orchestrator prüft vor dem Spawn (a) Profil-Befugnis für die Ops-Klasse, (b) Harness-Kompatibilität des Kanals (nicht jeder Harness hat Ops-Zugang — dokumentierte Harness-Abweichungen prüfen), (c) Modus-Pflicht (Live-Ops-Tasks laufen foreground `fg`, niemals background) — nicht erfüllt → anderer Spawn-Weg oder `blocked`.

## Stop Conditions

Stop and ask the human if:

- target path is unclear
- Git top-level is not the project repository
- parent repository is detected as target
- forbidden folders are active
- secrets may be involved
- GitHub write action is needed without approval
- rule or workflow change is needed without Governance Change Request

## Agent Awareness Preflight

Before non-trivial tasks, agents must identify whether the task belongs to another specialist agent.

Use:

`agent-system/agent-registry.md` 

## Agent Communication Awareness

Before finishing a task, agents must check whether another agent needs a message.

## Knowledge Preservation Awareness

Before and after non-trivial tasks, agents must consider whether the task may create durable knowledge.

If yes, the agent must plan for routing, handoff, or `/wiki-ingest`.

## Self-Improvement Check

After completing preflight and the task, agents must evaluate whether the task revealed a framework improvement.

Use:

`agent-system/self-improvement-policy.md` 

## Final Rule

No state-changing operation may run before preflight is complete.
