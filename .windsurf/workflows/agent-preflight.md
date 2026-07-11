# Agent Preflight

## Description

Verify the active runtime context before any non-trivial file, Git, GitHub, or Wiki operation.

Invocation:

`/agent-preflight` 

## When to use

Use before:

- Git operations
- GitHub operations
- file generation
- workflow updates
- agent definition updates
- wiki maintenance
- repository setup
- commits
- pushes

## Steps

1. Read `agent-system/runtime-context.md`.
2. Identify the intended operation:
   - product repository change
   - Git operation
   - GitHub operation
   - Obsidian wiki operation
   - documentation update
3. Verify the intended target path.
4. If doing Git work, use only:

`git -C "d:\NextCloud_ITConsulting\Arbeit\IT Consulting Dobbertin\Projekte\KI-Agenten-Framework" ...`

5. Verify Git top-level is:

`d:/NextCloud_ITConsulting/Arbeit/IT Consulting Dobbertin/Projekte/KI-Agenten-Framework`

6. Verify the operation does not target the parent repository:

`d:\NextCloud_ITConsulting\Arbeit\IT Consulting Dobbertin\Projekte`

7. Verify forbidden active wiki folders are not present in the product repository root:
   - `project-wiki` 
   - `domain-wiki` 
   - `agent-knowledge-wiki` 

8. If doing wiki work, verify the target is the Obsidian wiki:

`D:\Dokumente\Obsidian\KI-Agenten-Framework` 

9. Confirm whether human approval is required.
10. If any check fails, stop and report.

## Completion criteria

Preflight is complete when:

- runtime context was read
- target path is explicit
- wrong parent repository is excluded
- Git root is verified if Git is involved
- Obsidian path is verified if wiki work is involved
- approval requirement is clear

## Safety

Do not perform the actual state-changing task inside this workflow unless the user explicitly requested both preflight and execution.
