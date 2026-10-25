# Quellen-Dokumentations-Template (ADR-Recherche)

## Zweck

Konsistente Quellen-Referenz-Formatierung für ADR-Recherche. Jede Aussage sollte mit Quelle belegt sein.

## Format für Web-Quellen

### Inline-Referenz (im Fließtext)

```
[Aussage] (Quelle: `domain.com/pfad`, Abruf: YYYY-MM-DD)
```

Beispiel:
```
PostgreSQL unterstützt Row-Level-Security für mandantenfähige Tabellen (Quelle: `postgresql.org/docs/current/ddl-rowsecurity.html`, Abruf: 2026-08-22).
```

### Quellen-Abschnitt (am Ende des ADR)

```
- **[Technologie/Feature]**: `url-zur-offiziellen-doku` (Abruf: YYYY-MM-DD)
- **[Repository]**: `github.com/org/repo` (Abruf: YYYY-MM-DD)
- **[Tutorial/Blog]**: `url` von [Autor], [Datum] (Abruf: YYYY-MM-DD)
```

Beispiel:
```
- PostgreSQL Row-Level-Security (offiziell): `postgresql.org/docs/current/ddl-rowsecurity.html` (Abruf: 2026-08-22)
- PostgreSQL Release-Notes: `postgresql.org/docs/current/release.html` (Abruf: 2026-08-22)
- RLS-Beispiel-Setup: `blog.example.org/rls-setup` von Max Muster, 2026-05-01 (Abruf: 2026-08-22)
```

## Format für lokale Quellen

### ADR-Referenz

```
- [ADR-XXX: Titel](ADR-XXX-name.md) — [Bezug: was wird referenziert]
```

Beispiel:
```
- [ADR-002: PostgreSQL als zentrale Datenbank](ADR-002-postgres-datenbank.md) — Schema-Strategie, Connection-Pooling
```

### architecture.md-Referenz

```
- architecture.md Abschnitt [X.Y] — [Bezug]
```

Beispiel:
```
- architecture.md Abschnitt 9.1 — zentrales Ausfallrisiko, Verschärfung durch ADR-005
```

### Policy/Regel-Referenz

```
- `agent-system/[policy-name].md` — [Bezug]
```

Beispiel:
```
- `agent-system/skill-policy.md` — Skill-Struktur-Konformität
```

## Format für User-Entscheidungen

```
- **User-Entscheidung [Datum]**: [Entscheidung] — Kontext: [Kontext], Quelle: [Chat/ask_user_question/Meeting]
```

Beispiel:
```
- **User-Entscheidung 2026-08-22**: Managed Database bevorzugt — Kontext: Betriebsaufwand gering halten, Self-Hosting verworfen. Quelle: ask_user_question via Orchestrator.
```

## Format für Agent-Reviews

```
- **[Agent] Review [Datum]**: [Ergebnis] — Quelle: [Message ID], [Pfad]
```

Beispiel:
```
- **Security Agent Review 2026-08-22**: Approve with conditions (B-1, B-2) — Quelle: 20260822-213030-from-security-to-orchestrator-t001-security-review-result
- **Reviewer Agent Review 2026-08-22**: Approve with comments (C1-C3) — Quelle: 20260822-211500-from-reviewer-to-orchestrator-t001-review-result
```

## Quellen-Qualitäts-Regeln

1. **Offizielle Doku > Blog** — Hersteller-Doku hat höchste Priorität
2. **Abruf-Datum immer** — Doku kann sich ändern, Abruf-Datum dokumentieren
3. **URLs ohne Tracking-Parameter** — clean URLs, keine `?utm_source=...`
4. **Versions-spezifische Quellen** — bei Versions-Fragen Release-Notes verlinken
5. **Min. 2 Quellen pro kritischer Aussage** — Unabhängigkeit der Quellen
6. **Veraltete Quellen markieren** — "Stand: YYYY-MM-DD, ggf. veraltet"
7. **Paywall/Offline-Quellen** — explizit markieren, ggf. Zitat dokumentieren

## Hinweise

- Quellen-Bewahrung ist Pflicht — Annahmen als Fakten zu speichern ist verboten (AGENTS.md)
- Bei Unsicherheit: Quelle suchen, nicht raten (Research-and-Escalation-Policy)
- Security-relevante Aussagen: immer offizielle Quelle, nie Blog-Vermutung
