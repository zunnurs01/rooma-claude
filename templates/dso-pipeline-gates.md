# Template: CI/CD Security Gates

Reference scaffold for security gates added by `@dso-pipeline-hardener` and `/dso-harden`.
Adapt for GitHub Actions, GitLab CI, or Bitbucket Pipelines.

---

## Permissions Block (GitHub Actions)

```yaml
permissions:
  contents: read        # default read-all
  id-token: write       # OIDC only — remove if not needed
  packages: write       # container push only — remove if not needed
```

---

## Secret Scanning Gate

```yaml
- name: "[DSO] Secret scan"
  uses: gitleaks/gitleaks-action@[SHA]
  env:
    GITHUB_TOKEN: ${{ secrets.GITHUB_TOKEN }}
  with:
    config-path: .gitleaks.toml   # optional custom config
```

---

## SAST Gate

```yaml
- name: "[DSO] SAST — Semgrep"
  uses: semgrep/semgrep-action@[SHA]
  with:
    config: p/default
  env:
    SEMGREP_APP_TOKEN: ${{ secrets.SEMGREP_APP_TOKEN }}
  # Blocks on findings matching severity HIGH or CRITICAL
```

---

## SCA Gate

```yaml
# Node.js
- name: "[DSO] SCA — dependency audit"
  run: npm audit --audit-level=high
  # Exits non-zero on HIGH or CRITICAL vulnerabilities

# Container image (add after docker build)
- name: "[DSO] SCA — Trivy image scan"
  uses: aquasecurity/trivy-action@[SHA]
  with:
    image-ref: [IMAGE_NAME]:[TAG]
    severity: CRITICAL,HIGH
    exit-code: "1"
```

---

## IaC Scan Gate

```yaml
- name: "[DSO] IaC scan — Checkov"
  uses: bridgecrewio/checkov-action@[SHA]
  with:
    directory: [IaC_DIRECTORY]      # e.g., terraform/
    framework: terraform            # or helm, dockerfile, etc.
    soft-fail: false
```

---

## SBOM Generation

```yaml
- name: "[DSO] Generate SBOM"
  uses: anchore/sbom-action@[SHA]
  with:
    image: [IMAGE_NAME]:[TAG]       # or path: . for source SBOM
    format: spdx-json
    artifact-name: sbom.spdx.json
```

---

## Artifact Signing (Cosign)

```yaml
- name: "[DSO] Sign image"
  uses: sigstore/cosign-installer@[SHA]
- name: "[DSO] Push signature"
  run: cosign sign --yes [IMAGE_DIGEST]
  env:
    COSIGN_EXPERIMENTAL: "true"
```

---

## Job Timeout Guard

```yaml
jobs:
  build:
    timeout-minutes: [MAX_MINUTES]   # e.g., 20 — prevents runaway jobs
```

---

## Rules / Notes
- Replace `@[SHA]` with the full commit SHA of the action (e.g., `@abc1234`) — never use a mutable tag in production
- Gate order: secret scan → SAST → build → SCA → IaC scan → deploy to staging → DAST (optional) → deploy to prod
- `soft-fail: false` on IaC and SAST gates means the pipeline fails on findings — do not override without approval
- SBOM must be attached as a build artifact and stored for the retention period required by your compliance framework
