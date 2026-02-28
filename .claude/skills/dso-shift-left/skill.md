---
name: dso-shift-left
description: Activates when code scanning, SAST, DAST, or SCA is discussed; enforces shift-left security rules for pipeline integration.
auto_invoke: true
tags: [devsecops, sast, dast, sca, pipeline]
---

# Shift-Left Security Skill

## Triggers
- SAST, DAST, SCA, dependency scanning keywords
- Discussions of security gates in CI/CD pipelines
- Code review requests touching security-sensitive logic
- Vulnerability remediation or CVE references

## Do Not Trigger
- Pure infrastructure or networking discussions (use `dso-compliance`)
- Secret or credential handling (use `dso-secrets`)

## Core Rules

1. **Fail fast**: security scans must run before build — block merge on HIGH/CRITICAL findings.
2. **SAST first**: static analysis (e.g., Semgrep, Snyk Code) runs on every PR.
3. **SCA mandatory**: dependency scan (e.g., `npm audit`, Trivy) checks direct + transitive deps.
4. **DAST in staging**: dynamic tests run post-deploy to a non-production env; never block prod directly.
5. **Fix, don't suppress**: suppressions require a tracked issue with expiry date.
6. **Baseline drift**: compare scan results against last-known-good; alert on new findings only.
7. **Remediation SLA**: CRITICAL ≤ 24 h, HIGH ≤ 7 days, MEDIUM ≤ 30 days.

> Full detail: `@dso-auditor` or `/dso-audit`
