---
name: git-internals
description: Activates on questions about Git's object model, refs, packfiles, and plumbing commands.
auto_invoke: true
tags: [git, internals, objects, refs, packfiles, plumbing, SHA]
---

# Git Internals Skill

## Triggers
- Questions about blobs, trees, commits, or annotated tags as objects
- Refs, HEAD, `packed-refs`, symbolic refs, ORIG_HEAD
- Packfiles, delta compression, loose objects, garbage collection
- Plumbing commands: `cat-file`, `hash-object`, `update-index`, `ls-tree`, `rev-parse`
- `.git/` directory structure questions

## Do Not Trigger
- Day-to-day porcelain workflows (→ other `git-*` skills)
- Server protocol or hosting setup (→ `@git-collaborator`)

## Core Rules

1. Every Git object is content-addressed by SHA-1: identical content always produces the same hash.
2. Four object types: `blob` (file content), `tree` (directory listing), `commit` (snapshot + metadata), `tag` (annotated pointer).
3. Refs are plain-text files in `.git/refs/` containing a SHA; `packed-refs` consolidates them.
4. HEAD is a symbolic ref — points to a branch name, not directly to a commit (except in detached HEAD state).
5. Packfiles bundle loose objects for transfer and storage efficiency; `git gc` triggers repacking.
6. Inspect any object: `git cat-file -p <sha>`; walk a tree: `git ls-tree -r <tree-sha>`.
7. Never manually edit `.git/` files unless you understand exactly which object you are modifying.

> Full detail: `@git-internals-explorer` or `/git-internals`
