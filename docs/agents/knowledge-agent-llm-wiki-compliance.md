# Knowledge Agent – LLM-Wiki-Compliance

## Zweck

Dieses Dokument prüft, ob der Knowledge Agent dem LLM-Wiki-Pattern nach Karpathy folgt.

Quelle:

`https://gist.github.com/karpathy/442a6bf555914893e9891c11519de94f`

## Prüfkriterien

### 1. Raw Sources

Erwartung:

`raw/` enthält unveränderte Quellen.

Bewertung:

- `raw/inbox/` für neue oder noch nicht verarbeitete Quellen — vorhanden
- `raw/sources/agent-messages/` für verarbeitete unveränderte Agenten-Nachrichten — vorhanden
- KnowledgeIngestRequests werden als Raw-Source-Snapshots abgelegt — ja
- Raw-Dateien dürfen nicht verändert werden — Regel in `ingest-procedure.md` und `knowledge-preservation-policy.md`
- Aktuell: 1 Quelle in `raw/sources/agent-messages/`

Status: **Erfüllt**

### 2. Wiki Layer

Erwartung:

`wiki/` enthält synthetisiertes Wissen.

Bewertung:

- `wiki/` enthält Synthesen — vorhanden
- Quellenhinweise in Wiki-Seiten — ja (z.B. `governance/sprachregelung-und-validierung.md`)
- Annahmen und Unsicherheiten markiert — ja
- Aktuell: 4 Seiten in agent-knowledge-wiki (index, log, overview, governance/sprachregelung-und-validierung)
- project-wiki: 3 Seiten (Initialzustand)
- domain-wiki: 3 Seiten (Initialzustand)

Status: **Erfüllt**

### 3. Schema / AGENTS.md

Erwartung:

Eine Regeldatei beschreibt Struktur, Schema und Workflows.

Bewertung:

- `agent-system/agents/knowledge/AGENTS.md` beschreibt die Rolle — vorhanden
- Ingest, Query und Lint sind definiert — ja, über Workflows und Skills
- `wiki-maintenance` Skill enthält `ingest-procedure.md` — ja (Aufruf je nach Plattform: `@wiki-maintenance` oder `/wiki-maintenance`)
- `/wiki-ingest`, `/wiki-query`, `/wiki-lint` Workflows — vorhanden
- Obsidian-Schreibhoheit ist dokumentiert — ja

Status: **Erfüllt**

### 4. index.md

Erwartung:

`wiki/index.md` ist der Inhaltskatalog.

Bewertung:

- `index.md` existiert in allen drei Wikis — ja
- Neue Seiten werden eingetragen — ja (governance-Seite verlinkt)
- Orphan-Seiten wurden bei `/wiki-lint` reduziert — ja (overview.md war verwaist, wurde korrigiert)

Status: **Erfüllt**

### 5. log.md

Erwartung:

`wiki/log.md` ist das chronologische Protokoll.

Bewertung:

- `log.md` existiert in allen drei Wikis — ja
- Ingest-Aktionen protokolliert — ja (Sprachregelung, Instruction-Budget, Raw-Source-Snapshot, Raw-Lifecycle-Korrektur)
- Lint-Ergebnisse protokolliert — ja (agent-knowledge-wiki lint)
- Updates protokolliert — ja

Status: **Erfüllt**

### 6. Kernoperationen

Erwartung:

Der Knowledge Agent unterstützt:

- Ingest
- Query
- Lint

Bewertung:

- `/wiki-ingest` — vorhanden
- `/wiki-query` — vorhanden
- `/wiki-lint` — vorhanden
- `wiki-maintenance` unterstützt Ingest — ja (Aufruf je nach Plattform)
- Nur der Knowledge Agent darf Obsidian schreiben — ja (durch `obsidian-write-policy.md` verankert)

Status: **Erfüllt**

## Aktuelle Einschätzung

Der Knowledge Agent ist grundsätzlich kompatibel mit dem LLM-Wiki-Pattern.

Besonders wichtig:

- Nur der Knowledge Agent darf Obsidian schreiben.
- Andere Agenten liefern Wissen über KnowledgeIngestRequests.
- Raw-Source-Snapshots sichern Agenten-Nachrichten als Quellen.
- Wiki-Synthesen liegen in `wiki/`.
- `index.md` und `log.md` werden gepflegt.

## Verbesserungsbedarf

- Regelmäßiger Wiki-Lint sollte etabliert werden.
- Orphan-Seiten sollten reduziert werden.
- `index.md` sollte alle relevanten Wiki-Seiten führen.
- Raw-Sources sollten konsequent mit Wiki-Seiten referenziert werden.
- Lint-Ergebnisse sollten als KnowledgeIngestRequest oder GovernanceReviewRequest verarbeitet werden.

## Fazit

Der Knowledge Agent folgt dem LLM-Wiki-Pattern bereits in den wesentlichen Punkten.

Die nächste Verbesserung ist ein regelmäßiger Wiki Health Check über `/wiki-lint`.
