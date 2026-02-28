---
name: evo-assess
description: Scores a system's evolutionary readiness across coupling, fitness function coverage, and change safety.
---

# /evo-assess Command

## Usage
```
/evo-assess [system description or component list]
```

## Examples
```
/evo-assess payments service with OrderService, InvoiceService, NotificationService
/evo-assess monolithic e-commerce app — see attached module list
```

## What This Does
1. Accepts a system description, module list, or dependency graph
2. Runs the `@evo-assessor` protocol across four dimensions
3. Scores each dimension 0–100 with evidence
4. Surfaces top 3 blocking risks with recommended next actions
5. Outputs a structured assessment report

## Output Format

```
## Evolutionary Fitness Assessment: [System Name]

### Overall Score: [0–100]

### Dimension Scores
| Dimension | Score | Status |
|---|---|---|
| Coupling Health | [0–100] | [Good / At Risk / Critical] |
| Fitness Function Coverage | [0–100] | [Good / At Risk / Critical] |
| Change Safety | [0–100] | [Good / At Risk / Critical] |
| Conway's Law Alignment | [0–100] | [Good / At Risk / Critical] |

### Top 3 Risks
1. [Risk] — [Evidence] — [Impact]
2. [Risk] — [Evidence] — [Impact]
3. [Risk] — [Evidence] — [Impact]

### Recommended Next Actions
1. [Action] → resolves [Risk]
2. [Action] → resolves [Risk]
3. [Action] → resolves [Risk]
```

---

**Executing command...**

The user has provided `$args` describing a system to assess. Run the full `@evo-assessor` protocol. Ask for dependency graph, deployment topology, or existing test/monitoring setup if not provided. Produce the scored assessment report above.
