# Framework Observation: Update-Pilot Dry-Run — Befunde P-1 bis P-6

## Datum
2026-10-25

## Projekt
Open Workspace Stack (T-UPD-001, Dry-Run `framework-updates/update-v1.0.md` gegen Ist `316876a`)

## Quelle
TaskResult `20261025-210937-from-update-to-orchestrator-tupd001-dry-run-report` (OWS Update Agent — kein Schreibzugriff, nur Report)

## Beobachtungen

### P-1: Paket-Stand vs. Quell-HEAD — kein Frische-Check
Paket pinnt `79800c5`, Quell-HEAD war zum Laufzeitpunkt `8c14c3b` (inzwischen `bda99a7` — Welle 1). Der Update-Agent-Ablauf hat keinen „Quell-Frische"-Check; ein Paket kann still überholt sein.
**Empfehlung:** Paket-Vermerk „Stand: Commit X, gilt für Quell-Stand ≥ X" + Pflicht-Schritt „Quell-HEAD mit Paket-Stand abgleichen; neuer → Paket-Refresh oder bewusste Anwendung dokumentieren" in `agents/update/AGENTS.md` + `framework-update-prompt-template.md`. **Live bestätigt:** Welle-1-Umsetzung (`bda99a7`) überholte das Paket noch vor dem echten Lauf.

### P-2: Substitutions-Register braucht zwei Whitelist-Kategorien
- **P-2a Plattform-Vergleiche:** blinde `.windsurf/`→`.devin/`-Substitution korruptiert Dokumentations-Vergleiche (z.B. „fallback von `.devin/` zu `.devin/`") — betroffen u.a. `platform-compatibility.md`, `project-onboarding.md`, `onboarding/AGENTS.md`.
- **P-2b Quell-Selbstverweise:** `D:\Arbeit\KI-Agenten-Framework` darf nicht substituiert werden, wo das Quell-Framework selbst gemeint ist (`onboarding/AGENTS.md`, `project-onboarding.md` Grep-Texte, `.framework-source.md`, sync-log).
**Empfehlung:** Substitutions-Register im Paket-Template + `onboarding-greenfield.md` um explizite Nicht-Substitutions-Liste erweitern.

### P-3: Manifest-Lücken
Seit Baseline geänderte bzw. divergente Dateien ohne Klassifizierung: `.devin/workflows/agent-process-inbox.md`, `agent-system/instruction-budget-policy.md`, `skill-policy.md`, `agent-system/workflows/README.md` (stale `.windsurf/`-Altlasten aus Onboarding), `agent-system/agents/license/README.md` (→ explizit preserve), `agent-system/subagent-profil-template.md` (damals untracked → gehört in Opt-in-Liste).
**Status:** in OWS im echten Lauf entschieden mitbereinigt (Mensch-Entscheid B3). Paket-Template sollte „Manifest-Vollständigkeits-Check" als Erzeugungs-Schritt bekommen.

### P-4: Identitätszeile Lifecycle-Meta-Agenten
Bootstrap-`update/AGENTS.md` sagt „des KI-Agenten-Frameworks" — für den quell-übergreifenden Update Agent plausibel richtig, aber das Substitutions-Register behandelt Meta-Agenten nicht explizit.
**Empfehlung:** Register-Regel „Lifecycle-Meta-Agenten behalten Framework-Identität".

### P-5: Trailing-Space-Rauschen
≥10 Quell-Dateien enthalten Trailing-Spaces an der Wiki-Pfad-Zeile → Diff-Noise in Ist-Stand-Prüfung.
**Empfehlung:** quellseitiger Whitespace-Cleanup (kleiner Commit).

### P-6: Verifikations-Abschnitt nicht dry-run-tauglich
Paket-Verifikation ist auf echten Lauf zugeschnitten; Dry-Run-Modus hat keinen benannten Verifikations-Teilschritt (ad hoc gehandhabt).
**Empfehlung:** Template/Paket-Schema um „Verifikation im Dry-Run: Diff-Vollabgleich je Manifest-Eintrag" ergänzen.

## Positive Befunde
Vier-Klassen-Modell, Bootstrap-Idempotenz (add vorhanden+identisch → no-op), Baseline-Vergleich via `316876a`, Zwei-Kopien-Mailbox, Opt-in-Disziplin — funktionieren wie designed.

## Status
Registriert 2026-10-25 (Quell-Orchestrator). P-1/P-2/P-3/P-4/P-6 → GCR-Kandidaten (voraussichtlich ein gebündelter Update-Mechanismus-GCR). P-5 → direkter Cleanup-Commit möglich. OWS-Seite: echter Lauf auf `chore/framework-update-v1.0` mit Opt-in + Konflikt-Auflösung entschieden — läuft.

## Nachtrag echter Lauf (T-UPD-002, 2026-10-25, OWS TaskResult `20261025-222700`)

- **P-1 live-verschärft:** Quell-HEAD driftete während des Laufs weiter (`8c14c3b`→`bda99a7`); das Assignment pinnte bereits einen überholten Stand. Empfehlung: Paket/Prozedur sollte „Quell-HEAD zum Laufzeitpunkt" als Referenz führen.
- **P-7 (neu):** Opt-in-Dateiliste ist Momentaufnahme — die GCR-007-Welle-1-Profile kamen nach Assignment-Erzeugung dazu. Empfehlung: Paket sollte Opt-in-Listen als „momentaner Feature-Bestand" markieren oder eine Pattern-Regel (`kiaf-*`) definieren.
- **P-8 (neu):** Quell-Dateien tragen Trailing-Spaces an Mailbox-Pfad-Zeilen → `git diff --check`-Verletzungen beim replace; in OWS durch Strippen gelöst (inhaltlich no-op). Ergänzt P-5 (gleiche Klasse, anderes Symptom).
- **Kleinbefund:** `handoff-prompt-template.md` enthielt stale Plattform-Referenz „Windsurf aktiviert dort die AGENTS.md" — im OWS-Merge zu „Devin" korrigiert; quellseitig prüfen.
- **Status:** echter Lauf umgesetzt — OWS-Commit `85a9b3b` auf `chore/framework-update-v1.0` gepusht; Sync-Kandidaten GCR-002/003 + GCR-004/005/006/007 im Quell-sync-log auf `umgesetzt` gesetzt (2026-10-25).
