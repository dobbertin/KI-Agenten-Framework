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

## Pflicht: Agent-Aktivierung

Die Root `AGENTS.md` ist **immer aktiv**. Sie enthält globale Regeln, die für jede Aufgabe gelten.

Agent-spezifische `AGENTS.md`-Dateien unter `agent-system/agents/<name>/AGENTS.md` werden **bei Bedarf geladen**.

### Aktivierungsregel

Wenn eine Aufgabe zu einem bestimmten Agenten passt, lädt der aktive Agent die entsprechende `AGENTS.md`:

1. Identifiziere die Aufgabe (z.B. Security-Review, Onboarding, Architektur).
2. Prüfe `agent-system/agent-registry.md` für den passenden Agenten.
3. Lese `agent-system/agents/<name>/AGENTS.md` vor Beginn der Arbeit.
4. Arbeite nach den Regeln dieses Agenten.
5. Die Root `AGENTS.md` bleibt parallel aktiv — globale Regeln haben immer Vorrang.

### Rollenverteilung

- **Root `AGENTS.md`**: globale Regeln, Preflight, Wissenssicherung, Sicherheit, Agent-Aktivierung — immer aktiv
- **`agent-system/agents/<name>/AGENTS.md`**: rollenspezifische Regeln, Hauptaufgaben, Darf/Darf-nicht — bei Bedarf geladen
- **`agent-system/agent-registry.md`**: Verzeichnis aller Agenten und ihrer Zuständigkeiten — bei Agent-Identifikation konsultiert

### Beispiel

```
Aufgabe: "Mache ein Security Review"
    ↓
Root AGENTS.md (aktiv): "Security-Aufgabe → lese agent-system/agents/security/AGENTS.md"
    ↓
Agent lädt security/AGENTS.md
    ↓
Agent arbeitet nach security-Regeln + globalen Regeln
    ↓
Root AGENTS.md bleibt aktiv (globale Regeln haben Vorrang)
```

### Orchestrator-Rolle

Der Orchestrator Agent kann bei komplexen Aufgaben die Zuständigkeit identifizieren und den passenden Agenten aktivieren.

Bei Unklarheit über die Zuständigkeit fragt der aktive Agent den Menschen.

## Pflicht: Runtime Context und Preflight

Vor jeder nicht-trivialen Datei-, Git-, GitHub- oder Wiki-Aktion müssen Agenten lesen:

- agent-system/runtime-context.md
- agent-system/preflight-checklist.md

Agenten dürfen sich nicht auf das aktuelle Terminalverzeichnis verlassen.

Für Git-Kommandos gilt immer:

`git -C "D:\Arbeit\KI-Agenten-Framework" ...`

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

## Framework-Onboarding und Sync

Dieses Repository ist das Quell-Framework.

Für die Nutzung in Projekten gilt:

- das Framework wird in ein Projekt kopiert (Greenfield oder Brownfield)
- das Projekt-Framework wird projekt-spezifisch angepasst (Pfade, Namen, Git-Remote)
- jede Projekt-Kopie erhält eine `.framework-source.md` als Marker
- jeder Projekt-Kopie erhält einen standardisierten Ablageort `99_FrameworkVerbesserungen/`
- Verbesserungen aus Projekten fließen über Governance Change Requests zurück ins Quell-Framework
- Updates aus dem Quell-Framework können an Projekte verteilt werden
- jeder Sync-Vorgang erfordert menschliche Freigabe

Dokumentation:

- `docs/onboarding-greenfield.md`
- `docs/onboarding-brownfield.md`
- `docs/framework-sync.md`

Workflows:

- `/project-onboarding`
- `/framework-sync-back`

Der Onboarding Agent ist für das Setup zuständig.

Der Orchestrator im Quell-Framework ist der zentrale Knotenpunkt für Sync.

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
- `/project-onboarding`
- `/framework-sync-back`

## Abschlussregel

Wenn ein Agent unsicher ist:

1. nicht raten
2. Runtime Context und Regeln prüfen
3. Wiki prüfen
4. passenden Agenten einbinden
5. Unsicherheit dokumentieren
6. menschliche Entscheidung einholen
