---
name: git-remotes
description: Activates on remote operations, distributed workflow design, and upstream contribution patterns.
auto_invoke: true
tags: [git, remotes, fetch, push, distributed, collaboration, upstream]
---

# Git Remotes Skill

## Triggers
- `git remote`, `git fetch`, `git pull`, `git push` operations
- Remote tracking branch setup and management
- Distributed workflow patterns (fork, integration-manager, dictator-lieutenant)
- Upstream sync and pull request preparation
- Cloning, mirroring, and server-side setup questions

## Do Not Trigger
- Local branch merging strategy (→ `git-branching`)
- Commit hygiene or log inspection (→ `git-history`)

## Core Rules

1. Prefer `git fetch` + explicit `merge`/`rebase` over bare `git pull` — stay intentional.
2. Set `pull.rebase = true` globally to keep local history linear on pull.
3. Use `--force-with-lease` instead of `--force` when pushing rewritten branches.
4. Convention: `origin` = your fork/copy; `upstream` = canonical source.
5. Sync upstream: `git fetch upstream` then `git rebase upstream/main`.
6. Use `git push -u origin <branch>` once to set tracking; plain `git push` thereafter.
7. Prune stale remote refs with `git fetch --prune` or config `fetch.prune = true`.
8. Use `git remote show <remote>` to inspect tracking state before syncing.

> Full detail: `@git-collaborator` or `/git-workflow`
