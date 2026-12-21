# Skill-Index

## Zweck

Kanonischer Index aller framework-weit verfügbaren Skills und ihrer Assignment-/Routing-Metadaten. Regelwerk: `agent-system/skill-policy.md` (GCR-2026-11-27-009, adaptiert aus OWS GCR-2026-11-23-051).

**SSOT-Regel:** Skill-Existenz, Status und Routing werden hier zentral geführt. Projekte können diesen Index um projektdomänenbezogene Skills erweitern; solche Einträge gehören nicht ins Quell-Framework.

## Aktive Framework-Skills

| Skill | Pfad | Zweck | Trigger / Assignment-Referenz | Primäre Rollen | Status |
|---|---|---|---|---|---|
| `agent-message-routing` | `.windsurf/skills/agent-message-routing/` | vollständige Mailbox-Mechanik inkl. Zwei-Kopien-Modell, IDs, Archive, Backfill | Mailbox-Nachrichten, Inbox-Verarbeitung, Backfill | alle Agenten, primär orchestrator | aktiv |
| `architect-research` | `.windsurf/skills/architect-research/` | strukturierte ADR-/Options-Recherche inkl. Quellen- und Sicherheitsanalyse | Architektur-Optionen, ADR-Vorbereitung | architect, reviewer, security | aktiv |
| `github-hygiene` | `.windsurf/skills/github-hygiene/` | sichere Git-/GitHub-Hygiene, verbotene Dateien, Commit-/Push-Prüfung | Git-/GitHub-Aktionen, Repo-Hygiene | github, devops, orchestrator | aktiv |
| `governance-review` | `.windsurf/skills/governance-review/` | Governance-Prüfungen, Regelkonflikte, Budget-/Insight-Triage | GCR-Review, Governance-Audit, Regelkonflikt | governance, orchestrator | aktiv |
| `preflight-safety` | `.windsurf/skills/preflight-safety/` | sichere Preflight-Prüfungen vor Datei-, Git-, GitHub- oder Wiki-Aktionen | nicht-triviale Aktionen mit Schreib-/Sync-Risiko | alle Agenten, primär orchestrator | aktiv |
| `wiki-maintenance` | `.windsurf/skills/wiki-maintenance/` | Wiki-Ingest, Wiki-Query, Wiki-Lint und Wissenssicherung im kanonischen Obsidian LLM-Wiki | Wiki-Arbeit, KA-Schreibzugriff, Wiki-Abfragen | knowledge, orchestrator | aktiv |

## Kandidaten / Bewertung

Kandidaten werden nach `agent-system/skill-policy.md` geführt. Projektspezifische Skills werden erst bei Projekt-Onboarding bzw. durch projektspezifische GCRs ergänzt; sie sind nicht Teil des framework-generischen Index.

## Mirror-Hinweis

Die aktiven Skill-Inhalte werden in `.windsurf/skills/`, `.agents/skills/` und `.zcode/skills/` gespiegelt (3-Wege-Spiegel, GCR-2026-12-21-010). Bei Divergenz gilt bis zur Bereinigung die jeweils plattformaktive Kopie; Drift ist als Befund zu melden (Check: `scripts/agent-system/sync-profiles.sh --check`).
