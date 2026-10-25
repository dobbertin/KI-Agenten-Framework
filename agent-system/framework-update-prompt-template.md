# Framework-Update-Paket-Template

## Zweck

Template für versionierte Update-Pakete `framework-updates/update-vX.Y.md` (kanonisch, committed im Quell-Repo) und den zugehörigen kurzen Trigger-Prompt für den Menschen.

Owner: Update Agent. Rechtsgrundlage: GCR-2026-10-25-006 (Accepted adapt, B-6-1 bis B-6-6 + Amendments).

## Versionierungs-Prinzip

- Eine Datei je Framework-Version: `framework-updates/update-v<X.Y>.md` — committed, nicht pro Projekt individuell erzeugt.
- **Target-State-Manifest**: das Manifest beschreibt den Soll-Zustand der Version (alle sync-relevanten Dateien mit Klasse), nicht ein Delta zur Vorversion. Versionssprünge sind dadurch skip-sicher — ein Projekt auf v1.0 spielt nur `update-v1.5.md` ein.
- **Kumulatives Changelog**: jedes Paket enthält Changelog-Sektionen aller Zwischenversionen. Anzuwenden ist immer nur das neueste Paket.
- **Versions-Anker**: `.framework-source.md` trägt `Framework-Version` als Installations-Marker; der Update Agent setzt den Marker nach erfolgreichem Lauf.

## Trigger-Prompt-Modell

Der Mensch fügt **kein** volles Paket in den Zielprojekt-Chat ein. Zweistufig:

1. **Trigger-Prompt** (kurz, quellseitig erzeugt/ausgehändigt): verweist auf das versionierte Paket im Quell-Repo + Zielversion + Pilot-Hinweise.
2. **Ziel-Orchestrator** generiert daraus die TaskAssignment für den Update Agent (Routing wie immer; Inbox-Nachricht an `agent-system/agents/update/inbox/` im Zielprojekt).
3. **Update Agent** liest das kanonische Paket + die referenzierten Quell-Dateien direkt aus dem Quell-Repo und wendet das Manifest an — `replace` nur nach Ist-Stand-Diff, `merge` substitution-aware, `preserve` unangetastet. Kein stumpfes Kopieren.
4. **Ausweichweg**: Kann das Zielprojekt das Quell-Repo nicht lesen, wird der Paket-Inhalt in den Trigger-Prompt eingebettet.

## Struktur: Trigger-Prompt (vom Menschen einzufügen)

```
[Trigger] Framework-Update einspielen.

Bitte aktiviere den Update Agent (TaskAssignment an `agent-system/agents/update/inbox/`):
- Paket: <quell-repo-pfad>\framework-updates\update-v<X.Y>.md
- Zielversion: v<X.Y> (Ist-Version aus `.framework-source.md` lesen)
- Modus: normal | dry-run (dry-run = nur Änderungs-Report, keine Schreibzugriffe)
- Vorbedingung: sauberer Working Tree im Zielprojekt (oder dedizierter Branch)
- Hinweise: <pilot-/opt-in-hinweise>
- Bootstrap (nur falls `agent-system/agents/update/` im Projekt fehlt): zuerst AGENTS.md + Mailbox aus `<quell-repo-pfad>\agent-system\agents\update\` anlegen — danach TaskAssignment.

Ausweichweg falls das Quell-Repo nicht lesbar ist: Paket-Inhalt eingebettet unten.
```

## Struktur: Update-Paket (`framework-updates/update-vX.Y.md`)

```markdown
# Framework-Update v<X.Y>

- Quell-Stand: <commit/tag>
- Ziel-Version: v<X.Y>
- Erzeugt: <datum> durch <agent>
- GCR-Referenzen: <liste>

## Kumulatives Changelog

### v<X.Y>
<änderungen dieser version>

### v<X.Y-1>
<änderungen früherer versionen — kumulativ>

## Versions-Prüfung (erster Ablaufschritt)

Ist-Version aus `.framework-source.md` lesen. Bei Versionslücke: dieses Paket deckt den Sprung ab (Target-State-Prinzip) — kein Zwischenpaket nötig.

## Datei-Manifest (Target-State)

| Quell-Pfad | Ziel-Pfad | Klasse | Anmerkung |
|---|---|---|---|
| agent-system/... | agent-system/... | add | neu |
| agent-system/... | agent-system/... | replace | nur bei unverändertem Ziel — Ist-Stand-Diff Pflicht |
| agent-system/... | agent-system/... | merge | substitutions-aware |
| ... | ... | preserve | nie anfassen |

## Nie-Liste (B-6-2)

Nie im Manifest, nie ändern:
- Quell-`agent-system/governance-change-requests/`
- Mailbox-Runtime (inbox/outbox/archive-Inhalte)
- `agent-system/agents/orchestrator/session-status.md`
- Projekt-`docs/` (außer explizit gelistet)
- projekt-instantiierte Policies
- `.framework-source.md` — kein Overwrite; nur `Framework-Version` nach erfolgreichem Lauf setzen

## Preservation-Regeln

<was nie überschrieben wird: runtime-context.md, Root-AGENTS.md Projekt-Teile, projekt-spezifische GCRs und Beobachtungen, projekt-instantiierte Policies>

## Substitutions-Regeln

Pfad-Ersetzungen + Plattform-Verzeichnis (`.windsurf/`↔`.devin/`) — per Verweis auf das Substitutions-Register `docs/onboarding-greenfield.md` Schritt 3 (B-6-5).

## Ablauf (Update Agent)

0. Vorbedingungen prüfen: sauberer Working Tree oder dedizierter Branch — verschmutzter Tree → an Orchestrator melden, nicht mischen
1. Ist-Stand prüfen (Versions-Prüfung)
2. Paket + referenzierte Quell-Dateien lesen
3. Manifest abarbeiten: `add` → anlegen; `replace` → nur nach Ist-Stand-Diff, divergent = Konflikt an Orchestrator melden; `merge` → substitutions-aware; `preserve` → unangetastet
4. Opt-in-Briefings präsentieren (siehe unten)
5. `Framework-Version` in `.framework-source.md` setzen
6. sync-log-Eintrag schreiben (Zwei-Seiten-Log)
7. Verifikation: Datei-Listing der Ziele, Substitutions-Grep, Stichproben-Diff merge-Dateien, Konfliktliste
8. TaskResult an Orchestrator-Inbox → Commit-Freigabe durch Mensch

**Dry-Run-Modus**: Schritte 0–2 + geplanter Aktion-Report je Manifest-Eintrag + Ist-Stand-Diff-Ergebnisse + Konfliktliste als TaskResult — **keine Schreibzugriffe**. Mensch entscheidet danach über den echten Lauf.

**Rollback**: uncommitted → `git restore`/`git clean` auf betroffene Pfade oder Branch löschen; committed (nur mit Freigabe möglich) → `git revert`.

## Opt-in-Briefings (B-6-6)

<pro Opt-in-Feature ein eigenständiges Entscheidungs-Briefing: (1) Frage, (2) Kontext, (3) Optionen + Auswirkungen inkl. Nicht-Entscheiden, (4) Empfehlung + Begründung, (5) Detail-Verweis. Nie als Manifest-Eintrag — Anwendung der zugehörigen Dateien erst nach Opt-in-Freigabe.>

## Zwei-Seiten-Log (B-6-4)

Projektseitiger sync-log-Eintrag (fertig formuliert):

```
## [<datum>] quelle-zu-projekt | Framework-Update v<X.Y>
- Source: KI-Agenten-Framework <commit>
- Target: <projekt>
- Action: Update-Paket update-v<X.Y>.md angewendet (Update Agent)
- Status: umgesetzt | teilweise | abgebrochen
- Notes: <konflikte, opt-in-entscheide>
```

+ Anweisung an den Menschen: Rückmeldung ins Quell-Framework tragen (Kandidat „ausstehend" → „umgesetzt" in `99_FrameworkVerbesserungen/sync-log.md` der Quelle).
```

## Regeln

- Paket-Erzeugung und Trigger-Prompt-Erzeugung sind quellseitige Aufgaben des Update Agent (Owner).
- Der Trigger-Prompt ist die einzige manuelle Schnittstelle — er bleibt kurz und versioniert referenzierbar.
- Ein Paket wird erst nach Commit im Quell-Repo ausgehändigt (kanonischer Stand).
- Governance-Notiz bei regelhaltigen Paket-Inhalten (Review optional, B-6-3).
