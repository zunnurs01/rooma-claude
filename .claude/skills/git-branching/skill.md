---
name: git-branching
description: Activates on branching, merging, and rebasing discussions; enforces sound strategy and conflict-resolution hygiene.
auto_invoke: true
tags: [git, branching, merging, rebasing, workflow]
---

# Git Branching Skill

## Triggers
- Branch creation, naming, or strategy questions
- Merge vs rebase decisions
- Conflict resolution workflows
- Long-running vs topic branch design
- Gitflow, GitHub Flow, trunk-based development

## Do Not Trigger
- Remote fetch/push operations (→ `git-remotes`)
- History rewriting or log inspection (→ `git-history`)

## Core Rules

1. Prefer `rebase` to keep topic branches linear before merging; never rebase shared branches.
2. Use `--no-ff` merge when integrating feature branches into long-running branches.
3. Name branches with a prefix: `feature/`, `fix/`, `hotfix/`, `release/`, `chore/`.
4. Delete merged branches promptly: `git branch -d` locally, `git push origin --delete` remotely.
5. Resolve conflicts by understanding both sides; use `git rerere` for recurring merge patterns.
6. Cherry-pick sparingly — it creates duplicate commits; prefer full merges or rebase.
7. For release isolation, branch from the integration branch, not from feature branches.
8. Choose workflow by release cadence: trunk-based for CI/CD, Gitflow for scheduled releases.

> Full detail: `@git-strategist` or `/git-branch`
