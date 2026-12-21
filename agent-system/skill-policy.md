# Skill Policy

## Zweck

Diese Policy definiert, wann und wie Skills im KI-Agenten-Framework verwendet werden.

Skills sind produktive Framework-Artefakte und liegen im Produkt-Repository. Sie sind plattformneutral definiert — die Aufrufsyntax unterscheidet sich je nach Plattform (siehe `docs/platform-compatibility.md`).

Workspace Skills liegen unter:

`.windsurf/skills/<skill-name>/`

Jeder Skill benötigt:

`SKILL.md`

## Grundregel

Nutze Skills für wiederverwendbare Fähigkeiten, die aus mehr als nur einer kurzen Regel bestehen und unterstützende Dateien, Checklisten, Templates oder Beispiele benötigen.

Skills werden nur bei Erkennung, explizitem Aufruf oder Mention vollständig geladen. Sie sind kein dauerhaft vollständig geladener Regelkontext.

## Abgrenzung

### AGENTS.md

Nutzen für globale oder verzeichnisspezifische Grundregeln.

Nicht für lange Schrittfolgen oder umfangreiche Ressourcen nutzen.

### Policies

Nutzen für verbindliche Regeln und Entscheidungslogik.

### Workflows

Nutzen für manuell gestartete Slash-Command-Abläufe.

Beispiel:

`/agent-preflight`

### Skills

Nutzen für wiederverwendbare Fähigkeiten, die bei Erkennung, explizitem Aufruf oder Mention geladen werden.

Aufrufsyntax je nach Plattform:

- Windsurf/Cascade: `@skill-name` (Mention)
- Devin: `/skill-name` oder Skill-Auswahl

Beispiel:

Windsurf/Cascade: `@preflight-safety`
Devin: `/preflight-safety` oder Skill-Auswahl

## Skill-Struktur

Ein Skill besteht mindestens aus:

- `SKILL.md`
- YAML Frontmatter mit `name` und `description`

Beispiel:

```yaml
---
name: preflight-safety
description: Unterstützt sichere Preflight-Prüfungen vor Datei-, Git-, GitHub- oder Wiki-Aktionen.
---
```

## Skill-Index

Bestand und Kandidaten aller Skills: `agent-system/skill-index.md` — **SSOT, vom Orchestrator geführt** (Führungspflicht: `agent-system/agents/orchestrator/AGENTS.md`). Der Index ersetzt die frühere statische Liste in dieser Policy, damit Dokumentation und Ist-Bestand nicht auseinanderdriften.

Pflichtfelder je Index-Eintrag: `name`, Pfad, Zweck, Trigger/Passung, Ziel-Agenten, Status, Quelle/GCR.

Kandidaten stehen in der eigenen Kandidaten-Sektion desselben Dokuments; Erweiterungs-Kandidaten bestehender Skills tragen das Namensmuster `Erw. <skill>`.

Status-Werte: `aktiv` / `kandidat — vorgeschlagen` / `kandidat — freigegeben` / `abgelehnt` / `retired`.

## Skill-Lebenszyklus-Pflege und -Ausmusterung (GCR-2026-12-21-010, adaptiert aus OWS GCR-2026-12-14-093)

Skills werden nicht „auf ewig" gebaut — der Lebenszyklus wird **ereignisgetrieben** gepflegt, nicht kalendermäßig:

**Pflege-Trigger (mindestens einer muss vorliegen):**

- **A1 Reibung:** ≥ 3 dokumentierte Reibungs-Nutzungen eines Skills (TaskResult-Vermerke, Improvement-Backlog-Belege)
- **A2 Tool-/Plattform-Update:** relevante Änderung der Harness-/Skill-Mechanik (z. B. Frontmatter-Felder, Aufrufsyntax)
- **A3 Meilenstein:** Framework-Meilenstein oder Onboarding-Welle berührt den Skill
- **A4 Meldung:** explizite Agenten-/Mensch-Meldung zum Skill

**Review je Skill (bei Trigger):** 3 Fragen — (1) Wird der Skill genutzt / ist der Trigger-Kontext noch real? (2) Passt Inhalt noch zu Policy + Plattform-Stand? (3) Ist die Beschreibung scharf genug für Auto-Erkennung? Ergebnis: `ok` / Erweiterung (Kandidat-Eintrag `Erw. <skill>`) / **Retirement-Kandidat**.

**Retirement-Weg (statt hartem Löschen):**

1. Status im Index → `retired`; die Skill-Dateien bleiben zunächst im Repo
2. Pflicht-Check eingehender Referenzen (Policies, Registry, Index, andere Skills, AGENTS.md) + **Referenz-Rückbau** vor Endausmusterung
3. Governance-QS (`governance-review`-Skill) + menschliche Freigabe (§Skill-Bau-Regeln gilt unverändert)
4. **Anti-Kandidaten-Vermerk** im Index: 1 Zeile „warum ausgemustert" — verhindert Re-Bau desselben Skills ohne neuen Beleg

**Kandidaten-Stau-Prüfung:** im selben Pflege-Turnus prüft der Orchestrator die Kandidaten-Sektion auf veraltete Kandidaten (Belege erloschen → streichen mit Vermerk).

## Skill-Kandidaten-Meldeweg

Erkennt ein Agent eine **wiederkehrende Aufgabe mit wiederverwendbarer Prozedur**, meldet er einen Skill-Kandidaten. Der Meldeweg ist leichtgewichtig — kein voller GCR je Idee:

1. Der Fachagent meldet die Kandidatur als Vermerk im eigenen TaskResult oder als Inbox-Nachricht an den Orchestrator (Transport via Orc: Subagenten mit `mailbox-only`-Schreib-Scope können den Index nicht selbst pflegen).
2. Der Orchestrator trägt den Kandidaten in die Kandidaten-Sektion des `agent-system/skill-index.md` ein (alternativ `agent-system/improvement-backlog.md`).

Pflicht je Meldung: Kurzbegründung + Beleg-Referenz (Tickets/Wiki-Patterns), analog der Konvention „Wiederkehrende Reibung".

Der volle GCR bzw. Bau-Auftrag erfolgt erst, wenn ein Kandidat gebaut werden soll (§Skill-Bau-Regeln).

## Skill-Bau-Regeln

- **Freigabe-Pflicht:** Neuanlage, Änderung und Entfernen von Skills sind Umsetzung und erfordern menschliche Freigabe (Vorbereitung vs. Umsetzung: `agent-system/self-improvement-policy.md`). Der Bau-Auftrag ist ein eigenes Ticket mit Referenz auf den Kandidaten-Eintrag im Index + Quellen.
- **QS-Glied:** Der `governance-review`-Skill ist Pflicht-Prüf-Glied für jeden neuen oder geänderten Skill (Prüf-Kriterien: §Governance-Regel dieser Policy).
- **Namenskonvention:** `<zweck>-<domain>` als Richtlinie; projektdomänenbezogene Skills erhalten ein projekt-/domain-eindeutiges Präfix, rein framework-technische Skills bleiben ohne Domain-Suffix konform (Bestand: `preflight-safety`, `governance-review`).
- **Ressourcen-Dateien:** unterstützende Dateien sind im Skill-Ordner (`<skill-name>/`) erlaubt und werden lazy geladen — Budget-Regel: `agent-system/instruction-budget-policy.md`. Es gilt das Pointer- statt Duplikat-Prinzip gegenüber Policies/Runbooks (Referenz, kein Regel-Text).
- **Skill-Entfernen:** ebenfalls freigabe-pflichtig; vor dem Entfernen ist ein Pflicht-Check eingehender Referenzen durchzuführen (Policies, Registry, Index, andere Skills) — Motiv: Referenz-Bruch-Risiko bei Skill-Ressourcen als Regel-SSOT (K5-Vermerk in `agent-system/agent-communication-policy.md`).

## Governance-Regel

Der KI-Governance Agent prüft:

- ob ein Inhalt besser als Skill statt Workflow/AGENTS.md geeignet ist
- ob Skills zu groß oder zu unscharf werden
- ob Skill-Beschreibungen klar genug für automatische Nutzung sind
- ob Skills unterstützende Dateien benötigen
- ob Skill-Learnings ins Obsidian `agent-knowledge-wiki` gehören

## Instruction-Budget-Regel

Wenn AGENTS.md-Dateien zu lang werden, prüfe Auslagerung nach:

- Policy
- Workflow
- Skill
- Dokumentation
- Obsidian LLM-Wiki für Begründungen und Learnings

## Abschlussregel

Skills gehören in die IDE als produktive Framework-Artefakte.

Skill-Entscheidungen, Begründungen und wiederverwendbare Learnings gehören zusätzlich ins Obsidian LLM-Wiki.
