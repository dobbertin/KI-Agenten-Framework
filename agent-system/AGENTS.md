# Agent System AGENTS.md

## Purpose

This directory contains the operational structure for the AI agent framework.

It is not an LLM Wiki.

The LLM Wikis are:

- project-wiki/
- domain-wiki/
- agent-knowledge-wiki/

## Responsibilities

This directory contains:

- agent handoffs
- workflows
- governance change requests
- operational coordination files

## Core Rules

Agents must not keep relevant knowledge only in chat.

After every non-trivial task, agents must check:

1. Does the Project Wiki need an update?
2. Does the Domain Wiki need an update?
3. Does the Agent Knowledge Wiki need an update?
4. Is a handoff needed?
5. Is a governance change request needed?
6. Was a decision made that needs human approval?
7. Are there unresolved assumptions?
8. Are there contradictions between rules or wiki pages?

## Governance Rule

Agents must not silently modify governance rules or AGENTS.md files.

If an agent detects a needed improvement, it must create a governance change request in:

agent-system/governance-change-requests/

The KI-Governance Agent reviews change requests and escalates relevant decisions to the human.

## Handoff Rule

When another agent or the human needs context, create a handoff file in:

agent-system/handoffs/outbox/

A handoff must include:

- source agent
- target agent or human
- context
- completed work
- open questions
- recommended next step
