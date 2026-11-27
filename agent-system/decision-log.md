# Decision Log — Kontroll-Log autonomer Agent-Entscheidungen

## Zweck

Append-only Kontroll-Log autonomer Agent-Entscheidungen (GCR-2026-11-27-009, adaptiert aus OWS GCR-2026-10-28-035). Zweck: der Mensch kann hier jederzeit nachschauen, was Agenten selbst entschieden haben — ohne die Mailbox-Archive zu durchsuchen. `agent-system/agents/orchestrator/session-status.md` bleibt das Arbeitslog; dieses Log ist die Kontroll-Sicht.

## Konventionen

- **Append-only**: Einträge werden ausschließlich angehängt — nie geändert, nie gelöscht. Korrekturen erfolgen als neuer Eintrag mit Verweis auf den korrigierten Eintrag.
- **Wer schreibt**: der Orchestrator — beim TaskResult-Eingang jede autonome Agent-Entscheidung aus den Pflicht-Sektionen „Autonome Entscheidungen (D-LOW)" und „Autonome MED-Entscheide (Subdomain)" je Eintrag eine Zeile. Orchestrator-eigene autonome Entscheide werden ebenfalls hierher übertragen.
- **Format** — eine Zeile je Entscheidung:

  `| <YYYY-MM-DD> | <Task-ID> | <Agent> | <D-Klasse> | <Entscheidung> | <Begründung / Konventionsquelle> |`

- **D-Klasse-Feld**: `D-LOW` für LOW-Entscheide; `MED-auto (SD-n)` für autonome MED-Entscheide in gelisteter Subdomain; `delegation` für mechanische DelegationRequest-Routing-Entscheide. **Mensch-Veto**: Korrektur-Eintrag mit D-Klasse `revoked` + Verweis auf den Originaleintrag — append-only greift, der Originaleintrag bleibt stehen.
- Klassifizierungs-Regime: `agent-system/decision-classification-policy.md`.

## Einträge

|| Datum | Task-ID | Agent | D-Klasse | Entscheidung | Begründung / Konventionsquelle |
|---|---|---|---|---|---|
