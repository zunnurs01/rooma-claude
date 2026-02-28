# Template: STRIDE Threat Model

Fill-in scaffold for threat models produced by `@dso-threat-modeler` and `/dso-threat-model`.

---

## Header

```markdown
# Threat Model — [SYSTEM_OR_COMPONENT_NAME]
Date: [YYYY-MM-DD]
Author: [TEAM_OR_ROLE]
Scope: [ONE_SENTENCE_SCOPE]
Review date: [YYYY-MM-DD]
```

---

## Data Flow Diagram

```
[EXTERNAL_ACTOR] --[DATA_TYPE]--> [PROCESS_NAME] --[DATA_TYPE]--> [DATA_STORE]
                                        |
                               Trust boundary: [BOUNDARY_NAME]
                                        |
                             [INTERNAL_ACTOR] --[DATA_TYPE]--> [DOWNSTREAM_SERVICE]
```

---

## Assets

```markdown
| Asset | Classification | Owner | Notes |
|-------|---------------|-------|-------|
| [ASSET_NAME] | PUBLIC / INTERNAL / CONFIDENTIAL / SECRET | [TEAM] | [OPTIONAL_NOTE] |
```

---

## STRIDE Threat Register

```markdown
| ID | Category | Threat Description | Target | Likelihood | Impact | Priority |
|----|----------|--------------------|--------|------------|--------|----------|
| T-01 | Spoofing | [THREAT] | [TARGET] | Low/Med/High | Low/Med/High/Critical | P1/P2/P3 |
| T-02 | Tampering | [THREAT] | [TARGET] | | | |
| T-03 | Repudiation | [THREAT] | [TARGET] | | | |
| T-04 | Info Disclosure | [THREAT] | [TARGET] | | | |
| T-05 | Denial of Service | [THREAT] | [TARGET] | | | |
| T-06 | Elevation of Privilege | [THREAT] | [TARGET] | | | |
```

---

## Mitigations

```markdown
| Threat ID | Mitigation Control | Owner | Verification Method | Status |
|-----------|--------------------|-------|---------------------|--------|
| T-01 | [CONTROL_DESCRIPTION] | [TEAM] | [TEST/SCAN/AUDIT] | Open / In Progress / Done |
```

---

## Residual Risks

```markdown
| Risk | Justification for Acceptance | Review Date |
|------|------------------------------|-------------|
| [RISK_DESCRIPTION] | [REASON] | [YYYY-MM-DD] |
```

## Rules / Notes
- Priority P1 = High likelihood + High/Critical impact; must have mitigation before launch
- Priority P2 = Medium risk; must have mitigation within sprint
- Priority P3 = Low risk; log and schedule
- Every accepted residual risk requires a named owner and a review date
- `Classification` follows: PUBLIC (no harm if disclosed), INTERNAL (embarrassing), CONFIDENTIAL (regulatory impact), SECRET (business-critical)
