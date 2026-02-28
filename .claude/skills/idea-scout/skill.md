---
name: idea-scout
description: "Scans GitHub, npm, and the web for existing solutions before any new project is built. Produces a Reality Report with 4-dimension scoring and a BUILD / DIFFERENTIATE / ADOPT / FORK verdict.\nTRIGGER when: user says \"build me\", \"create a\", \"make a\", \"write a script\", \"new project\", \"I want to build\", \"let's create\", or any request to scaffold or start something from scratch.\nDO NOT TRIGGER when: modifying existing code, fixing bugs, refactoring, adding features to an in-progress project, or documentation tasks."
tags: [pre-build, idea-validation, research]
---

# Idea Scout Skill

## Triggers
- Phrases: "build me", "create a", "make a tool", "write a script", "new project", "I want to build", "let's create"
- Any request to scaffold, generate, or start something entirely from scratch

## Do Not Trigger
- Modifications or bug fixes to code already in the current repo
- Adding a feature to an already-scoped, in-progress project
- Refactors, config changes, or documentation tasks

## Core Rules

1. **Search before scaffold** — never write the first line of new project code without a reality check.
2. **Use native tools only** — `WebSearch` and `gh search repos`; no external MCP server required.
3. **Score 4 dimensions** — Saturation, Maturity Gap, Scope Delta, Effort Ratio (not a single number).
4. **Report first, code second** — deliver the Reality Report and wait for explicit go-ahead.
5. **Never hard-block** — present evidence and let the user decide; DIFFERENTIATE beats STOP.
6. **Cite evidence** — every finding must link to a real repo, package, or search result.
7. **Timebox search** — max 3 `WebSearch` calls + 1 `gh search repos` call per idea.

> Full detail: `@idea-scout` or `/idea-scout`
