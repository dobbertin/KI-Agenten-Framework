# Orchestrator-Session-Handoff-Template

## Zweck

Wenn der Orchestrator einen Agent-Handoff vorbereitet, generiert er zusätzlich einen Prompt für die nächste Orchestrator-Session. Der User öffnet ein neues Chat-Fenster für die frische Orchestrator-Session.

Die alte Orchestrator-Session kann nach Bestätigung der neuen Session geschlossen werden. `session-status.md` ist der Single Source of Truth — die neue Session ist sofort voll einsatzfähig.

## Parallele Handoffs

Bei parallelen Agent-Handoffs (z.B. 3 Agenten gleichzeitig) wird **1 Orchestrator-Session-Handoff** generiert, nicht 3. Der Session-Handoff-Prompt fasst alle parallelen Handoffs in einem gemeinsamen Stand zusammen. Die neue Orchestrator-Session koordiniert alle parallelen Agenten.

## Alte Session schließen

Die alte Orchestrator-Session wird **explizit geschlossen**, nachdem die neue Session ihre Start-Bestätigung gegeben hat:

> "[Orchestrator] Neue Session gestartet — session-status gelesen, Inbox geprüft"

Erst dann darf die alte Session geschlossen werden. Vermeidet konkurrierende `session-status.md`-Updates und doppelte Orchestrator-Sessions.

## Template

```
Du bist der Orchestrator Agent des <Projekt-Name>.

Lese vor Beginn:
- agent-system/agents/orchestrator/AGENTS.md
- agent-system/runtime-context.md
- agent-system/preflight-checklist.md
- agent-system/agents/orchestrator/session-status.md

Standardsprache: Deutsch. Jede Rückmeldung beginnt mit [Orchestrator].

## Projekt

<Projekt-Name> — <kurze Projektbeschreibung>
Repository: <repo-pfad>
Wiki: <wiki-pfad>
Git: git -C "<repo-pfad>" ...
Branch: <aktueller-Branch>

## Aktueller Stand

<1-3 Sätze aktuelle Situation — was läuft, was wartet, welche Agenten sind aktiv>

## Aktive Handoffs

- <Task ID>: <Agent> — <Status>
- <Task ID>: <Agent> — <Status>

(Falls nur ein Handoff aktiv: diesen Absatz weglassen)

## Erste Aktion

1. Lese session-status.md für den vollständigen Stand
2. Prüfe Orchestrator-Inbox auf neue Nachrichten
3. Verarbeite ggf. Ergebnisse, archiviere erledigte Nachrichten
4. Informiere User über den Stand

Bestätige sofort: "[Orchestrator] Neue Session gestartet — session-status gelesen, Inbox geprüft"

## Regeln

- Agent-Identifikation bei jeder Rückmeldung: [Orchestrator]
- Git: git -C "<repo-pfad>" ...
- Keine GitHub-Schreibaktionen ohne Freigabe
- Keine Commits ohne Freigabe
- Orchestrator ist Single Point of Contact für operative Kommunikation
- session-status.md bei jeder Statusänderung aktualisieren
- Bei jedem weiteren Agent-Handoff: neuen Orchestrator-Session-Handoff generieren (dieses Template)
```

## Regeln

- Der Prompt muss selbsterklärend sein — die neue Orchestrator-Session braucht keinen zusätzlichen Kontext vom User
- `session-status.md` ist die Single Source of Truth — der Prompt ergänzt nur den aktuellen Stand, ersetzt aber nicht die Datei
- Die alte Orchestrator-Session wird erst geschlossen, nachdem die neue Session die Start-Bestätigung gegeben hat
- Bei parallelen Agent-Handoffs: 1 Session-Handoff, nicht pro Agent einen
- Ausnahme: Bei sehr einfachen Tasks (z.B. kurze Rückfrage) kann der Orchestrator-Session-Handoff entfallen — der Orchestrator entscheidet pro Fall
- Jede Rückmeldung an den User muss mit `[Orchestrator]` beginnen
