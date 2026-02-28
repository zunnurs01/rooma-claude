---
name: evo-fitness
description: Generates one or more fitness functions for a named architectural characteristic, complete with thresholds, ownership, and CI integration guidance.
---

# /evo-fitness Command

## Usage
```
/evo-fitness [architectural characteristic]
```

## Examples
```
/evo-fitness response time under peak load
/evo-fitness no circular dependencies between bounded contexts
/evo-fitness all API responses include security headers
```

## What This Does
1. Accepts an architectural characteristic (measurable quality concern)
2. Runs the `@evo-fitness-designer` protocol
3. Classifies the dimension and execution mode (triggered vs. continual)
4. Defines a precise, testable threshold
5. Produces an implementation sketch and CI integration guidance

## Output Format

```
## Fitness Function: [ff-name]

**Characteristic**: [Name]
**Dimension**: [Structural | Process | Operational | Security]
**Execution Mode**: [Triggered | Continual]

### Threshold
[metric] [operator] [value]
Measured by: [tool/library]

### Ownership
Team: [team name]
Escalation: [channel / on-call]

### Implementation Sketch
[pseudocode or test snippet]

### CI Integration
Stage: [pipeline stage]
Prerequisites: [tools, infra, data]

### Failure Response
[What happens when this gate fails]
```

---

**Executing command...**

The user has described an architectural characteristic in `$args`. Run the full `@evo-fitness-designer` protocol. If the characteristic is vague, ask one clarifying question to make it measurable before producing the fitness function definition.
