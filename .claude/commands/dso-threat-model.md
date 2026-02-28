---
name: dso-threat-model
description: Generates a STRIDE threat model for a named component, data flow, or system.
---

# /dso-threat-model Command

## Usage
```
/dso-threat-model [component or system]
```

## Examples
```
/dso-threat-model user authentication flow
/dso-threat-model payment microservice
/dso-threat-model S3 bucket + Lambda data pipeline
```

## What This Does
1. Decomposes `$args` into actors, data flows, trust boundaries, and assets
2. Draws a text-form Data Flow Diagram (DFD)
3. Runs STRIDE analysis across every trust boundary crossing and data store
4. Rates each threat by Likelihood × Impact → P1 / P2 / P3
5. Maps every P1 and P2 threat to a concrete mitigation with owner and verification method

## Output Format
```
# Threat Model — [component]
## Data Flow Diagram
## Assets (with classification)
## STRIDE Threat Register (table)
## Mitigations (table: Threat ID → Control → Owner → Verification)
## Residual Risks
```

---

**Executing command...**

Invoke `@dso-threat-modeler` with `$args` as the scope.
Ask the user to describe: entry points, external actors, sensitive data types, and any existing security controls.
Then run the full Threat Modeling Protocol (Phase 1–4) and deliver the model using `@.claude/templates/dso-threat-model.md`.
