# Workflow: Wiki Lint

## Purpose

Use this workflow to check the health and quality of the canonical Obsidian LLM Wiki.

Canonical Obsidian LLM Wiki path:

`D:\Dokumente\Obsidian\KI-Agenten-Framework` 

## Inputs

- target wiki
- specific wiki folder
- periodic maintenance request
- suspected contradiction
- suspected stale content
- suspected wrong knowledge routing

## Preconditions

Before starting:

- Do not modify `raw/`.
- Do not silently change governance rules.
- Do not delete pages.
- Prefer reporting and proposing changes before large restructuring.

## Lint Targets

The Knowledge Agent may lint:

- `project-wiki` 
- `domain-wiki` 
- `agent-knowledge-wiki` 

## Checks

Check for:

- contradictions between pages
- stale claims
- missing source references
- missing links
- orphan pages
- duplicated pages
- unclear assumptions
- missing concepts
- wrong wiki placement
- index entries pointing to missing pages
- pages missing from `wiki/index.md` 
- log entries missing for significant changes

## Steps

1. Select the target wiki.
2. Read `wiki/index.md`.
3. List known pages.
4. Sample or inspect relevant pages.
5. Compare index entries to actual files.
6. Identify contradictions or stale content.
7. Identify missing source references.
8. Identify orphan or unindexed pages.
9. Identify knowledge that belongs in another wiki.
10. Document findings.
11. Append a lint entry to `wiki/log.md`.
12. Create a handoff or Governance Change Request if required.

## Required Log Entry Format

Append to the relevant `wiki/log.md`:

## [YYYY-MM-DD] lint | <scope>

- Scope:
- Findings:
- Affected pages:
- Recommended actions:
- Open questions:
- Escalation required:

## Finding Severity

Use these severity levels:

- `low` – cleanup or formatting issue
- `medium` – missing link, missing index entry, unclear assumption
- `high` – contradiction, stale decision, missing source for important claim
- `critical` – privacy, security, legal, or governance risk

## Completion Criteria

The workflow is complete when:

- findings are documented
- `wiki/log.md` is updated
- required handoffs are created
- Governance Change Requests are created if needed
- no destructive changes were made without approval

## Escalation

Escalate to:

- Orchestrator Agent for project-impacting issues
- KI-Governance Agent for rule/workflow conflicts
- Security Agent for security-related findings
- DSGVO Agent for privacy-related findings
- Human for critical or approval-required decisions
