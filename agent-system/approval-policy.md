# Approval Policy

## Purpose

This file defines when agents may proceed autonomously and when explicit human approval is required.

## Always Requires Human Approval

Agents must ask the human before:

- making architecture decisions
- changing project scope
- adding production dependencies
- changing database schemas with long-term impact
- changing authentication
- changing authorization
- changing security boundaries
- changing privacy/DSGVO-relevant behavior
- changing production deployment or infrastructure
- deleting files
- modifying `.env` files
- handling secrets
- performing broad refactorings
- changing global rules
- changing workflows
- changing `AGENTS.md` files
- accepting Governance Change Requests
- making release decisions

## May Proceed Without Approval If Already Scoped

Agents may proceed without additional approval when the task is already clearly scoped and non-critical:

- updating documentation
- creating handoff notes
- updating wiki logs
- updating wiki indexes
- creating draft ADRs
- creating draft risk entries
- creating draft open questions
- self-reviewing output
- proposing changes
- formatting Markdown
- adding non-destructive notes

## Default Rule

When uncertain, ask the human.

If the impact is unclear, treat it as approval-required.

## Approval States

Use these states for decisions:

- `Proposed` 
- `Approved` 
- `Rejected` 
- `Deferred` 
- `Needs Clarification` 

## Documentation Requirement

Approval-relevant decisions must be documented in the correct location:

- project decisions: `project-wiki/wiki/decisions/` 
- risks: `project-wiki/wiki/risks/` 
- governance changes: `agent-system/governance-change-requests/` 
