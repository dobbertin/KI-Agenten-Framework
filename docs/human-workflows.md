# Menschliche Arbeitsabläufe

## Zweck

Dieses Dokument beschreibt, was der Mensch tun soll, wenn bestimmte Situationen im KI-Agenten-Framework eintreten.

Der Mensch bleibt die höchste Entscheidungsinstanz.

Agenten bereiten vor, prüfen, dokumentieren und schlagen vor.

## Grundregel

Wenn ein Agent eine Aktion, Entscheidung oder Freigabe vom Menschen benötigt, muss er klar benennen:

- worum es geht
- welche Optionen bestehen
- welche Risiken bestehen
- welche Empfehlung er gibt
- ob ein anderer Agent eingebunden werden sollte
- ob ein Wiki-Eintrag oder Governance Change Request nötig ist

## Wenn ein Agent eine Entscheidung anfragt

Vorgehen:

1. Prüfen, ob Optionen genannt wurden.
2. Prüfen, ob Risiken je Option genannt wurden.
3. Prüfen, ob eine Empfehlung begründet wurde.
4. Prüfen, ob menschliche Freigabe wirklich erforderlich ist.
5. Bei Regel-/Framework-Auswirkungen den KI-Governance Agent einbinden.
6. Entscheidung geben oder Rückfrage stellen.

Geeigneter Workflow:

`/governance-review-request`

## Wenn ein Agent eine Inbox-Nachricht erstellt hat

Vorgehen:

1. Zielagent bestimmen.
2. In der aktiven Plattform den Workflow manuell starten (sofern die Plattform Workflows unterstützt):

`/agent-process-inbox`

Bei Plattformen ohne Workflow-Unterstützung (z.B. Devin CLI): die Schritte aus dem Workflow als Skill oder manuelle Anleitung ausführen.

3. Aktiven Agenten benennen.
4. Konkrete Nachricht benennen, falls bekannt.
5. Ergebnis prüfen.
6. Verarbeitete Nachrichten müssen nach `archive/`.

Beispiel:

Aktiver Agent:

`knowledge`

Nachricht:

`agent-system/agents/knowledge/inbox/<dateiname>.md`

## Wenn Wissen ins Wiki muss

Vorgehen:

1. Prüfen, ob eine KnowledgeIngestRequest existiert.
2. Wenn ja, Knowledge Agent mit `/agent-process-inbox` ausführen.
3. Wenn nein, `/agent-knowledge-preservation-review` nutzen.
4. Danach ggf. `/wiki-ingest`.
5. Prüfen, ob Obsidian `index.md` und `log.md` aktualisiert wurden.
6. Prüfen, ob die Quellnachricht als unveränderte Kopie in `raw/inbox/` des Ziel-Wikis abgelegt wurde.

Wichtig:

Nur der Knowledge Agent darf Obsidian direkt ändern.
Andere Agenten dürfen nur Requests erzeugen.

Merksatz:

Inbox zuerst, Raw-Source-Snapshot dann, `/wiki-ingest` danach.

## Wenn ein Learning oder Verbesserungsvorschlag entsteht

Vorgehen:

1. Agent erstellt AgentImprovementRequest oder InsightReviewRequest.
2. Nachricht geht an:

`agent-system/agents/governance/inbox/`

3. Mensch triggert:

`/agent-process-inbox`

mit aktivem Agent:

`governance`

4. Governance Agent bewertet:
   - nur ein Agent betroffen
   - mehrere Agenten betroffen
   - Root-relevant
   - Workflow-relevant
   - Policy-relevant
   - Wiki-Learning

5. Bei Regeländerung menschliche Entscheidung treffen.

Geeignete Workflows:

- `/governance-triage-insight`
- `/governance-review-agent-improvement`
- `/governance-review-request`

## Wenn AGENTS.md zu lang wird

Vorgehen:

1. Governance Agent prüfen lassen.
2. Prüfen nach `agent-system/instruction-budget-policy.md`:
   - Zielgrenze überschritten?
   - harte Grenze überschritten?
   - Auslagerung in Policy, Workflow, Skill, docs oder Wiki sinnvoll?
3. Bei harter Grenze oder Root-Relevanz menschlich entscheiden.

## Wenn Git oder GitHub betroffen ist

Vorgehen:

1. GitHub Agent nutzen.
2. Vor jedem Git-/GitHub-Schreibschritt prüfen:
   - Repository Root
   - Branch
   - Remote
   - Working Tree
   - verbotene Dateien
3. Immer `git -C` verwenden.
4. Commit/Push nur nach expliziter Freigabe.

Geeignete Workflows und Skills:

- `/github-repo-audit` (Workflow — manuell aktivieren)
- `github-hygiene` (Skill — Aufruf je nach Plattform: `@github-hygiene` oder `/github-hygiene`)

## Wenn Unsicherheit besteht

Vorgehen:

1. Nicht raten.
2. Runtime Context prüfen.
3. Lokale Policies prüfen.
4. Obsidian LLM-Wiki prüfen lassen.
5. Passenden Agenten über Agent Registry bestimmen.
6. Bei Bedarf Internet/Quellenrecherche beauftragen.
7. Wenn Entscheidung offen bleibt, Mensch entscheidet.

Geeignete Workflows:

- `/agent-research-and-escalation`
- `/agent-select-target`

## Wenn eine Nachricht verarbeitet wurde

Regel:

Verarbeitete Nachrichten dürfen nicht in der `inbox/` bleiben.

Lifecycle:

- `new` → liegt in `inbox/`
- `in-progress` → liegt in `inbox/`
- `blocked` → bleibt in `inbox/`, bis Blocker geklärt ist
- `done` → nach `archive/` verschieben
- `archived` → liegt in `archive/`

Kein zusätzlicher `done/`-Ordner.

## Nachrichten-Zustellmodell

Beim Senden einer Agent-zu-Agent-Nachricht gilt:

1. Source Agent schreibt Nachricht in seine `outbox/`.
2. Target Agent empfängt Kopie in seiner `inbox/`.
3. Beide Dateien enthalten dieselbe Message ID.
4. Nach Verarbeitung wird die Target-Inbox-Nachricht nach `archive/` verschoben.
5. Die Source-Outbox bleibt als Sendenachweis erhalten.

Wenn nur Target-Inbox/Archive existiert, aber keine Source-Outbox, ist die Nachricht unvollständig dokumentiert.
Der Governance Agent kann Backfill oder Korrektur vorschlagen.

Nutze den Skill `agent-message-routing` (Aufruf je nach Plattform: `@agent-message-routing` oder `/agent-message-routing`) für:
- korrektes Zustellmodell
- Message ID-Regeln
- Backfill-Outbox-Prozedur

Wichtig:

Agenten-Nachrichten sind Runtime-Zustand.
Im Framework-Repository werden sie lokal genutzt, aber nicht committed.
Wichtige Learnings müssen über den Knowledge Agent ins Obsidian LLM-Wiki übernommen werden.

## Aktuelle Standard-Trigger

Häufige Trigger:

- `/agent-process-inbox`
- `/agent-send-message`
- `/agent-preflight`
- `/agent-knowledge-preservation-review`
- `/agent-self-improvement-review`
- `/agent-research-and-escalation`
- `/agent-select-target`
- `/wiki-ingest`
- `/governance-review-request`
- `/governance-lint-rules`
- `/github-repo-audit`
