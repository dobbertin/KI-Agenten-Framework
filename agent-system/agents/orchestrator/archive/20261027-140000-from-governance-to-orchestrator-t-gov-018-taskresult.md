# Agent Message: TaskResult — T-GOV-018 GCR-2026-10-27-008 OWS Sync-back Bundle Review

## Metadata

- Message ID: 20261027-140000-from-governance-to-orchestrator-t-gov-018-taskresult
- Conversation ID:
- Task ID: T-GOV-018
- Message Type: TaskResult
- Source Agent: KI-Governance Agent
- Target Agent: Orchestrator Agent
- Created: 2026-10-27 14:00
- Priority: high
- Status: done
- Human Approval Required: yes (GCR-Entscheid je Paket-Baustein + B-8-Bedingungen)
- Source Outbox Path: agent-system/agents/governance/outbox/
- Target Inbox Path: agent-system/agents/orchestrator/inbox/
- Related Message ID: 20261027-143000-from-orchestrator-to-governance-gcr008-sync-back-bundle-review

## Context

Governance-Review von `agent-system/governance-change-requests/GCR-2026-10-27-008-ows-sync-back-bundle.md` (Batch-GCR, 14 Sync-Kandidaten aus OWS in Paket A/B). Prüfgegenstände: B-7-6-Batch-Deckung, B3-Opt-in-Logik, Ausklammerungen, Regelkonflikte gegen Quell-Regelwerk, Umsetzungsrisiken, OQ B3-Charakter. Direktverifikation: Quell-Policies gelesen + OWS-Zielversionen als Referenz (`D:\Arbeit\Open Workspace Stack\agent-system\`, `.devin/skills/agent-message-routing/`, `.gitignore`, GCRs 016/022).

## Ergebnis / Findings

### Gesamturteil

**Accepted adapt** für GCR-008 als Ganzes — Paket A gesamt und alle B-Bausteine tragfähig, aber verbindliche Bedingungen B-8-1..B-8-14 vor Umsetzung. Drei Affected-Files-Lücken und eine Konzept-Änderung (§Versionierung) gefunden, die der GCR nicht benennt.

### Urteil je Baustein

| Baustein | Urteil | Kern-Bedingungen |
|---|---|---|
| Paket A gesamt | **adopt (adapt)** | atomare Edit-Welle (B-8-1), §Versionierung-Amendment (B-8-4), Genericisierung (B-8-10) |
| A1 Mailbox-Paket (016+017+026) | adopt (adapt) | B-8-1, B-8-2, B-8-3, B-8-4, B-8-5 |
| A2 Template-Bündel (020+021+029) | adopt (adapt) | B-8-6 (Feld-Verschiebung Task-Klasse/Git-Freigabe), B-8-10 |
| A3 improvement-backlog (022) | adopt (adapt) | B-8-7 (runtime-context + Umgebungsfakten-Routing mitnehmen), leeres Register |
| A4 Session-Start-Archivierung (016) | adopt (adapt) | B-8-8 (nur mit orchestrator/AGENTS.md-Umbau, Budget) |
| B1 agent-workflow-chains (023) | adopt (adapt) | B-8-6, B-8-9, B-8-10 (OWS-Spezifika, Delegations-Marker konditional) |
| B2 Budget-Schärfung (025-Teil) | adopt | B-8-10 (`.devin`→`.windsurf`-Substitution) |
| B3 git-delegation-policy (027) | adopt (adapt) | B-8-11 (Dormant-Header + konditionale Referenzen); OQ-Antwort unten |
| B4 Subagent-Paket (018/019/028) | adopt (adapt) | B-8-2 (kiaf-explore/AGENTS.md-Lücke), B-8-12 (Drift-Check), B-8-13 (Migrations-Status nicht kopieren) |
| B5 Fehlversuch-Recherche-Gate (031-B1) | adopt | B-8-10 (GCR-Referenzen generisieren); sonst 1:1 übernehmbar |
| B6 Bug-Fixes (Repo-Audit) | adopt | verifiziert: onboarding-Punkt 16 fehlt tatsächlich; stale Referenz = handoff-template Z.170 „Windsurf aktiviert" → plattformneutral formulieren |

Kein Baustein rejected.

### Regelkonflikt-Check (dokumentiert)

**Gefundene Konflikte/Lücken:**

1. **§Versionierung vs. .gitignore-Negationen (R3)** — `agent-communication-policy.md` sagt „Im Framework-Produkt werden konkrete Nachrichten nicht committed". Die OWS-Negationsmuster committed `*-taskassignment-*`, `*-taskresult-*`, `*-reviewrequest-*`, `*-addendum-*` — wenn sie in die Quell-`.gitignore` wandern, gelten sie auch im Quell-Repo selbst. Das ändert das Repo-Verhalten (Action-Typen werden künftig committed). Fachlich sinnvoll (Audit-Trail, dogfooding der R2-Recovery — T-GOV-007/017-Verluste wären committed statt weg), aber §Versionierung braucht eine Amend-Zeile und der Mensch sollte das Commit-Verhalten des Quell-Repos ausdrücklich bestätigen.
2. **Selbst-Archivierungs-Flip deckt mehr Dateien als gelistet** — `agent-system/agents/kiaf-explore/AGENTS.md` (Z.13: „markierst/verschiebst du nicht — der Orchestrator archiviert") ist **nicht** in den Affected Files des GCR, enthält aber die zu flippende Altregel. Ebenfalls betroffen (gelistet): subagent-orchestration-policy Schritt 3+5, comm-policy §Subagent-Tasks, orchestrator/AGENTS.md §Inbox-Verarbeitung, subagent-profil-template + alle 8 Profil-Paare.
3. **runtime-context.md fehlt in Affected Files** — die OWS-IMPL von GCR-022 trug dort die 1-Zeilen-Turnus-Notiz unter „Required Preflight" ein; gehört zu A3.
4. **Dangling-Reference-Risiko bei Teilumsetzung** — OWS-`message-template.md` trägt `Task-Klasse:` (→ `agent-workflow-chains.md`, B1) und `Git-Freigabe:` (→ `git-delegation-policy.md`, B3). Landet A2 vor B1/B3, referenziert das Template nicht-existente/inaktive Regime. Lösung: beide Felder in die B-Wellen verschieben (siehe B-8-6).
5. **Namenskonvention inkonsistent im Quell-Bestand** — `subagent-profil-template.md` nutzt Suffix-Form (`...-<task-id>-taskresult`), OWS-Ziel ist Infix (`...-taskresult-<taskid>-<topic>`). Der Wechsel auf Infix ist gewollt (OWS `message-routing-checklist.md` normiert Infix); Quell-Altbestand ohne Typ-Token bleibt per OWS-Regel gültig/ignored. Die OWS-Suffix-Negationsmuster (IB-003-Fix) sollten trotzdem mit übernommen werden — robuste Persistenz auch für Suffix-Form.
6. **`addendum`-Typ ist kein gelisteter Message-Type** — OWS-`.gitignore` persistiert `*-addendum-*`, aber weder Quell- noch OWS-comm-policy führen `Addendum` in der Message-Types-Liste. Beim Sync entweder `Addendum` als Typ aufnehmen (empfohlen — operationalisiert R1-Korrektur „neue Nachricht mit Related Message ID") oder die Negation weglassen.
7. **orchestrator/AGENTS.md Budget-Kollision** — Quelle ~179/180 Z. (T-EXP-001). A4-Ausbau + Gegenprobe-Formulierung sprengen die Hartgrenze; nach B2 greift zusätzlich die 170er-Sperre (keine Netto-Zuwächse ab 170). Nur lösbar durch den OWS-Umbau der Datei (124 Z.: Chains-Pointer ersetzt Inline-QS-Tabelle/Workflow-Chains/Task-Queue-Blöcke, Pflichtlektüre-Marker) — also Kopplung A4↔B1↔B2.

**Keine Konflikte mit:** Orchestrator-as-Hub (unverändert), Governance-Direktkanal (unverändert), subagent-orchestration-policy Grundmodell (Inbox-First, Fallback-Katalog, Profil-Governance — Erweiterungen sind additiv), delivery-model Grundstruktur (OWS-Version ist echte Obermenge), instruction-budget Limits-Tabelle (170er-Sperre < 180er-Hartgrenze, konsistente Leiter), delivery-model „kein done-Ordner", Retry-Regime (Recherche-Gate adressiert andere Ebene — OWS-Text enthält explizite Abgrenzung M-031-3), Projekt-Modus Opt-in/Opt-out (unberührt).

### Umsetzungs-Risiken

- **Paket A ist faktisch untrennbar in einer Edit-Welle**: delivery-model (R1/R2/R2b/Absenz/Verschiebe/Selbst-Archivierung) ↔ comm-policy (Naming, Forbidden-Behavior, Subagent-Tasks-Absatz) ↔ message-id-rules ↔ routing-checklist ↔ message-template File-Naming ↔ `.gitignore` ↔ completion-checklist §11/§13 ↔ subagent-policy + Profil-Flip. Jede Teillandung erzeugt temporäre Widersprüche (z.B. delivery-model beschreibt Selbst-Archivierung, subagent-policy verbietet sie noch).
- **Genericisierung ist der Hauptfehlerraum**: OWS-Texte enthalten `d:\Arbeit\Open Workspace Stack`, NUC/Dell-Hosts, `server-operations-policy.md` (in Quelle nur als `-template` vorhanden), deploy-status-registry, `docs/runbooks/betriebs-abschluss-checkliste.md`, Parallel-Limit 5 (Quelle: 3!), OWS-GCR-Nummern als Rechtsgrundlage, Migrations-Status-Block mit OWS-Stand, `.devin/` statt `.windsurf/`, Wiki-Pfad Open-Workspace-Stack. Alles in Quell-Texten zu substituieren/streichen.
- **B3-Missverständnis-Risiko**: kopierte OWS-Policy ist „aktiv" formuliert („Stehende Delegation"). Ohne Dormant-Header + konditionale Referenzen entsteht De-facto-Autonomie durch Hintertür.
- **live-ops-deploy-Klasse in B1**: verweist auf Ops-Regime-Artefakte, die in der Quelle nicht existieren — muss als konditionale Klasse formuliert werden (nur in Projekten mit instanziierter server-operations-policy).

### Bedingungen (verbindlich vor Umsetzung)

- **B-8-1 (Atomare Welle Paket A)**: A1+A2+A4 in einer koordinierten Edit-Welle umsetzen — keine Teilcommits, die widersprüchliche Zwischenstände hinterlassen (delivery-model ↔ comm-policy ↔ Naming ↔ .gitignore ↔ Selbst-Archivierungs-Flip). Danach Validator-Lauf (`scripts/validate-framework.ps1`) + Drift-Check `.agents/`↔`.devin/`.
- **B-8-2 (Affected-Files-Ergänzung)**: `agent-system/agents/kiaf-explore/AGENTS.md` (Selbst-Archivierungs-Altregel Z.13) und `agent-system/runtime-context.md` (Turnus-Notiz aus GCR-022-IMPL) in den Scope aufnehmen.
- **B-8-3 (Naming-Konsistenz)**: Infix-Form `...-<msgtype>-<short-topic>` in comm-policy §Message File Naming, message-id-rules.md, message-template File-Naming-Header und subagent-profil-template vereinheitlichen; OWS-Suffix-Negationen (`*-taskresult.md`, IB-003-Fix) zusätzlich übernehmen; `Addendum` als Message-Type in comm-policy aufnehmen (operationalisiert R1-Korrekturweg) — Alternativ-Disposition: `*-addendum-*`-Negation weglassen, Mensch entscheidet.
- **B-8-4 (§Versionierung-Amendment)**: comm-policy §Versionierung um eine Zeile ergänzen: handlungspflichtige Typen (taskassignment, taskresult, reviewrequest, addendum) mit Typ-Token werden committed (Negationsmuster), Info-Notizen bleiben ignored. Mensch bestätigt ausdrücklich, dass das Quell-Repo selbst diese Typen persistiert.
- **B-8-5 (Selbst-Archivierungs-Flip konsistent)**: an allen 6 Stellen gleichzeitig — subagent-policy Schritt 3+5 (Selbst-Archivierung + Orchestrator-Gegenprobe), comm-policy §Subagent-Tasks, orchestrator/AGENTS.md §Inbox-Verarbeitung, subagent-profil-template, 8 Profil-Paare, kiaf-explore/AGENTS.md.
- **B-8-6 (Feld-Verschiebung)**: `Task-Klasse:`-Feld in message-template erst mit B1 ausliefern; `Git-Freigabe:`-Feld erst mit B3 — beide Felder referenzieren Dateien, die sonst nicht existieren/inaktiv sind. `Erwartetes TaskResult-Namensmuster` + §Mensch-Action-Items + File-Naming-Header + Pfadkonvention bleiben in A2.
- **B-8-7 (A3-Vollständigkeit)**: improvement-backlog.md als **leeres** Register (Format, Wer-schreibt, Turnus-Definition, Review-Log leer) — keine IB-001..009-Inhalte. self-improvement-policy-Sektion „Wiederkehrende Reibung **und Umgebungsfakten**" vollständig übernehmen (Umgebungsfakten-Routing ist generisch: runtime-context als Pflichtlektüre-Ort). runtime-context.md: 1-Zeilen-Turnus-Notiz.
- **B-8-8 (orchestrator/AGENTS.md-Umbau statt Patch)**: A4 nicht als Zeilen-Append auf die 179-Z.-Datei, sondern Umbau auf die OWS-Struktur (~124 Z.): QS-Trigger-Tabelle + Workflow-Chains + Task-Queue-Disziplin + Retry-Verfahren durch Chains-Pointer/Pflichtlektüre-Modell ersetzen, Session-Start-Ablauf (GCR-016 Kompaktform, in OWS beschlossen) einbauen. OWS-Spezifika dabei substituieren (Parallel-Limit 3 behalten, Git-Pfad, git-delegation-Verweis konditional). Koppelt A4 an B1+B2 — Reihenfolge-Empfehlung: B1-Datei und B2-Schärfung können vor der AGENTS.md-Landung liegen, die Datei selbst schließt die Welle.
- **B-8-9 (chains-Matrix generisch)**: `live-ops-deploy`-Klasse konditional formulieren („nur in Projekten mit Ops-Klassen-Regime / instanziierter server-operations-policy"); `[Mensch: Commit]`-Glieder als echte Freigabe-Punkte stehen lassen mit Vermerk „unter aktivem Git-Delegations-Regime (Opt-in) automatisiert" — nicht „automatisiert" wie in OWS; `operator`-Nachpflege-Glied ohne deploy-status-registry/Runbook-Pfad formulieren; Registry: `chain-role:`-Pflichtfeld in **allen** Einträgen in einem Edit nachziehen (kein Teilstand).
- **B-8-10 (Substitutions-Register Pflicht)**: Vor jeder Edit-Welle Substitutions-Register analog Onboarding-Regel: `.devin/`→`.windsurf/` (Skill-/Workflow-Pfade), `d:\Arbeit\Open Workspace Stack`→`D:\Arbeit\KI-Agenten-Framework`, OWS-GCR-Nummern→`GCR-2026-10-27-008`, NUC/Dell→generische Host-Platzhalter, `server-operations-policy.md`→`-template` bzw. konditional, Parallel-Limit 5→3, Migrations-Status-Block→Quell-Stand (Welle 1 registriert, Verifikation ausstehend; Welle 2 nicht vorhanden), OWS-Wiki-Pfad→Quell-Wiki. Abschluss: Verifizierungs-Grep auf Reste (`Open Workspace Stack`, `NUC`, `Dell`, `GCR-2026-1*`, `.devin/` in Policies).
- **B-8-11 (B3 dormant, siehe OQ)**: `git-delegation-policy.md` als normale Policy-Datei anlegen mit Dormant-Header („Geltung: Opt-in — im Quell-Repo nicht aktiv; Aktivierung pro Projekt per GCR/Mensch-Entscheid, pro Task via `Git-Freigabe:`-Feld"); alle Referenzen (chains, handoff-template, subagent-policy §Grenzen, orchestrator Ask-First) konditional formulieren. Die Subagent-Ausschluss-Regel („Delegation gilt nicht für Subagenten") darf aktiv formuliert bleiben — sie ist Restriktion, keine Gewährung.
- **B-8-12 (Drift-Check-Pflicht)**: Nach jeder Welle `diff` `.agents/agents/*.md` ↔ `.devin/agents/*.md` (Identität aller 8 Paare) + Validator-Lauf; Ergebnis im IMPL-TaskResult dokumentieren.
- **B-8-13 (kein OWS-Status-Import)**: Migrations-Status-Block in subagent-orchestration-policy nicht 1:1 kopieren — Quell-Stand formulieren (Welle 1: 7 Profile registriert, Produktiv-Verifikation ausstehend; Welle 2/3 nicht existent — explizit ausgeklammert).
- **B-8-14 (Follow-up-Disziplin)**: Je Baustein landet das Urteil + evtl. Abweichungen von der OWS-Vorlage als Dokumentations-Vermerk im GCR (Batch-Traceability); nach IMPL: Validator + Drift-Check + kurzer Verifikations-Spawn (z.B. kiaf-explore) auf Konsistenz der Referenzen.

### OQ-Antwort: B3 als Opt-in-Template oder normale Policy?

**Empfehlung: normale Policy-Datei `agent-system/git-delegation-policy.md` mit Opt-in-/Dormant-Klausel — KEIN `-template`-Suffix.**

Begründung:

1. Das Template-Muster (`server-operations-policy-template.md`) existiert, weil der Inhalt projektspezifisch instanziiert werden muss (Hosts, Whitelists, Ops-Klassen, Topologie). `git-delegation-policy.md` hat **keine** projektspezifischen Platzhalter — Inhalt ist generisch und final; die einzige Variable ist die Geltung (aktiv/inaktiv), nicht der Inhalt.
2. Ein `-template`-Suffix signalisiert „beim Onboarding zu befüllen" — hier gibt es nichts zu befüllen; die Datei würde wortgleich kopiert. Falsches Signal, doppelte Pflege.
3. Der Dormant-Zustand gehört in die Datei selbst: Header-Klausel „Geltung: Opt-in — nicht aktiv im Quell-Repo; Aktivierung pro Projekt (GCR/Mensch) bzw. pro TaskAssignment (`Git-Freigabe:`-Feld)". Das macht die Policy self-contained — kein externer Status nötig.
4. Ergänzend (empfohlen, nicht blockierend): Aufnahme in die Onboarding-Kopierliste als **optionales** Kopiergut mit Hinweis „Opt-in-Regime — nur kopieren/aktivieren bei Bedarf" dokumentieren (docs/onboarding-*.md).

### Bewertung der Ausklammerungen

- **Welle-2-Profile**: korrekt — in der Quelle existieren sie nicht, und die Welle-1-Verifikation steht selbst noch aus (Registry). OWS-Beleg (IB-002 gelöst, produktive Nutzung belegt) stützt spätere Migration — jetzt nicht Teil des Syncs.
- **GCR-024-Thema (Session-Handoff-Ökonomie)**: korrekt — in OWS selbst unentschieden (IB-004 deferred); würde eine offene Frage importieren.
- **Parallel-Limit-Wert**: korrekt — projekt-anpassbarer Wert (OWS 5 / Quelle 3); bei Genericisierung Quell-Wert 3 behalten.
- **OWS-P2/P3 (common-rules-Auslagerung) aus B2**: korrekt — in OWS selbst unvollendet; B2 beschränkt sich auf die fertigen Bausteine.

## Related Files

- agent-system/governance-change-requests/GCR-2026-10-27-008-ows-sync-back-bundle.md
- Quell-Referenzen: agent-communication-policy.md, instruction-budget-policy.md, subagent-orchestration-policy.md, self-improvement-policy.md, message-template.md, handoff-prompt-template.md, completion-checklist.md, agent-registry.md, research-and-escalation-policy.md, server-operations-policy-template.md, .gitignore, agents/{kiaf-explore,onboarding}/AGENTS.md, .windsurf/skills/agent-message-routing/*
- OWS-Referenzen (nur gelesen): agent-workflow-chains.md, git-delegation-policy.md, improvement-backlog.md, agent-communication-policy.md, subagent-orchestration-policy.md, message-template.md, handoff-prompt-template.md, instruction-budget-policy.md, research-and-escalation-policy.md, completion-checklist.md, agents/orchestrator/AGENTS.md, .gitignore, .devin/skills/agent-message-routing/*, GCR-016, GCR-022

## Affected Files

Keine — Review-Task (Ergebnis = diese Nachricht + Zustellkopie).

## Knowledge Routing

agent-system (Review-Methodik-Befund: „Affected-Files-Lücken durch Referenz-Grep auf geflippte Regeln aufdecken" — wiederverwendbar für künftige Sync-GCRs; kein separater KIR nötig, implizit in dieser Message)

## Source / Evidence

- T-EXP-001/002 TaskResults (kiaf-explore outbox + orchestrator archive)
- Direktlektüre Quell-Policies + OWS-Zielversionen + OWS-GCRs 016/022 + beide .gitignore + beide Skill-Varianten agent-message-routing
- GCR-2026-10-25-007 (B-7-6-Präzedenz), GCR-2026-10-25-002 (Bündelungs-Präzedenz)

## Assumptions

- OWS-Branch `chore/framework-update-v1.0` = Referenzstand (uncommitted IMPL-Vermerke GCR-027/030/031/032 in OWS bekannt — die gelesenen Datei-Inhalte sind der umgesetzte Stand, nicht der GCR-Wortlaut; für die bewerteten Bausteine deckt die Datei-Lektüre den Ist-Zustand ab)
- Quell-orchestrator/AGENTS.md ~179 Z. laut T-EXP-001 (Zeilenzahl nicht selbst nachgezählt — Richtung eindeutig, Bedingung B-8-8 gilt unabhängig von ±2 Zeilen)

## Open Questions

1. **OQ-1 (Mensch)**: Soll das Quell-Repo selbst Action-Typ-Nachrichten committen (B-8-4) — oder Negationsmuster nur als Onboarding-Kopiergut in der Quell-`.gitignore` dokumentieren (dann bliebe §Versionierung unverändert wahr)? Governance-Empfehlung: committen — dogfooding + Audit-Trail.
2. **OQ-2 (Mensch)**: `Addendum` als Message-Type formal aufnehmen? (B-8-3, empfohlen ja)

## Risks

- Edit-Welle A ist groß (~10 Dateien atomar) — Risiko adressiert durch B-8-1/B-8-10/B-8-12.
- Verzögert sich B1, bleibt das `Task-Klasse:`-Feld zurückgestellt — kein Funktionsverlust (Feld ist neu).
- Nicht enthaltene OWS-Improvements (P2/P3-Budget, IB-008 Budget-Check-in-Review-Prüfliste, mailbox-check.ps1-Locator) bleiben offene Deltas — empfohlen: als zukünftige Sync-Kandidaten in `99_FrameworkVerbesserungen/` bzw. improvement-backlog.md (sobald existent) registrieren statt verlieren.

## Recommended Next Step

1. Orchestrator stellt dem Menschen ein Entscheidungs-Briefing: GCR-008 gesamt „Accepted adapt" empfohlen + B-8-1..14 + OQ-1/OQ-2.
2. Nach Mensch-Freigabe: Edit-Welle Paket A als ein IMPL-Task (Governance oder dedizierter IMPL-Agent), dann Paket B in Reihenfolge.
3. Follow-Up Nr. 6 des GCR (FO-003 Registrierung Governance-Inbox-Lücke) bleibt gültig.
