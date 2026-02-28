---
name: api-change
description: Activates when discussing API modifications, versioning, or deprecation. Classifies changes and recommends safe evolution strategies.
auto_invoke: true
tags: [api-versioning, breaking-change, deprecation, backward-compatibility]
---

# API Change Skill

## Triggers
- User proposes changes to an existing API path, schema, or behavior
- User mentions breaking change, backward compatibility, versioning, deprecation, migration, sunset
- Reviewing a diff that touches an API spec or route definition

## Do Not Trigger
- Designing a brand-new API with no existing consumers

## Core Rules

**Breaking** (require version strategy): removing a field/endpoint, renaming, type change, optional→required, narrowing value range, changing status codes or auth

**Non-breaking** (safe to ship): adding optional fields, new endpoints, expanding value range, bug fixes that match the documented contract

**Versioning strategy**
- Public + major redesign → URL path (`/v2/`)
- Internal + frequent small changes → header (`API-Version: YYYY-MM-DD`)
- Non-breaking addition → no version bump

**Safe evolution** — use expand-contract: add new alongside old → deprecate old → remove after sunset

**Sunset headers** (RFC 8594)
```http
Deprecation: true
Sunset: Sat, 01 Jan 2027 00:00:00 GMT
Link: <https://api.example.com/v2/orders>; rel="successor-version"
```

**Minimum deprecation window**: 6 months public · 3 months partner · 30 days internal

> Full migration plan: `/api-version` command
> Full deprecation package: `/api-deprecate` command
> Template: `.claude/templates/deprecation-notice.md`
