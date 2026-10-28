---
name: github-hygiene
description: Unterstützt sichere Git- und GitHub-Hygiene inklusive git -C, verbotenen Dateien, Commit-/Push-Prüfung und Repository-Sicherheit.
---

# GitHub Hygiene Skill

## Zweck

Nutze diesen Skill bei Git- oder GitHub-Aufgaben.

## Schritte

1. Lies `agent-system/agents/github/AGENTS.md`.
2. Lies `agent-system/runtime-context.md`.
3. Nutze für Git-Kommandos ausschließlich `git -C`.
4. Prüfe:
   - Git Top-Level
   - Branch
   - Remote
   - Working Tree
   - staged files
   - verbotene Dateien
5. GitHub-Schreibaktionen nur nach menschlicher Freigabe.

## Verbotene Inhalte

Nicht committen:

- `_archive/`
- `project-wiki/`
- `domain-wiki/`
- `agent-knowledge-wiki/`
- `.env`
- Secrets
- Tokens
- Backup-Dateien

## Ergebnis

Gib aus:

- Repository-Zustand
- Risiken
- erlaubte nächste Aktion
- Freigabebedarf
