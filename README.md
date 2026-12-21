# KI-Agenten-Framework

## Zweck

Dieses Repository enthält das produktisierbare KI-Agenten-Framework für professionelle Softwareentwicklung.

Das Framework soll später in Greenfield- und Bestandsprojekten eingesetzt werden können.

Es enthält die wiederverwendbaren Artefakte des Frameworks, nicht das operative LLM-Wiki.

## Schnellstart — kopieren, loslegen

Das Framework ist **kein Framework zum Einlernen — es ist zum Kopieren**:

1. **Repo klonen** (oder ZIP laden): `git clone https://github.com/dobbertin/KI-Agenten-Framework`
2. **Agent beauftragen:** „Installiere das KI-Agenten-Framework für mein Projekt" — der Agent führt `scripts/install-framework.ps1` aus (kopiert, passt Pfade an, erzeugt Projekt-Regeln). Alternativ `INSTALL.md` Schritt für Schritt.
3. **Fertig** — die Agenten-Umgebung lädt die Regeln automatisch (AGENTS.md + Markdown, keine Vendor-Lock-ins).

**Modelle nach der Installation prüfen:** Agent-Profile können ein `model:`-Pin tragen (z. B. `.zcode/agents/` — dort ist ein Einheits-Pin hinterlegt, der **umgebungsspezifisch** ist und auf Euer Agenten-Konto zeigen muss). Einmal prüfen, damit keine ungewollt teuren Modelle laufen: `agent-system/model-whitelist.md` (§ZCode-Harness) + `docs/platform-compatibility.md`.

## Architekturprinzip

Dieses Projekt trennt strikt zwischen:

1. Obsidian als LLM-Wiki und Wissensquelle
2. IDE/Git-Repository als produktisierbares Framework-Ergebnis

## IDE-Repository

Dieses Repository enthält:

- Root `AGENTS.md`
- `agent-system/`
- Workflows
- Skills
- Templates
- Prompts
- Scripts
- Dokumentation
- später agentenspezifische `AGENTS.md`-Dateien

## Obsidian LLM-Wiki

Das kanonische LLM-Wiki liegt unter einem **install-spezifischen Pfad**, der bei der Installation (`install-framework.ps1`, Frage „Obsidian-Wiki-Pfad") gewählt wird. Der Standard-Pfad des Quell-Frameworks ist in `agent-system/runtime-context.md` hinterlegt und wird dabei ersetzt — er ist kein Pflichtpfad.

Dort liegen:

- `project-wiki`
- `domain-wiki`
- `agent-knowledge-wiki`
- Wiki-Logs
- Wiki-Indizes
- Entscheidungen
- Entwicklungswissen

## Wichtige Regel

Die folgenden Wiki-Ordner dürfen nicht als aktive Kopien im IDE-Root geführt werden:

- `project-wiki`
- `domain-wiki`
- `agent-knowledge-wiki`

Falls sie benötigt werden, muss explizit auf das Obsidian-Wiki verwiesen werden.

## Agenten-Runtime und Preflight

Agents müssen `agent-system/runtime-context.md` und `agent-system/preflight-checklist.md` lesen und anwenden, bevor sie Dateien ändern, Git-Operationen ausführen oder Wiki-Inhalte bearbeiten.

Dies verhindert, dass Agents im falschen Verzeichnis, falschen Repository oder falschen Wiki arbeiten.

## Agent Awareness und Research/Escalation

Jeder Agent muss wissen, dass andere Spezialagenten existieren. Vor Aufgaben prüft er `agent-system/agent-registry.md`. Bei Unsicherheit folgt er der Research/Escalation-Kette: lokale Regeln -> Obsidian-Wiki -> Spezialagent -> externe Recherche -> menschliche Entscheidung. Details in `agent-system/research-and-escalation-policy.md`.

## Kontrollierte Selbstverbesserung

Alle Agents folgen einer kontrollierten Selbstverbesserung. Nach jeder nicht-trivialen Aufgabe prüfen sie, ob das Framework selbst verbessert werden kann. Verbesserungen an Regeln, Workflows oder `AGENTS.md` dürfen nur über Governance Change Requests erfolgen. Details in `agent-system/self-improvement-policy.md`.

Der KI-Governance Agent triagiert Erkenntnisse anderer Agenten, prüft Root-Relevanz und informiert betroffene Agenten per Inbox-Nachricht.

Das Framework nutzt zusätzlich Windsurf Skills unter `.windsurf/skills/` für wiederverwendbare Fähigkeiten mit unterstützenden Ressourcen. Details in `agent-system/skill-policy.md`.

## Wissensicherung

Alle Agents müssen nach nicht-trivialen Aufgaben prüfen, ob dauerhaftes Wissen entstanden ist. Solches Wissen darf nicht nur im Chat verbleiben. Agents nutzen `agent-system/knowledge-preservation-policy.md` und `agent-system/knowledge-routing.md`, um Wissen ins kanonische Obsidian-Wiki zu leiten oder Handoffs an den Knowledge Agent zu erstellen.

Nur der Knowledge Agent darf Obsidian direkt ändern. Andere Agenten erstellen KnowledgeIngestRequests. Details in `agent-system/obsidian-write-policy.md`.

## Agent-zu-Agent Kommunikation

Agents kommunizieren über dateibasierte Mailbox-Ordner: `inbox/`, `outbox/` und `archive/` unter `agent-system/agents/<agent>/`. Wenn ein Agent feststellt, dass ein anderer Agent handeln muss, erstellt er eine strukturierte Nachricht. Details in `agent-system/agent-communication-policy.md`.

Verarbeitete Nachrichten müssen nach `archive/` verschoben werden. Blockierte Nachrichten bleiben mit Status `blocked` in `inbox/`. Kein zusätzlicher `done/`-Ordner.

Beim Senden gilt das Delivery Model: Source-Outbox + Target-Inbox mit identischer Message ID. Source-Outbox bleibt als Sendenachweis erhalten.

Mailbox-Ordner gehören zum Framework. Konkrete Nachrichten werden als Audit-Persistenz mit versioniert — Secret-Scan ist Pflicht: `bash scripts/agent-system/secret-scan.sh` (lokal) bzw. automatisch im CI-Workflow `framework-checks`.

## Menschliche Arbeitsabläufe

Der Mensch bleibt die höchste Entscheidungsinstanz. Wenn ein Agent eine Entscheidung, Freigabe oder Klärung benötigt, beschreibt `docs/human-workflows.md` das Vorgehen für typische Situationen.

## Framework in ein Projekt installieren

**Neu hier? → `INSTALL.md`** — Step-by-Step-Anleitung zum Kopieren des Frameworks in ein eigenes Projekt (Greenfield oder Brownfield), ohne Framework-Vorkenntnisse.

Detail-Dokumentation: `docs/onboarding-greenfield.md`, `docs/onboarding-brownfield.md`, `docs/framework-sync.md`.

## Aktueller Status

- Root `AGENTS.md` ist vorhanden (Orchestrator immer aktiv, Rollen-Weiche Subagent/Hauptchat).
- `agent-system/` ist vorhanden (23 Rollen-/Mailboxordner inkl. marketing, Policies, Templates).
- 18 Subagent-Profile als 3-Wege-Spiegel (`.agents/agents/` kanonisch + `.devin/agents/` + `.zcode/agents/` — Devin und ZCode gleichrangig; siehe `docs/platform-compatibility.md`).
- 25 Workflows + 7 Skills (`.windsurf/`, Spiegel `.agents/skills/` + `.zcode/skills/`).
- Versionierter Update-Mechanismus: `framework-updates/` + Update Agent.
- Erstes Live-Projekt onboardet: Open Workspace Stack (seit 2026-07-12).
- Wiki-Kopien wurden aus dem aktiven IDE-Root entfernt und archiviert.
- Obsidian ist die kanonische Wissensquelle.

Detailstand: `docs/current-framework-status.md`. Repo-Check: `scripts/validate-framework.ps1`.

## Lizenz

Open Source unter **AGPL-3.0** (`LICENSE`) — frei nutzbar unter AGPL-Bedingungen.
Die interne Nutzung ist auch in geschlossenen Unternehmensprojekten durch die
AGPL vollständig abgedeckt — keine Lizenz erforderlich.

Kommerzielle Lizenz für Szenarien außerhalb der AGPL-Bedingungen — Einbau in
eigene Produkte oder Weitergabe ohne Copyleft-Pflichten — über separate Lizenz:
siehe `COMMERCIAL-LICENSE.md` (ab 29 €/Monat Starter, 199 €/Monat Business —
reine Abos, kein Lifetime-Angebot, kein Probe-Abo). B2B-Beschaffung per
formellem Angebot + Rechnung auf Anfrage möglich (Details in
`COMMERCIAL-LICENSE.md` §Beschaffung & Zahlung).

Kontakt: Daniel Dobbertin — daniel@it-consulting-dobbertin.de — [it-consulting-dobbertin.de](https://it-consulting-dobbertin.de)
