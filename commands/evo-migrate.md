---
name: evo-migrate
description: Produces a phased, incremental migration plan for an architectural change using the appropriate evolutionary pattern and rollback triggers at every step.
---

# /evo-migrate Command

## Usage
```
/evo-migrate [architectural change description]
```

## Examples
```
/evo-migrate extract billing from monolith into standalone service
/evo-migrate replace synchronous HTTP calls between OrderService and InventoryService with async events
/evo-migrate add tenant_id column to orders table without downtime
```

## What This Does
1. Accepts a description of the architectural change
2. Selects the appropriate migration pattern (Strangler Fig, Branch by Abstraction, Expand-Contract, Parallel Run)
3. Decomposes the change into independently deployable steps
4. Assigns a rollback trigger and validation gate to each step
5. Produces a migration plan table and pre/post checklists

## Output Format

```
## Migration Plan: [Change Description]

**Pattern**: [pattern name]
**Characteristic Preserved**: [name]
**Fitness Functions Validating This**: [ff-name, ff-name]

### Steps
| # | Action | Validation Gate | Rollback Trigger | Owner |
|---|---|---|---|---|
| 1 | [action] | [gate] | [trigger] | [team] |
| N | [action] | [gate] | [trigger] | [team] |

### Pre-Migration Checklist
- [ ] Fitness functions defined and passing baseline
- [ ] Feature flags in place for cutover steps
- [ ] Rollback tested in staging
- [ ] Monitoring alerts configured for rollback triggers

### Post-Migration Cleanup
[Steps to remove legacy path, dead flags, deprecated schema]
```

---

**Executing command...**

The user has described an architectural change in `$args`. Run the full `@evo-migrator` protocol. If fitness functions for the relevant characteristic are missing, flag that gap and recommend `/evo-fitness` before proceeding. Produce the complete migration plan.
