# Template: Fitness Function Definition

For defining a single automated architectural fitness function. Referenced by `@evo-fitness-designer` and `/evo-fitness`.

---

## Fitness Function Header

```yaml
name: [ff-kebab-case-name]
characteristic: [ARCHITECTURAL CHARACTERISTIC — e.g., "response time under load"]
dimension: [Structural | Process | Operational | Security]
execution_mode: [Triggered | Continual]
owner: [TEAM NAME]
escalation: [SLACK CHANNEL OR ON-CALL ROTATION]
```

---

## Threshold Definition

```
[METRIC NAME] [OPERATOR] [THRESHOLD VALUE]

Examples:
  p99_response_time_ms < 300
  dependency_cycles == 0
  coupling_instability < 0.70
  security_header_coverage_pct >= 100
```

Measured by: `[TOOL / LIBRARY / QUERY]`

---

## Implementation

```[language]
// [LANGUAGE: e.g., TypeScript, Python, shell]
// Sketch — replace with actual implementation

function [ffName](): boolean {
  const result = [MEASURE METRIC HERE];
  return result [OPERATOR] [THRESHOLD VALUE];
}
```

---

## CI Integration

```yaml
# Pipeline stage entry
- name: [ff-name]
  stage: [pre-merge | post-deploy | nightly]
  run: [COMMAND TO EXECUTE FITNESS FUNCTION]
  on_failure: [block | alert | rollback]
```

Prerequisites:
- [TOOL OR INFRASTRUCTURE REQUIREMENT]

---

## Failure Response

| Signal | Threshold Breached | Action |
|---|---|---|
| [METRIC] > [THRESHOLD] | [CONDITION] | [BLOCK MERGE / PAGE ON-CALL / TRIGGER ROLLBACK] |

## Rules / Notes
- One fitness function per architectural characteristic — do not combine concerns
- Execution mode `Triggered` = runs per-commit or per-PR; `Continual` = runs in production 24/7
- All `[PLACEHOLDER]` values must be filled before this function is considered active
- Version-control this file alongside the system it guards
