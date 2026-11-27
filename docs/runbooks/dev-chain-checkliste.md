# Dev-Chain-Checkliste — Rollout-DoD (Framework-Template)

Produktseitige Dach-Definition-of-Done **je Stack-/Feature-Rollout mit Deploy-Bezug**:
„Planen → Bauen → Testen → Monitoring → Backup → Betriebs-/Status-Dokumentation anpassen".

**Rechtsgrundlage:** GCR-2026-11-27-009, adaptiert aus OWS GCR-2026-11-16-049. Inhaltliche Änderungen der Phasen-Folge laufen per Mini-GCR.

**Geltung:** je Stack-/Feature-Rollout mit Deploy-Bezug — nicht je einzelnem Ticket. Ein Rollout ist ein im Projektplan oder TaskAssignment benanntes Ticket-Bündel mit deklariertem Abschluss-Ticket. Reine `repo-artifact`-/`policy-change`-/`diagnose`-/Wiki-Arbeit ohne Produkt-Delta ist nicht einschlägig. Dev-only-Deploys ohne produktive Wirkung können Phasen 4–6 per begründetem Vermerk entbehrlich machen.

**Nachweis-Ort:** TaskResult des Rollout-Abschluss-Tickets — je Phase `done` oder begründeter Vermerk. Die Checkliste schafft keinen neuen harten Gate-Layer; blockierend bleiben nur bereits bestehende projektseitige Gates.

**Schutz-Charakter:** Phasen 4+5 (Monitoring, Backup) sind Schutz-Phasen — Überspringen nur mit Mensch-Hinweis. Phasen 1–3 und 6 sind operativ; begründeter Vermerk genügt.

## Phasen-Tabelle

| # | Phase | Minimal-Anforderung | Nachweis/Gate |
|---|---|---|---|
| 1 | Planen | Plan-/Design-Referenz vor Baubeginn: Projektplan-Slot, Spec oder ADR bei Architektur-Bedarf | Referenz im TaskAssignment oder Rollout-Status |
| 2 | Bauen | Umsetzung über die Ketten-Matrix der deklarierten `Task-Klasse:` | committed Artefakte + QS-Glieder der Kette |
| 3 | Testen | Funktions-/Regressionstest des betroffenen Dienstes/Features | Testprotokoll/TaskResult; projektseitige e2e-/Release-Gates greifen wo normiert |
| 4 | Monitoring | Monitoring-/Health-/Alerting-Nachweis vorhanden und grün, soweit das Projekt einen Betriebsbetrieb hat | Health-/Monitoring-Beleg oder begründeter Vermerk |
| 5 | Backup | relevante Daten/Volumes/Konfigurationen im projektseitigen Backup-Scope verifiziert | Backup-Mapping/Beleg oder begründeter Vermerk |
| 6 | Betriebs-/Status-Dokumentation | Betriebsdoku, Status-Registry, Runbooks oder Admin-/Status-Oberflächen des Projekts aktualisiert | Doku-/Registry-Eintrag oder Folge-Ticket-Referenz |

## Checklisten-Form je Rollout (Abschluss-TaskResult)

```text
- [ ] 1 Planen — done | Vermerk: <Begründung>
- [ ] 2 Bauen — done | Vermerk: <Begründung>
- [ ] 3 Testen — done | Vermerk: <Begründung>
- [ ] 4 Monitoring — done | Vermerk: <Begründung> (Schutz-Phase: Skip nur mit Mensch-Hinweis)
- [ ] 5 Backup — done | Vermerk: <Begründung> (Schutz-Phase: Skip nur mit Mensch-Hinweis)
- [ ] 6 Betriebs-/Status-Dokumentation — done | Folge-Ticket <id> | Vermerk: <Begründung>
```

## Ebenen-Abgrenzung

- **Ticket-Ebene:** `agent-system/agent-workflow-chains.md` — verbindliche Glieder je `Task-Klasse:`.
- **Deploy-Abschluss-Ebene:** projektseitige Deploy-/Release-Checklisten, soweit instanziiert.
- **Rollout-Ebene:** diese Checkliste — Dach-DoD über alle Tickets eines Rollouts hinweg; Nachweis einmalig am Rollout-Abschluss.

## Abschlussregel

„Deployed" ist nicht „fertig" — ein Rollout gilt erst als abgeschlossen, wenn alle sechs Phasen im Abschluss-TaskResult als `done` oder begründet vermerkt stehen.
