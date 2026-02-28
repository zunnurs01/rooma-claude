---
name: api-security
description: Activates when designing or reviewing API authentication, authorization, or rate limiting. Enforces layered API security patterns.
auto_invoke: true
tags: [api-security, oauth2, jwt, rate-limiting, cors, authentication]
---

# API Security Skill

## Triggers
- User mentions auth, token, OAuth, JWT, API key, CORS, rate limit, scopes
- Designing or reviewing security schemes in an OpenAPI spec
- Discussing access control, threat surface, or API abuse protection

## Do Not Trigger
- UI login flows with no API contract in scope
- Database access controls unrelated to an HTTP API

## Core Rules

**Authentication by consumer type**
- User-facing app → OAuth 2.0 Authorization Code + PKCE
- Server-to-server → OAuth 2.0 Client Credentials
- Internal / simple → API Key in header only (never query string)
- Highest trust → mTLS

**JWT validation** — always verify: signature, `iss`, `aud`, `exp`; reject `alg: none`

**Scopes** — least privilege; declare per-operation in spec
```
{resource}:read · {resource}:write · {resource}:delete
```

**Authorization** — check resource ownership per request; return `403` when resource exists but caller has no access (never `404`)

**Rate limiting** — respond with `429` + `Retry-After`; include headers: `X-RateLimit-Limit`, `X-RateLimit-Remaining`, `X-RateLimit-Reset`

**CORS** — never `Access-Control-Allow-Origin: *` when credentials are involved; maintain explicit origin allowlist

**Never** — sensitive data in query strings; credentials in logs; `alg: none` JWT

> Full security design: `@api-designer` or `@api-reviewer`
