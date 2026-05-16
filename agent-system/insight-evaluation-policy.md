# Insight Evaluation Policy

## Zweck

Diese Policy definiert, wie agentenübergreifende Erkenntnisse bewertet und verteilt werden.

## Grundregel

Jede relevante Erkenntnis eines Agenten muss geprüft werden:

- Wer benötigt diese Erkenntnis?
- Ist sie nur für einen Agenten relevant?
- Ist sie für mehrere Agenten relevant?
- Ist sie global relevant?
- Ist sie Root-AGENTS.md-relevant?
- Ist sie Workflow- oder Policy-relevant?
- Muss sie ins Obsidian `agent-knowledge-wiki`?
- Muss der Mensch entscheiden?

## Erkenntnistypen

Verwende diese Typen:

- `AgentLearning`
- `FrameworkLearning`
- `WorkflowLearning`
- `RuleConflict`
- `MissingRule`
- `MissingWorkflow`
- `RepeatedMistake`
- `PreflightFinding`
- `KnowledgeRoutingFinding`
- `SecurityFinding`
- `DSGVOFinding`
- `GitHubProcessFinding`
- `DocumentationFinding`

## Bewertungsfragen

Der KI-Governance Agent muss prüfen:

- Ist die Erkenntnis belegt?
- Welche Quelle gibt es?
- Welche Agenten sind betroffen?
- Welche Dateien oder Workflows sind betroffen?
- Muss ein Agent informiert werden?
- Muss eine Policy geändert werden?
- Muss ein Workflow geändert werden?
- Muss eine AGENTS.md geändert werden?
- Muss Root AGENTS.md geändert werden?
- Muss ein Governance Change Request erstellt werden?
- Ist menschliche Freigabe erforderlich?

## Verteilung

Wenn ein Agent die Erkenntnis benötigt, erstelle eine Nachricht an dessen Inbox.

Wenn mehrere Agenten betroffen sind, erstelle je Agent eine gezielte Nachricht.

Wenn die Erkenntnis global relevant ist, erstelle einen Governance Change Request.

Wenn die Erkenntnis wiederverwendbar ist, erstelle eine `KnowledgeIngestRequest` an den Knowledge Agent.

## Root-Relevanz

Eine Erkenntnis ist Root-relevant, wenn sie alle Agenten betrifft oder eine globale Pflichtregel verändert.

Root-relevante Änderungen benötigen menschliche Freigabe.

## Umsetzung

Der KI-Governance Agent darf Änderungen nur umsetzen, wenn:

- eine explizite menschliche Freigabe vorliegt
- oder ein Governance Change Request akzeptiert wurde

Ohne Freigabe wird nur bewertet, dokumentiert und vorbereitet.

## Abschlussregel

Erkenntnisse werden nicht nur gesammelt.

Sie werden bewertet, geroutet und kontrolliert umgesetzt.
