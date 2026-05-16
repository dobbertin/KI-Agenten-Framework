# Wiki Ingest Procedure

## Zweck

Diese Prozedur beschreibt, wie der Knowledge Agent Wissen aus einer KnowledgeIngestRequest in das Obsidian LLM-Wiki übernimmt.

## Wichtig

Diese Prozedur darf Obsidian nur ausführen, wenn der aktive Agent der Knowledge Agent ist.

## Schritte

1. Lies die KnowledgeIngestRequest vollständig.
2. Identifiziere das Ziel-Wiki:
   - `project-wiki`
   - `domain-wiki`
   - `agent-knowledge-wiki`
3. Erstelle eine unveränderte Quellkopie im Ziel-Wiki:
   - Für verarbeitete Agenten-Nachrichten: `raw/sources/agent-messages/`
   - Für neue oder noch nicht verarbeitete Quellen: `raw/inbox/`
4. Lies den relevanten `wiki/index.md`.
5. Lies betroffene Wiki-Seiten.
6. Aktualisiere bestehende Seiten oder erstelle neue.
7. Bewahre Quellenreferenzen.
8. Markiere Annahmen und Unsicherheit.
9. Aktualisiere `wiki/index.md` bei Bedarf.
10. Füge einen Eintrag an `wiki/log.md` an.
11. Setze den Nachrichtenstatus auf `done`.
12. Verschiebe die verarbeitete Nachricht nach `archive/`.

## Regel

Kein anderer Agent darf diese Prozedur ausführen.

Nur der Knowledge Agent.
