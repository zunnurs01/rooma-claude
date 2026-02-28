---
name: git-workflow
description: Generates a distributed collaboration workflow guide with remote topology, sync procedures, and a contribution checklist.
---

# /git-workflow Command

## Usage
```
/git-workflow [team or scenario description]
```

## Examples
```
/git-workflow open-source project with external contributors via fork
/git-workflow 5-person team, single shared repository, feature branches
/git-workflow monorepo with multiple maintainers per subsystem
```

## What This Does
1. Identifies the workflow pattern (centralized, fork-based, integration-manager, or dictator-lieutenant)
2. Defines remote topology (origin, upstream, and named remotes)
3. Produces setup commands for new contributors
4. Documents the daily sync procedure
5. Generates a PR/contribution checklist

## Output Format
```
## Remote Workflow: [Workflow Name]

### Remote Topology
| Remote | Role | URL pattern |
|---|---|---|

### Setup (new contributor)
```bash
[exact commands]
```

### Daily Sync
```bash
[exact commands]
```

### Contribution Checklist
- [ ] ...
```

---

**Executing command...**

Parse `$args` for team structure and repository model. Invoke the `@git-collaborator` protocol. If no args provided, ask: (1) shared repo or fork model? (2) team size? (3) any special review or CI requirements?
