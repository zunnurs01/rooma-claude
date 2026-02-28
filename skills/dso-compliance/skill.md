---
name: dso-compliance
description: Activates when compliance frameworks, policy-as-code, controls, or audit evidence are mentioned; enforces automation-first compliance rules.
auto_invoke: true
tags: [devsecops, compliance, policy, controls, iac]
---

# Compliance-as-Code Skill

## Triggers
- SOC 2, ISO 27001, NIST, CIS Benchmarks, PCI-DSS references
- IaC security scanning (Checkov, tfsec, kics) discussions
- Policy-as-code, OPA, or Rego keywords
- Audit evidence, control mapping, or compliance reporting

## Do Not Trigger
- Application-level security scanning (use `dso-shift-left`)
- Secrets or credential topics (use `dso-secrets`)

## Core Rules

1. **Policy-as-code**: every compliance control must have a machine-readable policy; no manual-only checks.
2. **IaC scanning**: Terraform/Helm/Dockerfile must pass Checkov or tfsec before apply.
3. **Evidence automation**: generate audit artifacts (logs, scan reports) automatically — never hand-crafted.
4. **Control traceability**: each policy links to the control ID it satisfies (e.g., `SOC2-CC6.1`).
5. **Drift detection**: continuous compliance checks run on a schedule, not just at deploy time.
6. **Exemptions tracked**: any policy exception requires an approved ticket with expiry.
7. **Immutable logs**: audit logs must be tamper-evident (append-only store or signed).

> Full detail: `@dso-auditor` or `/dso-audit`
