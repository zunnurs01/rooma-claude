---
name: openapi
description: Activates when working with OpenAPI specs or designing API endpoints. Enforces spec-first REST conventions.
auto_invoke: true
tags: [openapi, swagger, api-design, rest, contract]
---

# OpenAPI Skill

## Triggers
- File contains `openapi:` or `swagger:` key
- User mentions OpenAPI, Swagger, API contract, OAS, or endpoint design
- User asks to scaffold, describe, or design an API

## Do Not Trigger
- Non-API YAML (Docker, Kubernetes, GitHub Actions)
- Conceptual API discussion with no design task

## Core Rules

**Paths** — plural nouns, no verbs, kebab-case, no trailing slash
```
/orders          ✅     /getOrders       ❌
/payment-methods ✅     /paymentMethods  ❌
POST /sessions   ✅     POST /login      ❌
```

**HTTP methods** — GET (safe+idempotent), PUT (idempotent), POST (neither), DELETE (idempotent)

**Status codes**
- `201` on create + `Location` header; `204` on delete (no body)
- `400` malformed; `401` unauthenticated; `403` unauthorized; `404` missing; `422` business rule; `429` rate limited

**Schemas** — all in `components/schemas`; always declare `required`; use `readOnly` on server-generated fields; share one `Error` schema across all `4xx`/`5xx`

**Collections** — always paginated: `?page&pageSize` + envelope with `{ data[], pagination{total,page,pageSize,hasNext} }`

**Security** — declare scheme in `components/securitySchemes`; apply per-operation with scopes

> Full spec scaffold: `.claude/templates/openapi-spec.md`
> Full rules: `@api-designer` or `@api-reviewer`
