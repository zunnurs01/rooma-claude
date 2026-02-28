---
name: dso-secrets
description: Activates when credentials, API keys, vaults, or environment variables appear; enforces secret hygiene and zero-hardcoded-secret rules.
auto_invoke: true
tags: [devsecops, secrets, vault, credentials, env]
---

# Secrets Management Skill

## Triggers
- Hardcoded strings that look like keys, tokens, or passwords
- `.env`, `vault`, `secret`, `credential`, `AWS_`, `API_KEY` keywords
- Discussion of secret rotation, injection, or storage

## Do Not Trigger
- Generic environment variable discussion unrelated to secrets
- Infrastructure scanning (use `dso-compliance`)

## Core Rules

1. **No hardcoded secrets**: refuse to write literal credentials in source; use `process.env.VAR` or vault references.
2. **`.gitignore` gate**: `.env*` files must be listed before any commit involving secrets.
3. **Vault-first**: prefer secret stores (Vault, AWS Secrets Manager, GitHub Secrets) over env files in production.
4. **Least privilege**: each service gets its own scoped secret; no shared root credentials.
5. **Short-lived tokens**: prefer ephemeral credentials (OIDC, assume-role) over long-lived keys.
6. **Rotation policy**: static keys must have rotation schedule ≤ 90 days documented.
7. **Exposure response**: if a secret appears in plaintext, treat as compromised — rotate immediately.

> Full detail: `@dso-auditor` or `/dso-audit`
