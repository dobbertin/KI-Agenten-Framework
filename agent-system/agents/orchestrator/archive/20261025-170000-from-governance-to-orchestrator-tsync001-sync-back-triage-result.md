# Agent Message: T-SYNC-001 TaskResult — OWS Sync-back-Triage abgeschlossen, Entscheidungsvorlage liegt vor

## Metadata

- Message ID: 20261025-170000-from-governance-to-orchestrator-tsync001-sync-back-triage-result
- Conversation ID: 20261025-165500-ows-sync-back
- Task ID: T-SYNC-001
- Message Type: TaskResult
- Source Agent: KI-Governance Agent
- Target Agent: Orchestrator
- Created: 2026-10-25 17:00
- Priority: medium
- Status: done
- Human Approval Required: yes (alle Sync-Umsetzungen; keine Aktion ohne Freigabe erfolgt)
- Source Outbox Path: agent-system/agents/governance/outbox/20261025-170000-from-governance-to-orchestrator-tsync001-sync-back-triage-result.md
- Target Inbox Path: agent-system/agents/orchestrator/inbox/20261025-170000-from-governance-to-orchestrator-tsync001-sync-back-triage-result.md
- Related Message ID: 20261025-165500-from-orchestrator-to-governance-ows-sync-back-triage

## Zusammenfassung

Inventar gegen OWS-Belege vollständig verifiziert (5 Beobachtungen + Root-Notiz, 13 GCR-Dokumente GCR-001..005 + 007..014, umgesetzte Stände in OWS `agent-system/`). Orchestrator-Vorklassifikation ist korrekt und wird bestätigt. Ergebnis: **7× adopt, 2× adapt (S6, S9), 3× adapt-als-Template (P1–P3), Klasse 3 bestätigt, O1–O6 eingeordnet**. Kein reject. Sync-Patch-Plan in 6 Paketen + 8 Mensch-Entscheidungs-Briefings unten.

**Wichtigste Verifikationsbefunde gegen die Vorab-Triage:**
- Alle behaupteten OWS-Artefakte existieren am genannten Ort (orchestrator-session-handoff-template.md 80 Z., license/AGENTS.md 91 Z., architect-research-Skill 4 Dateien + 1 projekt-interne Datei, Ablage-Regel in OWS-README, Delivery-Check in OWS delivery-model Z.33–50, Entscheidungs-Briefing in OWS orchestrator/AGENTS.md Z.168–173, Live-Ops-Freigabe in OWS message-template Z.21 + handoff-prompt-template Z.62).
- Quell-Framework-Lücken bestätigt: `delivery-model.md` hat keine Verifikations-/Fehlerfall-Abschnitte, `self-improvement-policy.md` hat keine Vorbereitung/Umsetzung-Definition, GCR-README hat keine Ablage-Regel, kein `orchestrator-session-handoff-template.md`, kein `agents/license/`, kein `architect-research`-Skill, kein `sync-log.md` im Quell-`99_FrameworkVerbesserungen/`.
- **Budget-Konflikt**: Quell-`orchestrator/AGENTS.md` hat exakt 180 Zeilen = harte Grenze (instruction-budget-policy). S1+S2+S5-Ergänzungen erfordern die OWS-Komprimierung (ASCII-Chat-Diagramm entfällt; OWS-Datei fasst alles in 177 Z.).
- **O1 verifiziert**: OWS `docs/implementation-plan.md` Z.14 sagt „max. 5 parallele Agenten", OWS `orchestrator/AGENTS.md` Z.75 sagt „Maximal 3" — OWS-interne Inkonsistenz real.

## Klassifikations-Entscheide (Klasse 1)

| Item | Entscheid | Begründung | Konfliktprüfung (Working Tree) |
|---|---|---|---|
| S1 Orchestrator-Session-Handoff (GCR-005) | **ADOPT** | Generalisierbar (Multi-Chat ist Framework-Kernmechanismus), seit 2026-08-23 produktiv, Template ist bereits projektneutral (Platzhalter `<repo-pfad>` etc.) | orchestrator/AGENTS.md am 180-Limit → OWS-Komprimierungs-Pattern anwenden (ASCII-Diagramm entfällt). handoff-prompt-template.md: OWS-Regelzeile wörtlich portierbar |
| S2 Inbox-Delivery-Check (GCR-007) | **ADOPT** | Lücke existiert im Quell-Framework identisch (Verifikations-Checkliste fragt nur „erstellt?" = Selbstauskunft). 4 Belege aus 3 Batches + Dogfooding-Befund | delivery-model.md + checklist.md direkt ergänzbar; agent-communication-policy.md (im Working Tree geändert) Abschnitt „Delivery Model" um 2 Absätze erweiterbar; `.devin/`→`.windsurf/`-Mapping per platform-compatibility.md |
| S3 GCR-Ablage-Regel (GCR-003) | **ADOPT** | Behebt reale Inkonsistenz (OWS GCR-001 lag zunächst falsch); Regel plattformneutral | Quell-README.md hat die Regel nicht — OWS-Abschnitt „Ablage-Regel (GCR-003)" wörtlich übernehmbar |
| S4 Definition Vorbereitung vs. Umsetzung (GCR-004) | **ADOPT** | Aus echtem Governance-Verstoß entstanden; Quell-Policy hat die Lücke identisch | OWS self-improvement-policy Z.160–178 wörtlich übernehmbar; Quell-Policy wird im Working Tree bereits geändert — kein Abschnitt-Konflikt |
| S5 Entscheidungs-Briefing-Pflicht (GCR-013) | **ADOPT** | Kern der Mensch-Entscheidungshoheit; ~6 Zeilen, gut dokumentiert (M-1/M-2, E-1..E-3) | Passt in die S1-Komprimierung; OWS-Text wörtlich übernehmbar |
| S6 License Agent (GCR-002) | **ADAPT** | Rolle generalisierbar (kommerzieller Vertrieb mit OS-Komponenten), aber Inhalt OWS-gemarkt (Paketnamen Basic..Ultimate, Nextcloud/Mailcow/n8n, OWS-Pfade, project-vision-Verweis) | Neu: `agents/license/` (AGENTS.md generalisiert + Mailboxen mit .gitkeep); Registry-Eintrag generalisieren („kommerzieller Vertrieb" ohne OWS-Paketmodell). README.md: prüfen ob Quell-Konvention Agenten-READMEs hat — sonst nur AGENTS.md + Mailboxen |
| S7 architect-research Skill (GCR-001) | **ADOPT** | Generischer Skill (78 Z., unter 120-Ziel), drei generische Templates; entspricht skill-policy | `.devin/skills/architect-research/` → `.windsurf/skills/architect-research/`; **NICHT** mitkopieren: `AGENTS-md-vorschlag.md` (OWS-intern). Optionale 1-Zeilen-Referenz in Quell-`agents/architect/AGENTS.md` — eigener Freigabepunkt |
| S8 Pfad-Substitutions-Register (GCR-010) | **ADOPT** | Stärkster Befund des Syncs: 25+ Quell-Pfad-Reste nach echtem Onboarding (11 Agenten-AGENTS.md + 14 Scope-B-Dateien). Aktuelle Onboarding-Doku hat nur unspezifische „Pfad-Verifikation" | Verankerung in: onboarding-greenfield.md (Schritt 3+Verifikation), onboarding-brownfield.md (Schritt 5+Verifikation), workflows/project-onboarding.md (Schritt 8 → Register + Whitelist + Verifizierungs-Grep), onboarding/AGENTS.md (Pflicht-Punkt) |
| S9 `Live-Ops-Freigabe`-Feld (GCR-011) | **ADAPT** | Feld-Konzept generalisierbar, aber OWS-Text referenziert NUC/Dell/Ops-Klassen — muss projektneutral werden | message-template.md + handoff-prompt-template.md (beide im Working Tree geändert): optionales Feld, default-leer, generische Beschreibung („aktiv nur in Projekten mit Ops-Klassen-Policy") |

## Klassifikations-Entscheide (Klasse 2 — Pattern)

| Item | Entscheid | Begründung |
|---|---|---|
| P1 server-operations-policy (GCR-008) | **ADAPT als generische Policy-Vorlage** | Pattern „Betriebsregeln destillieren statt referenzieren" + Dokumentstruktur (Arbeitsmodell PLAN→EXECUTE→VERIFY→REFLECT, Sicherheitsregeln, Topologie-Tabelle, Layer-Check, Audit-Pflicht) sind generalisierbar; Inhalt (470 Z., OWS-Topologie/Interfaces) bleibt projekt-spezifisch → neues `agent-system/server-operations-policy-template.md` als schlanke Vorlage |
| P2 Docker-Security-Baseline-Review (GCR-009) | **ADAPT als optionaler Abschnitt derselben Vorlage** | Generalisierbare Muster: artefaktbasierter Review-Trigger (statt agentenbasiert), Baseline-Checkliste als Single-Source in Policy, Deferral-Modell mit Register-IDs statt stillem Rückstand. Checklisten-Inhalt (Docker/Compose) als Beispiel-Block kennzeichnen |
| P3 Ops-Klassen-Modell (GCR-011/012/014) | **ADAPT als Abschnitt derselben Vorlage** | Generalisierbare Muster: bounded Delegation via erschöpfender Whitelists + expliziter Negativliste, pro-Ticket-Freigabe über `Live-Ops-Freigabe`-Feld (verzahnt mit S9), Write-only-Secret-Regime, Custody-Trennung. Whitelists/Kommandos selbst = Klasse 3, nicht sync-fähig |

**Konsolidierung**: P1+P2+P3 gehören in **eine** Vorlagendatei (`server-operations-policy-template.md`), nicht drei. OWS zeigt, dass diese Muster zusammenwachsen — aber auch, dass die Policy auf 470 Z. anschwillt (OWS selbst hat Auslagerungs-GCR angemeldet, E-4 aus GCR-014). Vorlage muss bewusst schlank bleiben (~120–150 Z. mit Struktur + Leitkommentaren, nicht Vollinhalt). Alternativ: defer bis ein zweites Server-Projekt existiert → Entscheidungspunkt B4.

## Klasse 3 — Bestätigung

Bestätigt als projekt-spezifisch, kein Sync: Server-Topologie/IPs (NUC/Dell/VPS), ufw-/systemd-/docker-Whitelists, Runbook-Rollen, `credential-registry.md`, OWS-Lizenz-Matrix-Inhalte, `.devin/`-Verzeichniswahl (OWS ist Devin-Projekt — legitim), Mensch-Post-Checklisten-Inhalte, Escrow-Transit-Mechanik.

## Offene Punkte O1–O6 — Einordnung

| # | Einordnung | Empfehlung |
|---|---|---|
| O1 Parallel-Limit 3→5 | **OWS-interner Defekt** (implementation-plan sagt 5, AGENTS.md sagt 3 — kein GCR angelegt) + **Framework-Regelfrage** (hart codierte 3 ist projekt-tunbarer Parameter) | OWS-Seite: Hinweis an OWS-Orchestrator im Projekt-Sync-Vermerk (nicht unser Scope). Framework-Seite: Mensch-Entscheid B5 — Empfehlung: „Default 3, projekt-anpassbar" in der Regel vermerken |
| O2 `||`-Tabellen-Defekt | **Framework-relevanter Folge-GCR-Kandidat** — das Defektmuster existiert auch im Quell-Framework (u.a. orchestrator/AGENTS.md QS-Tabelle, instruction-budget-policy, agent-registry: führende `||` erzeugen Leerzelle in strict GFM) | Defer → eigener GCR (Tabellen-Lint/Normalisierungs-Regel in completion-checklist oder eigene Policy). Nicht in diesem Sync mischen |
| O3 Mailbox-Durability (fehlende Source-Outbox + Timestamp-Anomalien) | **Framework-relevanter Folge-GCR-Kandidat** — neue Anomalie-Klasse, komplementär zu S2 (S2 schließt Verifikations-Lücke Sendeseite, O3 betrifft Empfänger-/Konsistenzseite + message-id-rules) | Defer → eigener GCR (Durability-Check: Source-Outbox-Existenz beim Empfang, Timestamp-Format-Regeln in message-id-rules.md) |
| O4 E-3-Folge-GCR (DecisionRequest-Briefing Agent→Orchestrator) | **Framework-relevant, aber abhängig von S5** | Defer → nach S5-Adoption als eigener GCR bewerten (Message-Type DecisionRequest existiert bereits in agent-communication-policy — Format-Pflicht fehlt) |
| O5 Framework-Beobachtung 001 (Orchestrator-Inbox-Archivierung) | **Framework-interner Fix, seit 2026-07-12 offen** — kleiner, konkreter Vorschlag liegt vor (expliziter Session-Start-Ablauf mit Archiv-Schritt) | Mitnehmen in orchestrator/AGENTS.md-Patch (Paket A) als separater Freigabepunkt B6 — gleiche Datei, gleiche Budget-Prüfung |
| O6 GCR-006 (Marketing Agent) | Zur Kenntnis — kein Dokument, depriorisiert | Keine Aktion |

## Sync-Patch-Plan (Entscheidungsvorlage — Umsetzung erst nach Freigabe)

Reihenfolge so gewählt, dass Abhängigkeiten (S5-Briefing-Format wird für die Briefings selbst genutzt; S9↔P3 verzahnt) und die Datei-Budget-Prüfung berücksichtigt sind. Alle Patches setzen auf dem aktuellen Working Tree auf.

### Paket A — Orchestrator-Kern (S1+S2+S5, +optional O5/O1)

| Datei | Änderung |
|---|---|
| `agent-system/orchestrator-session-handoff-template.md` | **NEU** — OWS-Template übernehmen (bereits projektneutral, 80 Z.) |
| `agent-system/agents/orchestrator/AGENTS.md` | (a) „Pflicht: Orchestrator-Session-Handoff" einfügen (4 Z.); (b) Multi-Chat-Workflow durch OWS-7-Schritt-Version ersetzen inkl. Delivery-Check-Unterpunkt, ASCII-Diagramm entfällt (Budget: 180→≤180); (c) „Pflicht: Entscheidungs-Briefing" anfügen (~6 Z., OWS-Wortlaut); (d) optional O5: expliziter Archiv-Schritt in Inbox-Verarbeitung/Session-Kontinuität; (e) optional B5: „Maximal 3" → „Default: 3 parallele Agenten (projekt-anpassbar)" |
| `agent-system/handoff-prompt-template.md` | Regeln: + OWS-Bullet „Orchestrator-Session-Handoff" (wörtlich); Freigabe-Sektion: + optionales `Live-Ops-Freigabe`-Feld (generisch, siehe S9) |
| `.windsurf/skills/agent-message-routing/delivery-model.md` | + Abschnitte „Verifikation beim Senden" + „Fehlerfall: fehlende Target-Inbox-Kopie" (OWS Z.33–50 wörtlich) |
| `.windsurf/skills/agent-message-routing/message-routing-checklist.md` | + 2 Zeilen (physisch verifiziert + Batch-Regel, OWS Z.12–13) |
| `agent-system/agent-communication-policy.md` | Abschnitt „Delivery Model": + kompakter Verifikations-Pflicht-Absatz + Fehlerfall-Absatz mit Verweis auf delivery-model.md |
| `agent-system/message-template.md` | Metadata: + `Live-Ops-Freigabe`-Zeile, generisch: „(optional; nur TaskAssignments in Projekten mit Ops-Klassen-Policy — z.B. `Klasse A`, `A+`; leer/none = keine Live-Ops delegiert)" |

### Paket B — Governance-Hygiene (S3+S4)

| Datei | Änderung |
|---|---|
| `agent-system/self-improvement-policy.md` | + Abschnitt „Definition: Vorbereitung vs. Umsetzung" (OWS Z.160–178 wörtlich, ohne „(GCR-004…)"-Referenz oder mit neutraler Referenz) |
| `agent-system/governance-change-requests/README.md` | + Abschnitt „Ablage-Regel" (OWS Z.11–19 wörtlich, Referenz neutralisiert) |
| `agent-system/agents/governance/AGENTS.md` | optional: 1-Zeilen-Verweis auf die Definition (niedrig — Empfehlung ja) |

### Paket C — Onboarding-Robustheit (S8)

| Datei | Änderung |
|---|---|
| `docs/onboarding-greenfield.md` | Schritt 3: verbindliches Pfad-Substitutions-Register (Liste: Repo-Pfad, Wiki-Pfad, Projektname/Identitätszeile, GitHub-URL, Plattform-Verzeichnis) + Whitelist-Kategorien (Onboarding-Dateien, dokumentarische/historische Referenzen, Namensreferenzen, `.framework-source.md`) + Verifizierungs-Grep als Abschluss-Pflicht; Verifikationsliste ergänzen |
| `docs/onboarding-brownfield.md` | analog (Schritt 5 + Verifikation) |
| `agent-system/agents/onboarding/AGENTS.md` | Pflicht-Punkt „Pfad-Substitutions-Register" (~4 Z., Budget 145→~149, ok) |
| `.windsurf/workflows/project-onboarding.md` | Schritt 8 umbauen: Register-Pflicht + Whitelist + Grep statt nur „check for source paths" |

### Paket D — Neue Komponenten (S6+S7)

| Datei | Änderung |
|---|---|
| `.windsurf/skills/architect-research/` | **NEU** — 4 Dateien kopieren (SKILL.md + 3 Templates), NICHT `AGENTS-md-vorschlag.md` |
| `agent-system/agents/license/` | **NEU** — AGENTS.md generalisiert (~90 Z.: OWS-Markierungen entfernen, Paket-Modell als Platzhalter, Wiki-Pfad als `<wiki-pfad>`), Mailboxen inbox/outbox/archive mit .gitkeep |
| `agent-system/agent-registry.md` | + License Agent Eintrag (generalisiert, ohne „wartet auf Freigabe"-Vermerk) |
| `agent-system/agents/architect/AGENTS.md` | optional: 1-Zeilen-Referenz auf architect-research-Skill (Zeilenbudget vor IMPL prüfen) |

### Paket E — Pattern-Vorlage (P1–P3, Entscheid B4)

| Datei | Änderung |
|---|---|
| `agent-system/server-operations-policy-template.md` | **NEU** — schlanke Vorlage (~120–150 Z.): Arbeitsmodell, Sicherheitsregeln-Gerüst, Topologie-Tabelle (Platzhalter), Baseline-Review-Abschnitt (Trigger-Prinzip + Deferral-Modell), Ops-Klassen-Gerüst (A/B/C + `+`-Profile als Prinzip, erschöpfende-Whitelist-Disziplin, `Live-Ops-Freigabe`-Verknüpfung zu S9), Audit-Pflicht, Destillations-Leitfaden („Regeln ja, fremde Struktur nein") |

### Paket F — Abschluss/Doku

| Datei | Änderung |
|---|---|
| `99_FrameworkVerbesserungen/sync-log.md` | **NEU im Quell-Framework** (Entwurf unten) |
| `docs/framework-sync.md` | optional: Verweis auf Ablage-Regel (S3) + Vorlage (Paket E) |

### Verifikation nach Umsetzung

- `orchestrator/AGENTS.md` Zeilenzahl ≤ 180 (PowerShell `Measure-Object -Line`)
- Grep `Open Workspace Stack|Obsidian.Open-Workspace-Stack` über geänderte/neue Dateien → 0 Treffer (Rückwärts-Substitution nicht vergessen)
- Grep `.devin/` in gesyncten Dateien → nur dokumentarische Referenzen
- Registry-Zählung konsistent (16→17 Agenten)

### Risiken

- **Budget**: orchestrator/AGENTS.md ist am Limit — Komprimierung ist Pflichtbestandteil, kein Optional-Punkt (OWS-Referenz belegt Machbarkeit: 177 Z. inkl. aller Inhalte)
- **Working Tree**: viele Ziel-Dateien bereits uncommitted geändert → Sync-Diffs auf geändertem Stand; sauberste Trennung = Working-Tree-Stand zuerst committen, Sync-Änderungen als eigener Commit (B8)
- **S6-Genericisierung**: Fehler beim Entfernen von OWS-Markierungen würde genau den Defekt reproduzieren, den S8 beheben soll — Genericisierung braucht eigene Sichtprüfung
- **Paket E Scope**: Gefahr der überladenen Vorlage (OWS-Policy selbst ist zu groß geworden) — Disziplin: Struktur+Leitkommentare, kein Vollinhalt

## Mensch-Entscheidungs-Briefings (Format nach S5)

### B1 — Paket A+B freigeben? (Orchestrator-Kern + Governance-Hygiene)

- **Frage**: Sollen S1–S5 (Session-Handoff, Delivery-Check, Entscheidungs-Briefing, Ablage-Regel, Vorbereitung/Umsetzung-Definition) + S9-Template-Feld ins Quell-Framework übernommen werden?
- **Kontext**: Alle 5 Regeln sind in OWS seit 2–9 Wochen produktiv, aus echten Defekten/Verstößen entstanden und vom Menschen dort bereits freigegeben. Die Lücken existieren im Quell-Framework identisch.
- **Optionen+Auswirkungen**: (a) freigeben → Framework-Projekte bekommen die erprobten Regeln beim nächsten Onboarding automatisch mit; (b) teilweise → einzelne Items herauslösen und separat entscheiden (verzögert Rest); (c) nicht freigeben → bekannte Defekte (fehlende Delivery-Verifikation, fehlende Begriffsdefinition) wandern in jede künftige Kopie. Nicht-Entscheiden blockiert den gesamten Sync.
- **Empfehlung**: freigeben. Begründung: höchste Beleglage aller Items, geringe Invasivität, OWS-validiert.
- **Detail-Verweis**: Patch-Plan Paket A+B; OWS GCR-003/004/005/007/013.

### B2 — Paket C freigeben? (Pfad-Substitutions-Register)

- **Frage**: Soll das Onboarding-Verfahren um das verbindliche Substitutions-Register + Whitelist + Verifizierungs-Grep verschärft werden?
- **Kontext**: Das OWS-Onboarding hat 25+ Quell-Pfad-Reste in Agenten-Regeln, Policies, Workflows und Skills hinterlassen (GCR-010) — Agenten hätten Git gegen das falsche Repo gefahren und Wissen in den falschen Vault geschrieben.
- **Optionen+Auswirkungen**: (a) freigeben → nächstes Onboarding (z.B. geplantes Devin-CLI-PoC-Projekt) vermeidet den Defekt strukturell; (b) ablehnen → Defektklasse wiederholt sich erwartbar. Nicht-Entscheiden = b.
- **Empfehlung**: freigeben — der PoC steht unmittelbar bevor; das ist der Sync-Item mit dem höchsten Präventionswert pro Aufwand.
- **Detail-Verweis**: Patch-Plan Paket C; OWS GCR-010.

### B3 — Paket D freigeben? (License Agent + architect-research Skill)

- **Frage**: Sollen die neue Agenten-Rolle (generalisiert) und der Recherche-Skill in die Framework-Bibliothek aufgenommen werden?
- **Kontext**: License Agent ist in OWS produktiv (6+ Tasks); Rolle ist für jedes kommerziell vertriebene Projekt relevant. Skill ist generisch und budget-konform (78 Z.).
- **Optionen+Auswirkungen**: (a) beide → Bibliothek wächst um 2 optionale Komponenten; (b) nur Skill → License Agent verbleibt als OWS-Artefakt, nächstes kommerzielles Projekt müsste ihn neu erfinden; (c) keine → kein Schaden, aber verschenkte Wiederverwendung.
- **Empfehlung**: beide, mit Sichtprüfung der License-Genericisierung bei Umsetzung.
- **Detail-Verweis**: Patch-Plan Paket D; OWS GCR-001/002.

### B4 — Paket E: Server-Operations-Vorlage (P1–P3)

- **Frage**: Soll aus den OWS-Ops-Patterns eine generische `server-operations-policy-template.md` gebaut werden — jetzt oder später?
- **Kontext**: P1–P3 sind projekt-geprägt, aber die Muster (Destillation, Baseline-Review+Deferral, bounded Live-Delegation) sind für jedes Projekt mit Server-/Deploy-Phase relevant. OWS selbst hat die Policy auf 470 Z. wachsen lassen und eine Auslagerung angemeldet — die Vorlage muss schlanker sein als das Original.
- **Optionen+Auswirkungen**: (a) jetzt als schlanke Vorlage (~120–150 Z.) → nächstes Server-Projekt hat Startpunkt statt Re-Invention; Aufwand mittel, Genericisierungs-Risiko moderat; (b) defer bis ein zweites Server-Projekt existiert → Vorlage wird erst bei konkretem Bedarf gebaut, Gefahr: OWS-Muster veralten/vergessen; (c) nur Pattern-Doku statt Vorlage → minimaler Aufwand, aber kein direkt verwendbares Artefakt.
- **Empfehlung**: (a), aber strikt als Gerüst mit Leitkommentaren — kein OWS-Inhalt. Falls Aufwand scheut: (c) als Minimum, (b) nicht empfohlen ohne (c).
- **Detail-Verweis**: Patch-Plan Paket E; OWS GCR-008/009/011/012/014.

### B5 — Parallel-Limit im Quell-Framework (O1)

- **Frage**: Soll die Regel „Maximal 3 parallele Agenten" im Quell-Framework bleiben, parametrisiert oder erhöht werden?
- **Kontext**: In OWS hat der Mensch 2026-10-05 auf 5 erhöht (implementation-plan), die AGENTS.md sagt weiterhin 3 — Regel wurde als harte Zahl formuliert statt als tunbarer Default.
- **Optionen+Auswirkungen**: (a) „Default 3 (projekt-anpassbar)" → Projekte dürfen per Projekt-Entscheid anpassen ohne Framework-Widerspruch; (b) hart 3 belassen → OWS-Inkonsistenz bleibt strukturell vorgezeichnet; (c) Default 5 → Mensch-Präferenz aus OWS verallgemeinern, aber wenig Evidenz dass 5 generell besser ist.
- **Empfehlung**: (a) — eine Wort-Änderung, löst die Konflikt-Klasse. OWS-seitiger Defekt (AGENTS.md vs. Plan) ist Projekt-intern — Vermerk im Projekt-Sync-Log-Entwurf.
- **Detail-Verweis**: Patch-Plan Paket A(e); OWS implementation-plan.md Z.14.

### B6 — Framework-Beobachtung 001 mitfixen? (O5)

- **Frage**: Soll der seit 2026-07-12 offene Archivierungs-Fix (expliziter Session-Start-Ablauf in orchestrator/AGENTS.md) in denselben Patch einfließen?
- **Kontext**: Paket A ändert ohnehin diese Datei inkl. Inbox-Verarbeitungs-Nähe; der Fix ist ~2 Zeilen.
- **Optionen+Auswirkungen**: (a) mitnehmen → 3,5 Monate offene Beobachtung geschlossen, null Zusatz-Risiko; (b) separater GCR → sauberer Prozess, aber weiterer Aufschub für eine Kleinstkorrektur.
- **Empfehlung**: (a) — im selben Paket, als eigenständig markierte Änderung (rückverfolgbar im Diff).
- **Detail-Verweis**: `99_FrameworkVerbesserungen/framework-observations/001-…` (Quell-Framework).

### B7 — S9-Umsetzungsform (aus Open Question der Request)

- **Frage**: `Live-Ops-Freigabe` als optionales Template-Feld (default-leer) oder nur als dokumentierte Option?
- **Kontext**: Das Feld ist der Verknüpfungspunkt zwischen Ticket-Freigabe und Ops-Delegation (P3). Ohne Feld im Template muss jedes Server-Projekt das Schema selbst erfinden.
- **Optionen+Auswirkungen**: (a) optionales Feld im Standard-Template → in Nicht-Server-Projekten harmlos (leer), in Server-Projekten sofort nutzbar; (b) nur Doku → Feld muss pro Projekt nachgebaut werden, Drift-Risiko.
- **Empfehlung**: (a) — optionales Feld mit generischer Erläuterung (kein OWS-Bezug). Wirkt auch ohne Paket E.
- **Detail-Verweis**: OWS message-template.md Z.21, handoff-prompt-template.md Z.62.

### B8 — Commit-Strategie für den Sync

- **Frage**: Wie werden die Sync-Änderungen committet, gegeben dass der Working Tree bereits umfangreiche uncommittete Änderungen enthält?
- **Kontext**: ~21 geänderte + 4 untracked Pfade liegen vor. Sync-Patches setzen auf diesem Stand auf; vermischen würde Reviewbarkeit zerstören.
- **Optionen+Auswirkungen**: (a) zuerst Bestands-Working-Tree committen, dann Sync als eigenen Commit/Commit-Serie pro Paket → saubere Audit-Spur, sync-log referenzierbar; (b) alles zusammen → irreversibel vermischt; (c) Sync zuerst committen, Bestand danach → diff-logisch falsch herum.
- **Empfehlung**: (a) — Bestand committen (Mensch-Gate wie immer), dann Sync-Commits pro Paket.
- **Detail-Verweis**: `git status` Stand 2026-10-25.

## sync-log.md-Entwürfe

### Quell-Framework (NEU: `99_FrameworkVerbesserungen/sync-log.md`)

```markdown
# Framework Sync-Log

## 2026-10-25 projekt-zu-quelle | OWS Sync-back (T-SYNC-001)

- Source: D:\Arbeit\Open Workspace Stack (Onboarding 2026-07-12, Quell-Stand 316876a)
- Target: D:\Arbeit\KI-Agenten-Framework (Working Tree)
- Action: Sync-back-Triage von 5 Beobachtungen + 13 GCRs; Umsetzung freigegebener Pakete A–E
- Status: triagiert — Umsetzung nach Mensch-Freigabe (B1–B8)
- Notes: adopt S1–S5, S7, S8; adapt S6, S9; P1–P3 → server-operations-policy-template; Klasse 3 ausgeschlossen; Folge-GCR-Kandidaten: O2 (||-Tabellen), O3 (Mailbox-Durability), O4 (DecisionRequest-Format)
```

### Projekt (Entwurf für OWS `99_FrameworkVerbesserungen/sync-log.md` — nicht direkt ändern, Mensch überträgt)

```markdown
## 2026-10-25 projekt-zu-quelle | Sync-back ins Quell-Framework (T-SYNC-001)

- Source: D:\Arbeit\Open Workspace Stack
- Target: D:\Arbeit\KI-Agenten-Framework
- Action: 5 Beobachtungen + GCR-001..014 triagiert; freigegebene Items ins Quell-Framework übernommen
- Status: <nach Mensch-Entscheid eintragen>
- Notes: Projekt-interne Restpunkte (kein Sync): O1 Parallel-Limit-Inkonsistenz (implementation-plan=5 vs orchestrator/AGENTS.md=3 — eigener GCR im Projekt), O2 ||‑Tabellen-Defekt (auch Framework-GCR-Kandidat), O3 Mailbox-Durability-Anomalien. GCR-006 depriorisiert.
```

## Verbleibende offene Fragen / Ausschlüsse

- **Folge-GCR-Kandidaten im Quell-Framework** (nach diesem Sync, je eigener GCR): O2 Tabellen-Lint, O3 Mailbox-Durability, O4 DecisionRequest-Format, ggf. License-Agent-Feinschliff nach erstem zweitem Einsatz.
- **OWS-intern**: O1-Fix (3→5-Korrektur) ist Projekt-Sache — im Projekt-Sync-Vermerk dokumentiert.
- **PoC Subagent-Orchestrierung (`.devin/agents/`)**: Orchestrator-Empfehlung „eigener GCR" wird unterstützt — Architektur-Tragweite (könnte Multi-Chat-Modell ergänzen/ablösen); als GCR nach diesem Sync anmelden.
- **Ausgeschlossen**: Klasse 3 wie oben; `AGENTS-md-vorschlag.md` (OWS-intern); `credential-registry.md`; `.devin/`-Layout.

## Knowledge Routing

- agent-system: Sync-Entscheid + Patch-Plan (dieses Dokument)
- agent-knowledge-wiki-Kandidat (nach Freigabe/Umsetzung): „Sync-back-Triage-Methodik" + „Pfad-Substitutions-Register als Onboarding-Standard" → KnowledgeIngestRequest-Empfehlung nach Umsetzung
- Separater Folgetask (nicht Scope): Devin-Subagent-Orchestrierung-Evaluierung

## Recommended Next Step

Orchestrator destilliert die 8 Briefings für den Menschen (B1–B8). Nach Freigabe je Paket: Governance Agent setzt Paket um (IMPL), Commit bleibt Mensch-Gate (B8-Entscheid vorher). OWS-Sync-Log-Entwurf manuell ins Projekt übertragen.
