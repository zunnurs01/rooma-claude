---
name: git-internals
description: Traces a Git object, ref, or concept through plumbing commands to explain exactly how Git stores and manages data.
---

# /git-internals Command

## Usage
```
/git-internals [object, concept, or command]
```

## Examples
```
/git-internals HEAD — trace HEAD to the current commit object
/git-internals how does rebase work internally
/git-internals packfiles — explain delta compression and gc
/git-internals git reset --hard internals
```

## What This Does
1. Identifies the subject: a SHA, a ref, a concept, or a porcelain command's internals
2. Traces the object graph from ref → commit → tree → blob using plumbing commands
3. Shows exact `cat-file`, `ls-tree`, `rev-parse` commands
4. Explains how the concept maps back to familiar porcelain commands

## Output Format
```
## Git Internals: [Subject]

### Object Graph
```
[ASCII tree of objects with types and SHAs]
```

### Plumbing Commands
```bash
[ordered commands to explore the subject]
```

### Porcelain ↔ Plumbing Mapping
[Explanation]
```

---

**Executing command...**

Parse `$args` for the object, ref, or concept to explore. Invoke the `@git-internals-explorer` protocol. Always show at least one `git cat-file -p` trace. If `$args` is empty, ask what the user wants to understand about Git internals.
