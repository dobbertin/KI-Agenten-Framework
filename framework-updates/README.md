# framework-updates/

Versionierte Framework-Update-Pakete (`update-vX.Y.md`) — committed, kumulativ, Target-State-Manifest.

Rechtsgrundlage: GCR-2026-10-25-006 (Accepted adapt). Template + Regeln: `agent-system/framework-update-prompt-template.md`. Owner: Update Agent (`agent-system/agents/update/`).

## Prinzip

- Eine Datei je Framework-Version, kanonisch im Quell-Repo.
- Das Manifest beschreibt den **Soll-Zustand** der Version — Versionssprünge sind skip-sicher (kein Zwischenpaket nötig).
- Kumulatives Changelog: jedes Paket enthält alle Zwischenversionen.
- Aktivierung im Zielprojekt: kurzer **Trigger-Prompt** im Orchestrator-Chat → Ziel-Orchestrator erzeugt TaskAssignment → Update Agent liest Paket + Quell-Dateien direkt.
