# Template: Evolutionary Architecture Decision Record

For documenting architectural decisions that affect evolvability. Referenced by `@evo-assessor` and `@evo-migrator`.

---

## ADR Header

```markdown
# ADR-[NUMBER]: [DECISION TITLE]

Date: [YYYY-MM-DD]
Status: [Proposed | Accepted | Deprecated | Superseded by ADR-N]
Deciders: [TEAM OR INDIVIDUALS]
```

---

## Context

```markdown
## Context

[Describe the architectural situation, forces, and constraints that make this decision necessary.
Include: system boundaries affected, current coupling or characteristic gaps, and any time/risk pressure.]
```

---

## Decision

```markdown
## Decision

[State the decision clearly in one or two sentences.]

We will [ACTION] in order to [GOAL].
```

---

## Architectural Characteristics Affected

```markdown
## Characteristics Affected

| Characteristic | Before | After | Fitness Function |
|---|---|---|---|
| [CHARACTERISTIC] | [CURRENT STATE] | [TARGET STATE] | [ff-name or "TBD"] |
```

---

## Migration Pattern

```markdown
## Migration Pattern

Pattern selected: [Strangler Fig | Branch by Abstraction | Expand-Contract | Parallel Run | N/A]

Rationale: [ONE SENTENCE explaining why this pattern fits the change.]
```

---

## Consequences

```markdown
## Consequences

### Positive
- [BENEFIT 1]
- [BENEFIT 2]

### Negative / Trade-offs
- [TRADE-OFF 1]
- [TRADE-OFF 2]

### Risks
- [RISK 1] — mitigated by [MITIGATION]
```

---

## Rollback Plan

```markdown
## Rollback Plan

Trigger: [METRIC OR SIGNAL that indicates the decision should be reversed]
Action: [STEPS to reverse the decision]
Owner: [TEAM responsible for monitoring the trigger]
```

## Rules / Notes
- ADR number must be sequential and unique within the repository
- `Status: Superseded` must reference the new ADR number
- Every affected architectural characteristic should map to a fitness function (create with `/evo-fitness` if missing)
- All `[PLACEHOLDER]` values must be filled before the ADR is marked `Accepted`
