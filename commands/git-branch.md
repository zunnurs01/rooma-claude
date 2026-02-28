---
name: git-branch
description: Recommends and scaffolds a branching model tailored to the project's team size and release cadence.
---

# /git-branch Command

## Usage
```
/git-branch [scenario]
```

## Examples
```
/git-branch small team with weekly releases
/git-branch solo developer, CI/CD pipeline, single production environment
/git-branch enterprise team, multiple supported versions, quarterly releases
```

## What This Does
1. Parses the scenario for team size, release cadence, and environment count
2. Selects the appropriate base model (trunk-based, GitHub Flow, Gitflow, or custom)
3. Produces a branch inventory table with naming conventions
4. Defines merge policies per branch type
5. Outputs a hotfix and release procedure

## Output Format
```
## Branching Model: [Model Name]

### Branch Inventory
| Branch | Purpose | Lifetime | Naming Pattern |
|---|---|---|---|

### Merge Policies
[Per branch type]

### Hotfix Procedure
[Numbered steps]

### Release Procedure
[Numbered steps]
```

---

**Executing command...**

Parse `$args` as a team/project scenario. If no args provided, ask:
1. Team size (solo / small 2–5 / medium 5–20 / large 20+)
2. Release cadence (continuous / sprint / scheduled / ad-hoc)
3. Supported versions (one / multiple)

Invoke the `@git-strategist` protocol to produce the branching model. Use the `git-branch-model` template as the output scaffold.
