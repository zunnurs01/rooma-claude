---
name: dso-audit
description: Produces a scored DevSecOps posture report for a system or repository.
---

# /dso-audit Command

## Usage
```
/dso-audit [target]
```

## Examples
```
/dso-audit payment-service
/dso-audit .github/workflows/ci.yml
/dso-audit https://github.com/org/repo (describe the repo)
```

## What This Does
1. Collects pipeline config, dependency manifests, IaC files, and secrets posture from `$args`
2. Evaluates six dimensions: Shift-Left, Secrets, Pipeline Integrity, IaC Security, Compliance, Incident Readiness
3. Scores each dimension 0–100 with a weighted overall score
4. Classifies all findings: CRITICAL / HIGH / MEDIUM / LOW
5. Assigns remediation SLAs and outputs a prioritized action list

## Output Format
```
# DevSecOps Posture Report — [target]
Overall Score: [0–100] / [Grade]

## Dimension Scores (table)
## Critical Findings (with Fix + SLA)
## High Findings (with Fix + SLA)
## Medium / Low Findings (summary table)
## Recommended Next Steps (priority order)
```

---

**Executing command...**

Invoke `@dso-auditor` with `$args` as the audit target.
Ask the user to paste or describe: pipeline config files, package manifests, IaC snippets, and any known compliance frameworks in scope.
Then run the full Audit Protocol (Phase 1–4) and deliver the report.
