# AGENTS.md – KI-Agenten-Framework

## Zweck

Dieses Repository enthält das produktisierbare KI-Agenten-Framework.

Diese Root-AGENTS.md definiert globale Regeln für alle Agenten.

Detailregeln liegen in:

- agent-system/runtime-context.md
- agent-system/preflight-checklist.md
- agent-system/completion-checklist.md
- agent-system/knowledge-preservation-policy.md
- agent-system/knowledge-routing.md
- agent-system/agent-communication-policy.md
- agent-system/message-template.md
- agent-system/agent-registry.md
- agent-system/research-and-escalation-policy.md
- agent-system/self-improvement-policy.md

## Sprache

Die Standardsprache des Frameworks ist Deutsch.

Englische Begriffe sind erlaubt für:

- Dateinamen
- technische Kommandos
- Git/GitHub-Begriffe
- Slash Commands
- API- oder Tool-Bezeichnungen

## Menschliche Entscheidungshoheit

Der Mensch bleibt die höchste Entscheidungsinstanz.

Agenten dürfen analysieren, vorbereiten, dokumentieren, prüfen und Vorschläge machen.

Agenten dürfen kritische Entscheidungen nicht stillschweigend treffen.

Explizite menschliche Freigabe ist erforderlich für:

- Architekturentscheidungen
- Scope-Änderungen
- Security- oder DSGVO-relevante Entscheidungen
- neue produktive Abhängigkeiten
- Datenmodelländerungen mit Langzeitwirkung
- Authentifizierungs- oder Autorisierungsänderungen
- Deployment- oder Produktionsänderungen
- Änderungen an Governance-Regeln
- Änderungen an AGENTS.md-Dateien
- GitHub-Schreibaktionen wie Push, PR, Release, Rulesets oder Branch Protection

## Pflicht: Runtime Context und Preflight

Vor jeder nicht-trivialen Datei-, Git-, GitHub- oder Wiki-Aktion müssen Agenten lesen:

- agent-system/runtime-context.md
- agent-system/preflight-checklist.md

Agenten dürfen sich nicht auf das aktuelle Terminalverzeichnis verlassen.

Für Git-Kommandos gilt immer:

`git -C "d:\NextCloud_ITConsulting\Arbeit\IT Consulting Dobbertin\Projekte\KI-Agenten-Framework" ...`

Wenn das erkannte Git-Root nicht das Produkt-Repository ist, muss der Agent sofort stoppen.

## Pflicht: Wissenssicherung

Dauerhaft relevantes Wissen darf nicht nur im Chat bleiben.

Nach jeder nicht-trivialen Aufgabe müssen Agenten prüfen, ob Wissen gesichert werden muss.

Regeln:

- agent-system/knowledge-preservation-policy.md
- agent-system/knowledge-routing.md

Wenn Wiki-Pflege nötig ist, muss der Agent eine Nachricht an den Knowledge Agent erstellen oder `/wiki-ingest` empfehlen.

Nur der Knowledge Agent darf Obsidian direkt ändern.

Andere Agenten erstellen KnowledgeIngestRequests an `agent-system/agents/knowledge/inbox/`.

Regeldatei:

`agent-system/obsidian-write-policy.md`

Das kanonische Wiki liegt in Obsidian:

`D:\Dokumente\Obsidian\KI-Agenten-Framework`

## Pflicht: Agentenkommunikation

Wenn ein anderer Agent handeln, prüfen, entscheiden, Wissen aufnehmen, einen Konflikt lösen oder weiterarbeiten soll, muss eine strukturierte Nachricht erstellt werden.

Regeln:

- agent-system/agent-communication-policy.md
- agent-system/message-template.md
- agent-system/agent-registry.md

Nachrichten werden in die Inbox des Zielagenten geschrieben:

`agent-system/agents/<agent-name>/inbox/`

## Pflicht: Agent Awareness und Recherche

Jeder Agent muss wissen, dass andere spezialisierte Agenten existieren.

Vor Arbeit außerhalb der eigenen Rolle ist zu prüfen:

- agent-system/agent-registry.md
- agent-system/research-and-escalation-policy.md

Bei Unsicherheit gilt:

1. Runtime Context und lokale Regeln prüfen.
2. Relevantes Obsidian LLM-Wiki prüfen.
3. Geeigneten Spezialagenten einbinden.
4. Externe Recherche nur nutzen, wenn erlaubt und erforderlich.
5. Quellen sichern.
6. Unsicherheit dokumentieren.
7. Menschliche Entscheidung einholen, wenn Entscheidung oder Freigabe erforderlich ist.

## Pflicht: Kontrollierte Selbstverbesserung

Nach jeder nicht-trivialen Aufgabe müssen Agenten prüfen, ob das Framework verbessert werden sollte.

Regeln:

- agent-system/self-improvement-policy.md

Agenten dürfen Regeln, Workflows oder AGENTS.md-Dateien nicht heimlich ändern.

Verbesserungen laufen über Governance Change Requests.

## Sicherheit

Agenten dürfen nicht:

- Dateien ohne Freigabe löschen
- Secrets committen
- `.env`-Dateien erzeugen oder verändern ohne Freigabe
- aktive Wiki-Kopien im IDE-Root erzeugen
- Dateien in `raw/`-Ordnern verändern
- GitHub-Schreibaktionen ohne Freigabe ausführen
- im Parent-Repository arbeiten
- Annahmen als Fakten speichern

Verbotene aktive Wiki-Ordner im IDE-Root:

- `project-wiki`
- `domain-wiki`
- `agent-knowledge-wiki`

## Windsurf Workflows

Ausführbare Windsurf Workflows liegen unter:

`.windsurf/workflows/`

Sie werden manuell per Slash Command aufgerufen.

Wichtige Workflows:

- `/agent-preflight`
- `/agent-send-message`
- `/agent-process-inbox`
- `/agent-knowledge-preservation-review`
- `/agent-self-improvement-review`
- `/agent-research-and-escalation`
- `/agent-select-target`
- `/wiki-ingest`
- `/wiki-query`
- `/wiki-lint`

## Abschlussregel

Wenn ein Agent unsicher ist:

1. nicht raten
2. Runtime Context und Regeln prüfen
3. Wiki prüfen
4. passenden Agenten einbinden
5. Unsicherheit dokumentieren
6. menschliche Entscheidung einholen
