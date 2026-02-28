---
name: dso-harden
description: Emits a hardened CI/CD pipeline config with security gates, pinned dependencies, and least-privilege runner settings.
---

# /dso-harden Command

## Usage
```
/dso-harden [pipeline-file or description]
```

## Examples
```
/dso-harden .github/workflows/ci.yml
/dso-harden GitLab CI pipeline for a Node.js service
/dso-harden Bitbucket pipeline deploying to AWS ECS
```

## What This Does
1. Parses the pipeline config in `$args` (file path or pasted content)
2. Inventories all jobs, steps, third-party actions, secrets, and runner settings
3. Applies the full hardening checklist: pin to SHA, least-privilege tokens, SAST gate, SCA gate, secret scan, SBOM, artifact signing
4. Emits the hardened config as a diff (default) or full file
5. Produces a Change Log explaining each modification

## Output Format
```
## Hardening Summary (platform, change count)
## Change Log (table: Type | Description | Reason)
## Hardened Pipeline Config (yaml block)
## Remaining Gaps (unautomated checks)
```

---

**Executing command...**

Invoke `@dso-pipeline-hardener` with `$args` as the pipeline target.
Ask the user to paste the pipeline file content if not already provided.
Apply the Hardening Protocol (Phase 1–4) using `@.claude/templates/dso-pipeline-gates.md` as the gate reference.
Output format: diff by default; ask if the user prefers a full file.
