---
name: evo-fitness
description: Activates when fitness functions, architectural quality gates, or measurable characteristics are discussed; enforces automated, objective evaluation over manual review.
auto_invoke: true
tags: [fitness-functions, architecture, quality-gates]
---

# Evolutionary Fitness Skill

## Triggers
- Fitness functions, architectural tests, or automated quality gates
- Measurable architectural characteristics (scalability, security, performance)
- Architecture CI/CD pipelines or continuous evaluation

## Do Not Trigger
- Unit/integration tests unrelated to architecture
- Performance benchmarks for a single function or endpoint

## Core Rules

1. **Every characteristic must be measurable** — "the system is scalable" is invalid; "p99 < 200ms under 10k RPS" is valid.
2. **Prefer atomic fitness functions** — one function, one concern.
3. **Fitness functions belong in CI** — manual checks rot; automate or drop them.
4. **Distinguish triggered vs. continual** — triggered runs per-commit; continual monitors production 24/7.
5. **Name by characteristic** — `ff-scalability`, `ff-security-headers`, not `test-arch`.
6. **Thresholds must have owners** — each fitness function names a team responsible for failures.
7. **Log all failures with context** — threshold breached, timestamp, triggering change.

> Full detail: `@evo-fitness-designer` or `/evo-fitness`
