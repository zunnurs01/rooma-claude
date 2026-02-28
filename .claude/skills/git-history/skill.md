---
name: git-history
description: Activates on commit hygiene, log inspection, history rewriting, and debugging with bisect or reflog.
auto_invoke: true
tags: [git, history, commits, rebase, bisect, reflog, log]
---

# Git History Skill

## Triggers
- Commit message quality, amending, or squashing
- `git log`, `git blame`, `git diff`, `git show` usage
- `git bisect` for regression hunting
- Rewriting history: `rebase -i`, squash, `filter-repo`
- Recovering lost commits or branches via `git reflog`

## Do Not Trigger
- Branch strategy decisions (→ `git-branching`)
- Remote push/fetch operations (→ `git-remotes`)

## Core Rules

1. Write commit messages in imperative mood: `Fix login redirect` not `Fixed` or `Fixing`.
2. Keep subject line ≤ 72 chars; add a blank line before the body if explanation is needed.
3. Squash WIP / fixup commits before merging — keep mainline history meaningful.
4. Use `git rebase -i` for local cleanup; coordinate with team before rewriting pushed commits.
5. Use `git bisect run <script>` to automate regression search.
6. `git reflog` recovers any HEAD position from the last 90 days — always check before panic.
7. Prefer `git filter-repo` over deprecated `git filter-branch` for bulk rewrites.
8. Verify rewrites with `git log --oneline --graph` before any force-push.

> Full detail: `@git-historian` or `/git-history`
