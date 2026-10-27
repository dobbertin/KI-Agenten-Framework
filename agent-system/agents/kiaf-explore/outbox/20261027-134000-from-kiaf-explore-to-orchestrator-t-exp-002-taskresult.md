# Agent Message: TaskResult — T-EXP-002 Framework-Repo-Audit

## Metadata

- Message ID: 20261027-134000-from-kiaf-explore-to-orchestrator-t-exp-002-taskresult
- Conversation ID:
- Task ID: T-EXP-002
- Message Type: TaskResult
- Source Agent: kiaf-explore
- Target Agent: Orchestrator Agent
- Created: 2026-10-27 13:40
- Priority: high
- Status: done
- Human Approval Required: yes (Löschungen/Struktur-Entscheide)
- Source Outbox Path: agent-system/agents/kiaf-explore/outbox/
- Target Inbox Path: agent-system/agents/orchestrator/inbox/
- Related Message ID: 20261027-131100-from-orchestrator-to-kiaf-explore-t-exp-002-framework-repo-audit
- Delivery Note: M-5a-Fallback — Subagent lieferte Chat-Report, Orchestrator legte Zwei-Kopien orchestriert ab

## Context

Repo-Audit des Quell-Frameworks für Cleanup vor Brownfield-Onboarding. Reine Lese-Analyse, nichts geändert.

## Ergebnis / Findings

### Inventar (kompakt)

```
KI-Agenten-Framework/
├─ AGENTS.md / README.md (teils veraltet) / .gitignore / .gitattributes
├─ KI-Agenten-Framework.code-workspace (untracked, referenziert Sibling OWS)
├─ .agents/agents/ + .devin/agents/  8 kiaf-Profile (Mirror-Paare; kiaf-explore-Paar stichproben-verifiziert identisch; alle 8 MD5-identisch lt. session-status 2026-10-25)
│    └─ KEINE skills/workflows unter .devin/ (by design: .windsurf = Standard)
├─ .windsurf/  workflows/ 25 + skills/ 6 (agent-message-routing, architect-research, github-hygiene, governance-review, preflight-safety, wiki-maintenance)
├─ agent-system/
│  ├─ AGENTS.md + 26 weitere Top-Level-.md (Policies, Checklisten, Templates, Registry)
│  ├─ agents/ 19 Rollen, je AGENTS.md + README.md (update/ hat KEIN README — Inkonsistenz) + inbox/outbox/archive
│  ├─ governance-change-requests/ README + 7 GCRs (001–007)
│  ├─ handoffs/ NUR README.md — beschriebene inbox/outbox/archive existieren nicht, keine Referenz im Repo
│  └─ workflows/ README + 5 wiki-*.md — Duplikate der .windsurf-Pendants, Drift eingetreten (z.B. wiki-ingest: .windsurf-Version hat zusätzliche Schreibhoheit-Sektion)
├─ docs/ 11 Root-Dateien + agents/ (4) + process-map-agents.mmd
├─ framework-updates/ README + update-v1.0.md (aktiv)
├─ scripts/ validate-framework.ps1 (9 Checks, read-only)
└─ 99_FrameworkVerbesserungen/ sync-log.md + framework-observations/001+002 (002 untracked)
```

Verbotene Ordner sauber: kein `_archive/`, `project-wiki/`, `domain-wiki/`, `agent-knowledge-wiki/` aktiv. `.gitignore` schließt Mailbox-Runtime korrekt aus.

### Cleanup-Kandidaten (Auswahl, Details im Audit)

| Pfad | Befund | Empfehlung | Freigabe |
|---|---|---|---|
| `agent-system/handoffs/` | Tote Struktur, README beschreibt nicht-existente Ordner, keine Referenzen | Löschen/archivieren; `handoff-template.md` bleibt (referenziert) | Ja |
| `agent-system/workflows/` | 5 wiki-*-Duplikate zu `.windsurf/workflows/`, Drift eingetreten; Referenzen nur in update-v1.0-Manifest + observations/002 | Konsolidieren: kanonisch `.windsurf/`; löschen oder Stub-Verweise | Ja — ggf. GCR |
| `KI-Agenten-Framework.code-workspace` | Untracked, persönliche Multi-Root-Config | `*.code-workspace` in `.gitignore` | Nein |
| `docs/current-framework-status.md` | Veraltet: stale Commit-Hash, License+Update Agent fehlen, Zähler falsch (16→19 AGENTS.md, 13→~18 Policies), architect-research fehlt | Aktualisieren | Nein (Doku) |
| `README.md` | "Aktueller Status"/"Nächste Schritte" veraltet, kein Onboarding-Einstieg | Aktualisieren + Install-Verweis | Nein |
| `agent-system/agents/onboarding/AGENTS.md` | Bug: Abfrage-Liste endet bei Punkt 15 — Punkt 16 (Subagent-Modus) fehlt; docs + Workflow haben 16 Punkte | Punkt 16 ergänzen | GCR-pflichtig |
| `agent-system/handoff-prompt-template.md` Z.170 | Stale Plattform-Referenz (P-8) | Plattformneutral | GCR |
| `agent-system/agents/update/` | Kein README.md (alle 18 anderen haben eins) | README ergänzen | Nein |
| `docs/process-map-agents.mmd` | Zeigt nur Multi-Chat, Subagent-First fehlt | Aktualisieren | Nein |
| Trailing Spaces | ≥10 Quell-Dateien (P-5/P-8) → Diff-Noise bei Updates | Whitespace-Cleanup-Commit | Ja (klein) |
| `framework-updates/`, `scripts/`, `99_FrameworkVerbesserungen/`, `docs/agents/`, historische Docs | OK / beabsichtigt | Behalten | — |

### Gap-Analyse Install-Anleitung (onboarding-brownfield.md)

**Steht schon (gut):** 16er-Abfrageliste inkl. Punkt 16 Subagent-Modus; Copy-and-Paste-Modell; Kopierliste + Nicht-kopieren-Liste; Substitutions-Register + Verifizierungs-Grep; `.framework-source.md`; `.gitignore`; Verifikation; Update-Mechanismus-Hinweis.

**Konkrete Lücken:**

1. "`agent-system/` (komplett)" zu grob — schleppt Quell-GCR-Historie (001–007), `handoffs/`, ggf. `workflows/` mit → explizite Ausschlussliste nötig
2. Dangling docs/-Referenzen: kopierte Dateien verweisen auf `docs/onboarding-greenfield.md`, `docs/onboarding-brownfield.md`, `docs/framework-sync.md` — diese 3 sollten mitkopiert werden (agents/update/AGENTS.md Z.28, framework-update-prompt-template.md Z.88, subagent-orchestration-policy.md Z.110, governance/AGENTS.md Z.31, self-improvement-policy.md Z.186)
3. `.gitattributes` fehlt in Kopierliste (EOL-Konventionen gehen verloren)
4. `framework-updates/` nicht explizit in "Nicht kopieren" — für Laien nicht offensichtlich
5. `scripts/validate-framework.ps1` unerwähnt — mitkopieren (RepoRoot-Default substituieren) oder ausschließen
6. onboarding/AGENTS.md ohne Punkt 16 (s.o.)
7. Mailbox-Runtime: naiver Vollcopy nimmt stale .md-Nachrichten/session-status mit → Hinweis "nur .gitkeep"
8. Kein Root-Einstieg: README verweist nicht auf Onboarding-Docs
9. Kleinigkeiten: framework-source-template.md nur dokumentieren (Greenfield hat Inline-Template); .code-workspace-Hinweis

**Bewertung:** Doc taugt als Agenten-Arbeitsanleitung, ist aber keine eigenständige Mensch-Install-Anleitung — Kernlücke: präzise, abarbeitbare Kopierliste mit Ausschlüssen.

### Struktur-Bewertung (project-structure-policy.md)

- `agent-system/` Root: 27 flache .md verletzt ">10 → Unterordner"-Heuristik — Umbau bricht ~50 Referenzen, nur als dedizierter GCR; Empfehlung: aufschieben (Aufwand > Nutzen)
- `handoffs/`, `workflows/` verletzen Selbsterklärung/eine-Verantwortlichkeit
- `99_FrameworkVerbesserungen/` = akzeptierte Konvention

## Related Files

- siehe Audit — alle Pfade oben

## Affected Files

Keine — reine Lese-Analyse.

## Knowledge Routing

agent-system

## Source / Evidence

- Direkte Dateilektüre + MD5-Vergleiche + Grep-Referenz-Checks im Quell-Repo

## Assumptions

- Keine — Befunde durch Dateilektüre belegt; Git-Befunde (committed vs untracked) nicht verifizierbar ohne exec (Subagent-Limit)

## Open Questions

- OQ-a: `docs/onboarding-*.md` + `framework-sync.md` künftig Standard-Kopiergut (Referenz-Fix) oder Verweise quell-absolut formulieren?
- OQ-b: Ziel-Bild `agent-system/workflows/` — löschen oder Stub?
- OQ-c: Flache `agent-system/`-Struktur als dokumentierte Abweichung akzeptieren oder GCR-Umbau?

## Risks

- Löschung `agent-system/workflows/` beeinflusst update-v1.0-Manifest replace-Einträge
- AGENTS.md-/Template-Änderungen sind GCR-pflichtig → Governance-Review nötig vor Umsetzung

## Recommended Next Step

Cleanup-Plan + Install-Gap-Fixes als GCR-Bündel an Governance; danach aktualisierte Kopierliste als Grundlage für Brownfield-Transfer. Validator-Lauf `scripts/validate-framework.ps1` durch Orchestrator/Mensch (Check 8 meldet vermutlich stale Commit-Hash in current-framework-status.md).
