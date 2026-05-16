# Instruction Budget Policy

## Zweck

Diese Policy begrenzt und kontrolliert die Kontextgröße und Regelmenge, die Agenten verarbeiten müssen.

Ziel ist, dass Agenten effizient arbeiten und nicht durch übermäßig lange Regeldateien überlastet werden.

## Grundregel

Kurze Regeln sind bessere Regeln.

Lange Regeldateien verschlechtern die Aufmerksamkeit des Agenten und führen zu ignorierten Inhalten.

Zu strikte Limits erzeugen Scheinschulden.

## Limits

Richtwerte (Ziel) und harte Grenzen:

- Root `AGENTS.md`: Ziel maximal 220 Zeilen, harte Grenze 260 Zeilen
- `agent-system/AGENTS.md`: Ziel maximal 120 Zeilen, harte Grenze 160 Zeilen
- agentenspezifische `AGENTS.md`: Ziel maximal 250 Zeilen, harte Grenze 320 Zeilen
- Windsurf Workflows: unter 12.000 Zeichen
- Skills `SKILL.md`: Ziel maximal 120 Zeilen; umfangreiche Ressourcen in zusätzliche Skill-Dateien auslagern
- Policies: so kurz wie möglich, aber vollständig genug

## Auslagerung

Wenn eine Datei zu lang wird, prüfe:

1. Policy
2. Workflow
3. Skill
4. Dokumentation
5. Obsidian LLM-Wiki

Auslagerungsziele:

- verbindliche Regeln -> Policy
- manuell gestartete Abläufe -> Workflow
- wiederverwendbare Fähigkeiten mit Ressourcen -> Skill
- Erklärungen und Hintergründe -> Dokumentation
- Begründungen, Learnings und Langzeitwissen -> Obsidian LLM-Wiki

## Governance-Prüfung bei Überschreitung

### Agenten-AGENTS.md über 250 Zeilen

Der KI-Governance Agent führt ein Review durch und prüft:

- ob Inhalte in Policy, Workflow, Skill, docs oder Obsidian-Wiki ausgelagert werden sollten
- ob die Überschreitung gerechtfertigt ist
- ob Konsistenzprobleme entstehen würden

### Agenten-AGENTS.md über 320 Zeilen

- Governance Change Request erstellen
- Auslagerungsempfehlung verpflichtend dokumentieren
- menschliche Entscheidung einholen
- keine größere Umstrukturierung ohne Freigabe

### Root-AGENTS.md über 260 Zeilen

- Governance Change Request erstellen
- Auslagerung in Policies oder Workflows prüfen
- menschliche Entscheidung einholen

## Verboten

Agenten dürfen nicht:

- Regeln einfach nur kürzen, um unter ein Limit zu fallen
- wichtige Regeln bei Kürzung verlieren
- Limits heimlich ändern
- Auslagerungen ohne Konsistenzprüfung vornehmen
- Scheinschulden durch zu strikte Limits erzeugen

## Abschlussregel

Effizienz durch Kürze.

Kürze durch klare Trennung von AGENTS.md, Policy, Workflow, Skill und Wiki.

Realistische Limits verhindern, dass Regeln ignoriert oder heimlich umgangen werden.
