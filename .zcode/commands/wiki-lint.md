---
description: "Check the health and quality of the canonical Obsidian LLM Wiki."
---

# Wiki Lint

## Description

Check the health and quality of the canonical Obsidian LLM Wiki.

Invocation:

`/wiki-lint`

Canonical Obsidian LLM Wiki:

install-specific — canonical source: `agent-system/runtime-context.md`

## When to use

Use this workflow for periodic wiki maintenance or when contradictions, stale content, missing sources, or wrong routing are suspected.

## Steps

1. Select the target wiki:
   - `project-wiki`
   - `domain-wiki`
   - `agent-knowledge-wiki`
2. Do not modify files inside `raw/`.
3. Read `wiki/index.md`.
4. Compare index entries with actual wiki pages.
5. Check for:
   - contradictions
   - stale claims
   - missing source references
   - missing links
   - orphan pages
   - duplicated pages
   - unclear assumptions
   - wrong wiki placement
   - pages missing from index
   - significant changes missing from log
6. Classify findings by severity:
   - low
   - medium
   - high
   - critical
7. Append a lint entry to `wiki/log.md`.
8. Create a handoff or Governance Change Request if needed.
9. Do not delete or restructure pages without approval.

## Log entry format

Use this format in the relevant `wiki/log.md`:

`## [YYYY-MM-DD] lint | <scope>`

Include:

- Scope:
- Findings:
- Affected pages:
- Recommended actions:
- Open questions:
- Escalation required:

## Completion criteria

The workflow is complete when:

- findings are documented
- `wiki/log.md` is updated
- required handoffs are created
- Governance Change Requests are created if needed
- no destructive change was made without approval

## Escalation

Escalate to:

- Orchestrator Agent for project-impacting issues
- KI-Governance Agent for rule/workflow conflicts
- Security Agent for security findings
- DSGVO Agent for privacy findings
- human for critical decisions
