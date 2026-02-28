---
name: evo-change
description: Activates when incremental architectural change, migration strategies, or schema evolution are discussed; enforces reversibility and small, safe steps over big-bang rewrites.
auto_invoke: true
tags: [incremental-change, migration, strangler-fig]
---

# Evolutionary Change Skill

## Triggers
- Strangler fig, branch by abstraction, or expand-contract patterns
- Schema migration, data evolution, or backward compatibility
- Architectural migration plans or phased rollouts

## Do Not Trigger
- Greenfield projects with no legacy constraints
- Refactoring within a single module with no downstream consumers

## Core Rules

1. **Never rewrite — strangle** — wrap the legacy behind an abstraction, migrate incrementally, then remove.
2. **Expand before contract** — add new capability first; remove old only after all consumers migrate.
3. **Each step must be independently deployable** — if a step requires coordinated deployment, split it.
4. **Schema changes are additive first** — add columns/fields; deprecate; delete only after full migration.
5. **Define a rollback trigger** — every migration step states the metric that triggers rollback.
6. **Feature flags gate cutover** — route traffic to new path via flag, not by removing old path.
7. **Validate fitness functions after each step** — a passing gate confirms the characteristic was preserved.

> Full detail: `@evo-migrator` or `/evo-migrate`
