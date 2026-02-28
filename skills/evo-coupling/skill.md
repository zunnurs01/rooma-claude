---
name: evo-coupling
description: Activates when component dependencies, modularity, or architectural coupling are discussed; enforces low coupling and high cohesion as evolutionary prerequisites.
auto_invoke: true
tags: [coupling, modularity, dependencies]
---

# Evolutionary Coupling Skill

## Triggers
- Afferent/efferent coupling, connascence, or dependency analysis
- Module boundaries, package structure, or service decomposition
- Circular dependencies or inappropriate intimacy between components

## Do Not Trigger
- Simple import statements within a single bounded context
- Database schema design unrelated to service boundaries

## Core Rules

1. **Measure before judging** — use instability (Ce / (Ca + Ce)) to quantify coupling objectively.
2. **Stable components should be abstract** — high stability + high concreteness = fragile core.
3. **Identify connascence type** — name > type > meaning > position > algorithm (weakest to strongest).
4. **Prefer connascence of name** — refactor stronger connascence downward.
5. **Circular dependencies block evolution** — break cycles before adding fitness functions.
6. **Bounded contexts are coupling firewalls** — changes inside a context must not leak outside.
7. **Track coupling over time** — a rising instability trend signals architectural drift.

> Full detail: `@evo-assessor` or `/evo-assess`
