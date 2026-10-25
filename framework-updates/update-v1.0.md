# Framework-Update v1.0

- Quell-Stand: Commit `79800c5` `D:\Arbeit\KI-Agenten-Framework`, 2026-10-25 (GCR-002–006-Umsetzungswelle)
- Ziel-Version: v1.0 (erstes versioniertes Paket — Baseline für künftige Sprünge)
- Erzeugt: 2026-10-25 durch Orchestrator (Owner-Rolle: Update Agent)
- GCR-Referenzen: GCR-2026-10-25-002, -003, -004, -005, -006 + T-SYNC-001-Pakete A–F (bereits committed)
- Pilot-Ziel: Open Workspace Stack (`D:\Arbeit\Open Workspace Stack`)

## Kumulatives Changelog

### v1.0

- **T-SYNC-001 (bereits committed, bis `a1d5a3a`)**: Orchestrator-Kern (Session-Handoff, Delivery-Check, Entscheidungs-Briefing), Governance-Hygiene (GCR-Ablage-Regel, Vorbereiten-vs-Umsetzen), Pfad-Substitutions-Register, License Agent, `architect-research`-Skill, `server-operations-policy-template.md`.
- **GCR-002 (Accepted adopt)**: Messaging-Kanonik — TaskAssignment/TaskResult kanonisch (TaskRequest = deprecated Alias), Verifikations-Doppelregel (Source-Agent + Orchestrator), optionales `## Ergebnis / Findings`-Feld im message-template, `agents/github/README.md`.
- **GCR-003 (Accepted adapt)**: Subagent-Orchestrierung eingeführt — neue `subagent-orchestration-policy.md`, Profile `.agents/`+`.devin/` (Drift-Check-Pflicht), `kiaf-explore`-Agent + Mailbox, `model-whitelist.md`.
- **GCR-004 (Accepted adapt)**: Verifikations-Spawn-Ausnahme im kiaf-explore-Profil + Muster-Klausel in der Policy.
- **GCR-005 (Accepted adapt)**: Subagent-First als Devin-Default + Mailbox-Parität (Inbox-First-Ablauf: TaskAssignment vor Spawn in Ziel-Inbox, minimaler Spawn-Prompt, Orchestrator-Archivierung), Fallback-Katalog (5 Fälle inkl. Tool-Gap), Migrationsmodell für Chat-Agenten (Teil C).
- **GCR-006 (Accepted adapt)**: Framework-Update-Mechanismus — Update Agent (`agents/update/`), `framework-update-prompt-template.md`, `framework-updates/`, Trigger-Prompt-Modell, Vier-Klassen-Manifest, Zwei-Seiten-Log.

## Versions-Prüfung (erster Ablaufschritt)

Ist-Version aus `.framework-source.md` im Zielprojekt lesen. OWS wurde bei Quell-Stand `316876a` onboardet (vor Versionierung) — dieses Paket ist die v1.0-Baseline und deckt alle Änderungen seit Onboarding ab. Kein Zwischenpaket nötig.

## Vorbedingungen (vor Start prüfen)

- **Working Tree des Zielprojekts sauber** — unverbundene Änderungen vorher committen oder stashen. Andernfalls ist das Rollback verschmutzt (Update-Änderungen mischen sich mit Fremd-Diffs).
- **Empfohlen: dedizierter Branch** — z.B. `chore/framework-update-v1.0`. Rollback dann = Branch löschen. Passt zum OWS-Branch-Modell (`feat/T-NNN`).
- **Bootstrap**: `agent-system/agents/update/` muss im Zielprojekt existieren (liegt bereits vor — uncommitted, wird Teil des Update-Commits).
- **Devin ≥ v3000.11.1** falls Subagent-Modus-Opt-in erwogen wird.

## Modi

- **Normal** (Default): Manifest wird angewendet — alle Änderungen bleiben uncommitted, Review via `git diff`.
- **Dry-Run** (per Trigger/TaskAssignment aktivierbar): Update Agent erzeugt **nur einen Änderungs-Report** — geplante Aktion je Manifest-Eintrag + Ist-Stand-Diff-Ergebnisse + Konfliktliste — **ohne eine einzige Datei zu schreiben**. Report als TaskResult an Orchestrator-Inbox; Mensch entscheidet danach über den echten Lauf.

## Verifikation (nach Anwendung, vor Commit-Freigabe)

Der Update Agent führt aus und dokumentiert im TaskResult:

1. **Datei-Listing**: alle add-/replace-Ziele existieren; `.gitkeep`-Mailboxen vollständig
2. **Substitutions-Grep**: keine Quell-Referenzen (`D:\Arbeit\KI-Agenten-Framework`, `Obsidian\KI-Agenten-Framework`, `.windsurf/`) in geänderten Dateien außerhalb der Whitelist
3. **Stichproben-Diff**: 3–5 merge-Dateien — Projekt-Inhalte nachweislich erhalten
4. **Konfliktliste**: divergente replace-/merge-Ziele mit Entscheidung

## Rollback

- **Uncommitted** (Normalfall): `git restore <betroffene Pfade>` + `git clean -fd <add-Pfade>` — oder Branch löschen bei dediziertem Branch
- **Committed** (sollte nicht vorkommen — Commit-Freigabe liegt beim Menschen): `git revert <commit>` bzw. Branch-Reset
- Bootstrap-Dateien (`agents/update/`) sind harmlos und dürfen bleiben

## Datei-Manifest (Target-State)

### Klasse `add` (neu im Ziel anlegen)

| Quell-Pfad | Ziel-Pfad | Klasse | Anmerkung |
|---|---|---|---|
| `agent-system/framework-update-prompt-template.md` | `agent-system/framework-update-prompt-template.md` | add | Update-Mechanismus |
| `agent-system/server-operations-policy-template.md` | `agent-system/server-operations-policy-template.md` | add | Template — OWS-Instanz `server-operations-policy.md` bleibt preserve |
| `agent-system/agents/github/README.md` | `agent-system/agents/github/README.md` | add | GCR-002 B-4 |
| `agent-system/agents/update/AGENTS.md` | `agent-system/agents/update/AGENTS.md` | add | Update Agent — substitutions-aware (Pfad-Verweise prüfen) |
| `agent-system/agents/update/inbox/.gitkeep` | `agent-system/agents/update/inbox/.gitkeep` | add | Mailbox |
| `agent-system/agents/update/outbox/.gitkeep` | `agent-system/agents/update/outbox/.gitkeep` | add | Mailbox |
| `agent-system/agents/update/archive/.gitkeep` | `agent-system/agents/update/archive/.gitkeep` | add | Mailbox |
| `99_FrameworkVerbesserungen/framework-observations/001-orchestrator-inbox-archivierung.md` | `99_FrameworkVerbesserungen/framework-observations/001-orchestrator-inbox-archivierung.md` | add | Framework-Beobachtung (Quelle) |

### Klasse `replace` (nur bei unverändertem Ziel — Ist-Stand-Diff Pflicht je Datei)

| Quell-Pfad | Ziel-Pfad | Klasse | Anmerkung |
|---|---|---|---|
| `agent-system/agent-communication-policy.md` | `agent-system/agent-communication-policy.md` | replace | Kanonik + Inbox-First-Absatz |
| `agent-system/agent-registry.md` | `agent-system/agent-registry.md` | replace | +Update Agent, +License/kiaf-explore-Einträge |
| `agent-system/completion-checklist.md` | `agent-system/completion-checklist.md` | replace | Spawn-Log-Checklisten-Item |
| `agent-system/handoff-prompt-template.md` | `agent-system/handoff-prompt-template.md` | replace | Session-Handoff-Regel, Live-Ops-Feld, Subagent-Ableitung |
| `agent-system/knowledge-preservation-policy.md` | `agent-system/knowledge-preservation-policy.md` | replace | Substitution Wiki-Pfad beachten |
| `agent-system/message-template.md` | `agent-system/message-template.md` | replace | Findings-Feld, TaskAssignment-Kanonik |
| `agent-system/research-and-escalation-policy.md` | `agent-system/research-and-escalation-policy.md` | replace | — |
| `agent-system/self-improvement-policy.md` | `agent-system/self-improvement-policy.md` | replace | GCR-Ablage-Regel |
| `agent-system/session-continuity-policy.md` | `agent-system/session-continuity-policy.md` | replace | Spawn-Log-Referenz, Session-Start-Archivierung |
| `agent-system/governance-change-requests/README.md` | `agent-system/governance-change-requests/README.md` | replace | GCR-Ablage-Regel (strukturelle Datei, keine GCR) |
| `agent-system/workflows/wiki-ingest.md` | `agent-system/workflows/wiki-ingest.md` | replace | — |
| `agent-system/workflows/wiki-lint.md` | `agent-system/workflows/wiki-lint.md` | replace | — |
| `agent-system/workflows/wiki-query.md` | `agent-system/workflows/wiki-query.md` | replace | — |
| `agent-system/workflows/wiki-routing-review.md` | `agent-system/workflows/wiki-routing-review.md` | replace | — |
| `agent-system/workflows/wiki-update-from-decision.md` | `agent-system/workflows/wiki-update-from-decision.md` | replace | — |
| `docs/platform-compatibility.md` | `docs/platform-compatibility.md` | replace | Subagent-Abschnitt nur bei Opt-in vollständig — bei Opt-out Abschnitt als „nicht aktiv" markieren |
| `.windsurf/skills/agent-message-routing/delivery-model.md` | `.devin/skills/agent-message-routing/delivery-model.md` | replace | Plattform-Substitution `.windsurf/`→`.devin/` |
| `.windsurf/skills/architect-research/SKILL.md` | `.devin/skills/architect-research/SKILL.md` | replace | — |
| `.windsurf/skills/architect-research/options-comparison-template.md` | `.devin/skills/architect-research/options-comparison-template.md` | replace | — |
| `.windsurf/skills/architect-research/security-analysis-template.md` | `.devin/skills/architect-research/security-analysis-template.md` | replace | — |
| `.windsurf/skills/architect-research/source-documentation-template.md` | `.devin/skills/architect-research/source-documentation-template.md` | replace | — |
| `.windsurf/skills/wiki-maintenance/SKILL.md` | `.devin/skills/wiki-maintenance/SKILL.md` | replace | Wiki-Pfad-Substitution beachten |
| `.windsurf/workflows/agent-preflight.md` | `.devin/workflows/agent-preflight.md` | replace | — |
| `.windsurf/workflows/github-repo-audit.md` | `.devin/workflows/github-repo-audit.md` | replace | — |
| `.windsurf/workflows/project-onboarding.md` | `.devin/workflows/project-onboarding.md` | replace | Punkt 16 Subagent-Modus-Abfrage |
| `.windsurf/workflows/wiki-ingest.md` | `.devin/workflows/wiki-ingest.md` | replace | — |
| `.windsurf/workflows/wiki-lint.md` | `.devin/workflows/wiki-lint.md` | replace | — |
| `.windsurf/workflows/wiki-query.md` | `.devin/workflows/wiki-query.md` | replace | — |
| `.windsurf/workflows/wiki-routing-review.md` | `.devin/workflows/wiki-routing-review.md` | replace | — |
| `.windsurf/workflows/wiki-update-from-decision.md` | `.devin/workflows/wiki-update-from-decision.md` | replace | — |

### Klasse `merge` (substitutions-aware — Projekt-Inhalte erhalten)

| Quell-Pfad | Ziel-Pfad | Klasse | Anmerkung |
|---|---|---|---|
| `AGENTS.md` | `AGENTS.md` | merge | Projekt-Teile schonen (Projektname, project-map-Verweis, Build/Test/Lint-Commands, OWS-Regeln); Subagent-Passagen nur bei Opt-in |
| `agent-system/AGENTS.md` | `agent-system/AGENTS.md` | merge | Wiki-Pfad-Substitution |
| `agent-system/runtime-context.md` | `agent-system/runtime-context.md` | merge | Projekt-Pfade sind preserve — nur Struktur-Änderungen |
| `agent-system/preflight-checklist.md` | `agent-system/preflight-checklist.md` | merge | `git -C`-Pfad bleibt OWS-Pfad; Drift-Check-Item übernehmen |
| `agent-system/obsidian-write-policy.md` | `agent-system/obsidian-write-policy.md` | merge | Wiki-Pfad-Substitution |
| `agent-system/agents/architect/AGENTS.md` | `agent-system/agents/architect/AGENTS.md` | merge | Projekt-Substitution; OWS-Projekt-Details erhalten |
| `agent-system/agents/backend/AGENTS.md` | `agent-system/agents/backend/AGENTS.md` | merge | — |
| `agent-system/agents/code-reviewer/AGENTS.md` | `agent-system/agents/code-reviewer/AGENTS.md` | merge | — |
| `agent-system/agents/database/AGENTS.md` | `agent-system/agents/database/AGENTS.md` | merge | — |
| `agent-system/agents/devops/AGENTS.md` | `agent-system/agents/devops/AGENTS.md` | merge | OWS-Ops-/Server-Bezüge erhalten — Konflikt → eskalieren |
| `agent-system/agents/documentation/AGENTS.md` | `agent-system/agents/documentation/AGENTS.md` | merge | — |
| `agent-system/agents/dsgvo/AGENTS.md` | `agent-system/agents/dsgvo/AGENTS.md` | merge | — |
| `agent-system/agents/frontend/AGENTS.md` | `agent-system/agents/frontend/AGENTS.md` | merge | — |
| `agent-system/agents/governance/AGENTS.md` | `agent-system/agents/governance/AGENTS.md` | merge | OWS-eigene Governance-Erweiterungen erhalten |
| `agent-system/agents/knowledge/AGENTS.md` | `agent-system/agents/knowledge/AGENTS.md` | merge | Wiki-Pfad-Substitution |
| `agent-system/agents/license/AGENTS.md` | `agent-system/agents/license/AGENTS.md` | merge | — |
| `agent-system/agents/onboarding/AGENTS.md` | `agent-system/agents/onboarding/AGENTS.md` | merge | Punkt 16 Subagent-Abfrage, Update-Hinweis |
| `agent-system/agents/orchestrator/AGENTS.md` | `agent-system/agents/orchestrator/AGENTS.md` | merge | OWS-Komprimierungs-Pattern (T-SYNC-001) erhalten; Subagent-Passagen nur bei Opt-in; Budget ≤180 |
| `agent-system/agents/reviewer/AGENTS.md` | `agent-system/agents/reviewer/AGENTS.md` | merge | — |
| `agent-system/agents/security/AGENTS.md` | `agent-system/agents/security/AGENTS.md` | merge | OWS-Security-Bezüge erhalten |
| `agent-system/agents/test/AGENTS.md` | `agent-system/agents/test/AGENTS.md` | merge | — |
| `agent-system/agents/github/AGENTS.md` | `agent-system/agents/github/AGENTS.md` | merge | — |

### Klasse `preserve` (nie anfassen — dokumentiert zur Vollständigkeit)

| Pfad | Grund |
|---|---|
| `agent-system/runtime-context.md` Projekt-Pfade | OWS-Pfade (merge-Regel oben) |
| `agent-system/server-operations-policy.md` | OWS-instantiierte Policy |
| `agent-system/agents/*/inbox|outbox|archive/**` | Mailbox-Runtime |
| `agent-system/agents/orchestrator/session-status.md` | Projekt-Laufzeit |
| `agent-system/governance-change-requests/*.md` | OWS-eigene GCRs (001–016) — Nie-Liste B-6-2 |
| `99_FrameworkVerbesserungen/**` (außer add-Eintrag) | Projekt-Log; sync-log nur angehängt |
| `.devin/skills/ows-authentik/**` | Projekt-Skill |
| `.devin/skills/architect-research/AGENTS-md-vorschlag.md` | Projekt-Zusatzdatei |
| `docs/**` (außer `platform-compatibility.md`) | Projekt-Doku — Nie-Liste B-6-2 |
| `.framework-source.md` | kein Overwrite — nur `Framework-Version` nach Lauf setzen |
| `framework-updates/` | kanonisch im Quell-Repo — wird nicht ins Projekt kopiert |

## Nie-Liste (B-6-2)

Nie im Manifest, nie ändern: Quell-`agent-system/governance-change-requests/`, Mailbox-Runtime, `agent-system/agents/orchestrator/session-status.md`, Projekt-`docs/` (außer explizit gelistet: `docs/platform-compatibility.md`), projekt-instantiierte Policies (z.B. `server-operations-policy.md`), `.framework-source.md` (kein Overwrite).

## Preservation-Regeln

- `runtime-context.md`: OWS-Pfade bleiben
- Root-`AGENTS.md`: Projektname, `docs/project-map.md`-Verweis, Build/Test/Lint-Commands, OWS-spezifische Regeln (Ops-Klassen, Security-Abschnitt) bleiben
- OWS-GCRs und `framework-observations/` bleiben unangetastet
- OWS-Agent-AGENTS.md: projekt-spezifische Abschnitte (Ops, Server, Security) bleiben — Konflikt → Orchestrator/Mensch entscheidet

## Substitutions-Regeln

Per Verweis auf das Substitutions-Register `docs/onboarding-greenfield.md` Schritt 3 (B-6-5). Konkret für OWS:

- Repo-Pfad: `D:\Arbeit\KI-Agenten-Framework` → `D:\Arbeit\Open Workspace Stack`
- Wiki-Pfad: `D:\Dokumente\Obsidian\KI-Agenten-Framework` → `D:\Dokumente\Obsidian\Open-Workspace-Stack`
- Identitätszeile: `des KI-Agenten-Frameworks` → `des Open Workspace Stack` (Kontext prüfen)
- GitHub-URL: `github.com/dobbertin/KI-Agenten-Framework` → OWS-Remote
- Plattform-Verzeichnis: `.windsurf/` → `.devin/` (OWS nutzt `.devin/`)

## Opt-in-Briefing (B-6-6) — Subagent-Modus

**Frage**: Soll OWS den Subagent-Modus aktivieren (Devin, `run_subagent`, Subagent-First mit Inbox-First)?

**Kontext**: GCR-003/004/005 führen Subagent-Orchestrierung ein. OWS-Root-AGENTS.md deklariert aktuell „Multi-Chat-Workflow verpflichtend" — Opt-in für Bestandsprojekte (A-5).

**Optionen + Auswirkungen**:
- **Opt-in**: Orchestrator aktiviert `kiaf-`-Profile per `run_subagent` (kein Extra-Chat-Fenster); Inbox-First-Mailbox-Parität; Multi-Chat bleibt Fallback. Erfordert Devin ≥ v3000.11.1.
- **Opt-out/Nicht-Entscheiden**: Multi-Chat bleibt einziger Weg; die unten gelisteten Dateien werden nicht angewendet bzw. Subagent-Passagen in merge-Dateien weggelassen.

**Empfehlung**: Opt-in — OWS läuft in Devin Desktop, PoC verifiziert (K1–K8); Hauptreibungspunkt (Fenster-Overhead) entfällt.

**Bei Opt-in anzuwendende Dateien** (Klasse `add`, nur nach Opt-in-Freigabe):

| Quell-Pfad | Ziel-Pfad | Anmerkung |
|---|---|---|
| `agent-system/subagent-orchestration-policy.md` | `agent-system/subagent-orchestration-policy.md` | Policy |
| `agent-system/model-whitelist.md` | `agent-system/model-whitelist.md` | Whitelist-Regime |
| `.agents/agents/kiaf-explore.md` | `.agents/agents/kiaf-explore.md` | Profil kanonisch |
| `.devin/agents/kiaf-explore.md` | `.devin/agents/kiaf-explore.md` | Profil Mirror — Drift-Check |
| `agent-system/agents/kiaf-explore/AGENTS.md` | `agent-system/agents/kiaf-explore/AGENTS.md` | Agent-Einordnung |
| `agent-system/agents/kiaf-explore/README.md` | `agent-system/agents/kiaf-explore/README.md` | — |
| `agent-system/agents/kiaf-explore/{inbox,outbox,archive}/.gitkeep` | gleiche Pfade | Mailbox |

Bei Opt-in zusätzlich: Subagent-Passagen in merge-Dateien (Root-`AGENTS.md`, `orchestrator/AGENTS.md`, `agent-communication-policy.md`, `platform-compatibility.md`) vollständig übernehmen und die „verpflichtend"-Formulierung in der OWS-Root-AGENTS.md auf „Subagent-First + Multi-Chat-Fallback" umstellen.

## Zwei-Seiten-Log (B-6-4)

Projektseitiger sync-log-Eintrag (fertig formuliert — Update Agent hängt an `99_FrameworkVerbesserungen/sync-log.md` an):

```
## [2026-10-25] quelle-zu-projekt | Framework-Update v1.0
- Source: D:\Arbeit\KI-Agenten-Framework (Working Tree 2026-10-25, GCR-002–006)
- Target: D:\Arbeit\Open Workspace Stack
- Action: Update-Paket update-v1.0.md angewendet (Update Agent) — Manifest add/replace/merge, Opt-in-Briefing Subagent-Modus: <entscheid>
- Status: umgesetzt | teilweise | abgebrochen
- Notes: <konflikte, entscheide, ist-stand-diff-abweichungen>
```

+ Anweisung an den Menschen: Rückmeldung ins Quell-Framework tragen — dortigen Sync-Kandidaten „GCR-002/003-Umsetzung → OWS" von `ausstehend` auf `umgesetzt` setzen (GCR-004/005/006 als neuen Eintrag ergänzen).
