# Governance Change Request: Framework-Update-Prompt-Mechanismus (Quelle → Projekt)

## Metadata

- Date: 2026-10-25
- Proposed By: Orchestrator Agent (auf Mensch-Anweisung 2026-10-25 — „manuelle Übernahme nicht erwünscht, Orchestrator-Prompt für das Projekt")
- Affected Area: Framework-Sync (Quelle → Projekt) — neuer standardisierter Übertragungsweg
- Affected Files:
  - neu: `agent-system/framework-update-prompt-template.md` (Template für Update-Prompts)
  - neu: `framework-updates/` (Verzeichnis versionierter Update-Pakete `update-vX.Y.md` — committete, kumulative Pakete)
  - neu: `agent-system/agents/update/` (AGENTS.md + inbox/outbox/archive — neue Framework-Rolle Update Agent)
  - `agent-system/agent-registry.md` (Eintrag Update Agent)
  - `docs/framework-sync.md` (Abschnitt Quelle → Projekt: Update-Prompt als Standardweg)
  - `docs/onboarding-greenfield.md` / `docs/onboarding-brownfield.md` (Hinweis auf Update-Mechanismus)
  - `99_FrameworkVerbesserungen/sync-log.md` (Format: Update-Stand/Fassung vermerken)
- Status: Accepted (adapt)
- Human Approval Required: Yes
- Related: GCR-002/003-Umsetzung (erster Anwendungsfall: OWS-Update), `99_FrameworkVerbesserungen/sync-log.md` (ausstehender Sync-Kandidat)

## Problem

Der Sync Quelle → Projekt ist heute **manuelles Copy-Paste** durch den Menschen: gezielte Dateien kopieren, projekt-spezifische Anpassungen schonen, sync-log pflegen. Das ist fehleranfällig, nicht strukturiert und für den Menschen unbequem. Es gibt keinen definierten Weg, ein Framework-Update in ein laufendes Projekt (z.B. OWS) einzuspielen, ohne dessen projekt-spezifische Anpassungen zu gefährden.

Der Mensch will: **ein Orchestrator-Prompt für das Zielprojekt**, der das Update einspielt — statt manueller Dateiübertragung.

## Proposed Change

**Standardisierter Framework-Update-Prompt**: Das Quell-Framework erzeugt pro Update-Stand einen fertigen Prompt, den der Mensch im Orchestrator-Chat des Zielprojekts einfügt. Der dortige Orchestrator führt das Update selbst aus (liest Quell-Dateien, wendet sie an, schont Projekt-Spezifika, schreibt sync-log, holt Commit-Freigabe ein).

Bestandteile:

1. **Template `agent-system/framework-update-prompt-template.md`** mit Sektionen:
   - Quell-Stand (Commit/Tag) + Ziel-Stand
   - **Datei-Manifest**: Liste geänderter/neuer/gelöschter Dateien (Quell-Pfade → Ziel-Pfade)
   - **Preservation-Regeln**: was nie überschrieben wird (`runtime-context.md`, Root-`AGENTS.md` Projekt-Teile, `.framework-source.md`, projekt-spezifische GCRs, Projekt-Policies wie OWS-Ops-Klassen)
   - **Substitutions-Regeln**: Pfad-Ersetzungen, Plattform-Verzeichnis (`.windsurf/`↔`.devin/`)
   - **Ablauf**: Ist-Stand prüfen → Manifest abarbeiten → Projekt-spezifische Anpassungen erhalten → sync-log-Eintrag → Commit-Freigabe einholen
   - **Opt-in-Fragen**: Features mit Opt-in-Charakter (z.B. Subagent-Modus) werden als Entscheidungs-Briefing eingebettet statt blind kopiert
2. **`docs/framework-sync.md`**: Update-Prompt als Standardweg Quelle → Projekt; Copy-Paste bleibt dokumentierter Ausweichweg.
3. **Erzeugungs-Pflicht im Quell-Framework**: Bei sync-relevanten Änderungen erzeugt der Orchestrator (oder Onboarding/Governance Agent) den Update-Prompt pro Zielprojekt aus dem Template.

### Versionierte Update-Pakete (Mensch-Amendment 2026-10-25)

Update-Prompts sind keine Einmal-Artefakte, sondern **versionierte, committete Pakete**:

1. **Ablage**: `framework-updates/update-v<X.Y>.md` im Quell-Repo — eine Datei je Framework-Version, committed (nicht pro Projekt individuell erzeugt).
2. **Target-State-Prinzip statt Delta-Kette**: Das Datei-Manifest beschreibt den **Soll-Zustand der Version** (alle sync-relevanten Dateien mit Klasse add/replace/merge/preserve), nicht ein Delta zur Vorversion. Damit sind **Versionssprünge von Natur aus skip-sicher**: ein Projekt auf v1.0 spielt nur `update-v1.5.md` ein — das Manifest deckt den kompletten Zielstand ab; die `replace`-Prüfung läuft ohnehin gegen den Ist-Stand des Projekts (B-6-1).
3. **Kumulatives Changelog**: Jedes Update-Paket enthält Changelog-Sektionen aller Zwischenversionen (v1.1…v1.5) — „Prompts bauen aufeinander auf": inhaltlich kumulativ, anzuwenden ist immer nur das neueste Paket.
4. **Versions-Anker**: `.framework-source.md` trägt `Framework-Version` als Installations-Marker; der Update-Prompt instruiert den Ziel-Orchestrator, den Marker nach erfolgreichem Lauf auf die neue Version zu setzen (F-6c/B-6-2). Die Quelle führt Versionen über Git-Tags bzw. `docs/current-framework-status.md`.
5. **Ziel-Version-Prüfung im Prompt**: Erster Ablaufschritt = Ist-Version aus `.framework-source.md` lesen; bei Versionslücke Hinweis, dass genau dieses Paket den Sprung abdeckt (kein Zwischenpaket nötig).

### Update Agent als Ausführungs-Rolle (Mensch-Amendment 2026-10-25)

Das Update wird nicht vom Ziel-Orchestrator selbst ausgeführt, sondern von einem dedizierten **Update Agent** — neue Framework-Rolle (Analog zum Onboarding Agent, Lifecycle-Meta-Agent):

1. **Neue Agent-Definition**: `agent-system/agents/update/AGENTS.md` (Bibliothek) + Mailbox `agent-system/agents/update/{inbox,outbox,archive}/` + Registry-Eintrag. Aufgabe: Framework-Updates in Projekten ausführen — Manifest abarbeiten, Preservation-/Substitutions-Regeln anwenden, sync-log schreiben, TaskResult an Orchestrator.
2. **Owner-Festlegung (ersetzt B-6-3-Oder-Liste)**: Update Agent besitzt den Mechanismus — pflegt Template `framework-update-prompt-template.md`, erzeugt versionierte Pakete `framework-updates/` (quellseitig), führt Updates projektseitig aus. Onboarding Agent bleibt Owner des Erst-Onboardings; Governance behält Review.
3. **Aktivierung im Zielprojekt**: Update-Prompt wird in den Orchestrator-Chat des Projekts eingefügt; der Orchestrator aktiviert den Update Agent per Handoff/TaskAssignment (Multi-Chat) — später als `kiaf-update`-Profil migrierbar (breiter Schreibzugriff → bewusst Welle 2/3, nicht Welle 1).
4. **Orchestrator bleibt rechenschaftspflichtig**: verifiziert das TaskResult, holt Commit-Freigabe ein — Hub-Prinzip unverändert.

### Trigger-Prompt-Modell (Mensch-Amendment 2026-10-25)

Der Mensch fügt **kein** volles Update-Paket in den Zielprojekt-Chat ein. Stattdessen zweistufig:

1. **Trigger-Prompt** (kurz, vom Quell-Orchestrator erzeugt/ausgehändigt): verweist auf das versionierte Paket im Quell-Repo (z.B. `D:\Arbeit\KI-Agenten-Framework\framework-updates\update-v1.5.md`) + Zielversion + Pilot-Hinweise.
2. **Ziel-Orchestrator generiert die TaskAssignment** für den Update Agent aus dem Trigger-Prompt (Routing wie immer; Inbox-Nachricht an `agent-system/agents/update/inbox/` im Zielprojekt).
3. **Update Agent liest** das kanonische Paket + die referenzierten Quell-Dateien direkt aus dem Quell-Repo und wendet das Manifest an — `replace` nur nach Ist-Stand-Diff, `merge` substitution-aware, `preserve` unangetastet. **Kein stumpfes Kopieren** — Projekt-Kontext und Sonderregeln bleiben per Regelwerk erhalten.
4. **Voraussetzung**: Das Zielprojekt kann das Quell-Repo lesen (OWS: erfüllt — beide Repos im selben Workspace). Wenn nicht lesbar: Paket-Inhalt wird in den Trigger-Prompt eingebettet (Ausweichweg, dokumentiert im Template).

Vorteil: der eingefügte Prompt bleibt kurz und versioniert referenzierbar; die fachliche Substanz liegt kanonisch im Quell-Repo; der Update Agent trägt die Integrations-Verantwortung mit Projekt-Ortskenntnis.

## Reasoning

- Der Orchestrator im Zielprojekt kennt dessen AGENTS.md, Struktur und Historie — er kann Preservation-Regeln besser anwenden als der Mensch beim manuellen Kopieren.
- Ein Prompt ist übertragbar, auditierbar (Version im sync-log) und erfordert keine neuen Tools.
- Passt zur Richtung „nur noch Orchestrator-Chat": der Prompt landet im Orchestrator-Chat, die Ausführung wird an den Update Agent delegiert (Handoff) — Hub-Prinzip bleibt.
- Erster Anwendungsfall liegt vor: OWS-Update (GCR-002/003-Änderungen, Opt-in Subagent-Modus als eingebettetes Briefing).

## Affected Agents

- **Update Agent (neu)** — Owner des Mechanismus: Template-Pflege, Paket-Erzeugung (quellseitig), Update-Ausführung (projektseitig)
- Orchestrator (routet Update-Prompt an Update Agent; verifiziert TaskResult; holt Commit-Freigabe ein)
- Onboarding Agent (Erst-Onboarding unverändert; Hinweis auf Update-Mechanismus)
- Governance Agent (Review, Sync-Owner projekt→quelle unverändert)
- Mensch (trägt den Prompt ins Zielprojekt — der einzige manuelle Schritt)

## Risk If Changed

- **Ziel-Orchestrator wendet Manifest falsch an** → Mitigation: Preservation-Regeln verbindlich, Commit-Freigabe bleibt, Ist-Stand-Diff vor Anwendung.
- **Plattform-Divergenz**: Prompt muss plattformneutral formuliert sein (pfadbasiert, keine Devin-Features auf OWS-Seite ohne Opt-in).
- **Alte Kopien**: Zielprojekt kann Quell-Dateien nicht lesen, wenn Pfade weichen → Manifest trägt Quell-Pfade explizit; Ziel-Orchestrator liest Quell-Repo direkt (Pfade im Prompt).

## Risk If Not Changed

- Manuelle Übernahme bleibt fehleranfällig und menschenlastig; Sync-Kandidaten stauen sich (OWS steht bereits an).

## Compatibility Impact

Plattformneutral (Prompt = Text). Funktioniert für jedes onboardete Projekt; erfordert nur, dass das Ziel-Projekt den Quell-Repo-Pfad lesen kann.

## Recommendation

**Accept** — löst ein reales Bedienproblem mit einem schlanken, prompt-basierten Mechanismus; kein neues Tooling nötig. Erster Pilot: OWS-Update-Prompt für GCR-002/003.

## Human Decision

**Accepted (adapt) — 2026-10-25** nach Governance-Review T-GOV-006 (Urteil: ADAPT) + zwei Mensch-Amendments (versionierte Update-Pakete, Update Agent als Ausführungs-Rolle).

Verbindliche Umsetzungsbedingungen:

- **B-6-1** Vier-Klassen-Manifest: `add` / `replace` (nur bei unverändertem Ziel — Ist-Stand-Diff Pflicht) / `merge/substitution-aware` / `preserve`.
- **B-6-2** Nie-im-Manifest: Quell-`governance-change-requests/`, Mailbox-Runtime, `session-status.md`, Projekt-`docs/` (außer explizit gelistet), projekt-instantiierte Policies. `.framework-source.md`: kein Overwrite, aber `Framework-Version`-Update nach erfolgreichem Lauf.
- **B-6-3** Owner: **Update Agent** (Mensch-Amendment — ersetzt Oder-Liste): Template-Pflege + Paket-Erzeugung + projektseitige Ausführung; Onboarding Agent = Erst-Onboarding; kurze Governance-Notiz bei regelhaltigen Updates (Review optional). Einfügen durch Mensch = Start-Freigabe; Commit-Freigabe holt Ziel-Orchestrator ein.
- **B-6-4** Zwei-Seiten-Log: fertiger Eintrag für projektseitiges `99_FrameworkVerbesserungen/sync-log.md` + Anweisung an Mensch, Rückmeldung ins Quell-Framework zu tragen (Kandidat „ausstehend" → „umgesetzt").
- **B-6-5** Substitutions-Register per Verweis auf `docs/onboarding-greenfield.md` Schritt 3.
- **B-6-6** Opt-in-Disziplin: Opt-in-Features (Subagent-Modus) nur als eingebettetes Entscheidungs-Briefing, nie als Manifest-Eintrag.
- **Amendment Versionierung:** `framework-updates/update-vX.Y.md`, Target-State-Manifest (skip-sichere Sprünge), kumulatives Changelog, Versions-Prüfung im Prompt.
- **Amendment Update Agent:** neue Rolle `agent-system/agents/update/` + Registry; projektseitige Aktivierung via Orchestrator-Handoff; `kiaf-update` erst in Migrations-Welle 2/3.
- **Amendment Trigger-Prompt-Modell:** Mensch fügt nur einen kurzen Trigger-Prompt ein (Verweis auf versioniertes Paket im Quell-Repo); Ziel-Orchestrator generiert daraus die TaskAssignment für den Update Agent; Update Agent liest Paket + Quell-Dateien direkt. Kein stumpfes Kopieren — Preservation via Manifest-Klassen + Ist-Stand-Diff. Ausweichweg bei nicht-lesbarem Quell-Repo: Paket in den Prompt einbetten.

## Follow-Up Actions

Nach Freigabe:

1. `agent-system/agents/update/` anlegen (AGENTS.md-Bibliothek + Mailbox) + Registry-Eintrag
2. `agent-system/framework-update-prompt-template.md` erstellen (inkl. Vier-Klassen-Manifest, Versions-Feldern, Zwei-Seiten-Log)
3. `framework-updates/` anlegen + erstes versioniertes Paket erzeugen
4. `docs/framework-sync.md` Abschnitt Quelle → Projekt aktualisieren (Update-Paket als Standardweg, Versionssprung-Regel, Update-Agent-Rolle)
5. **OWS-Update-Paket** als erster Pilot erzeugen (GCR-002-Fixes + GCR-003 Subagent-Modus als Opt-in-Briefing + GCR-004/005 falls dann entschieden) und dem Menschen aushändigen
6. Onboarding-Docs: Hinweis auf Update-Mechanismus + Update-Agent-Regel beim Onboarding (Mailbox + AGENTS.md ins Projekt kopieren)
