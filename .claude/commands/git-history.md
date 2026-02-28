---
name: git-history
description: Inspects a branch's commit history and produces a targeted cleanup plan with exact shell commands.
---

# /git-history Command

## Usage
```
/git-history [branch or concern]
```

## Examples
```
/git-history feature/payment — squash WIP commits before merge
/git-history main — find the commit that introduced a regression
/git-history — accidentally committed .env file, remove from all history
```

## What This Does
1. Identifies the history problem category (WIP commits, bad messages, secrets, regression hunt)
2. Selects the appropriate tool (`rebase -i`, `bisect`, `filter-repo`, `reflog`)
3. Produces a safety backup step as Step 1
4. Outputs numbered shell commands with verification steps
5. Flags force-push requirements with a team coordination warning

## Output Format
```
## History Cleanup Plan: [Branch / Concern]

### Problem Identified
[Description]

### Cleanup Steps
```bash
# Step 1 — Backup
git branch backup/[branch]

# Step 2 — [Action]
[exact command]

# Verify
git log --oneline --graph
```

### ⚠️ Push Warning (if applicable)
[Force-push guidance with --force-with-lease]
```

---

**Executing command...**

Parse `$args` for branch name and concern description. Invoke the `@git-historian` protocol. Always include a backup branch as Step 1. Flag any force-push requirements prominently with `--force-with-lease`. If `$args` is empty, ask: (1) which branch? (2) what problem needs fixing?
