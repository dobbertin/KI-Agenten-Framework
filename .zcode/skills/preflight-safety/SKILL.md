---
name: preflight-safety
description: Unterstützt sichere Preflight-Prüfungen vor Datei-, Git-, GitHub- oder Wiki-Aktionen im KI-Agenten-Framework.
---

# Preflight Safety Skill

## Zweck

Nutze diesen Skill, wenn eine Aktion Pfade, Dateien, Git, GitHub oder das Obsidian LLM-Wiki betrifft.

## Schritte

1. Lies `agent-system/runtime-context.md`.
2. Lies `agent-system/preflight-checklist.md`.
3. Bestimme den Zielkontext:
   - Produkt-Repository
   - Obsidian LLM-Wiki
   - GitHub Repository
4. Prüfe, ob der Zielpfad erlaubt ist.
5. Bei Git immer `git -C` mit dem Produkt-Repository-Pfad verwenden.
6. Stoppe, wenn das erkannte Git-Root nicht das Produkt-Repository ist.
7. Prüfe, ob menschliche Freigabe erforderlich ist.

## Ergebnis

Gib aus:

- geprüfter Zielpfad
- erkannter Kontext
- Risiken
- Freigabebedarf
- nächster sicherer Schritt
