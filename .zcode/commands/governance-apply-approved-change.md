---
description: "Setzt eine genehmigte Governance-Änderung um."
---

# Governance Apply Approved Change

## Description

Setzt eine genehmigte Governance-Änderung um.

Invocation:

`/governance-apply-approved-change`

## Voraussetzungen

Dieser Workflow darf nur genutzt werden, wenn eine explizite menschliche Freigabe vorliegt.

## Schritte

1. Lies die genehmigte Entscheidung.
2. Prüfe betroffene Dateien.
3. Erstelle Backups unter `_archive/backups-YYYYMMDD-HHMMSS/`.
4. Wende nur die genehmigten Änderungen an.
5. Prüfe Markdown-Fences.
6. Prüfe Pflichttexte.
7. Dokumentiere geänderte Dateien.
8. Empfiehl Git Commit, aber führe keinen Commit ohne Freigabe aus.

## Sicherheit

Ohne menschliche Freigabe sofort stoppen.
