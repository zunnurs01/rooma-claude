---
name: api-design
description: Scaffold a new API resource following REST and OpenAPI best practices. Produces a ready-to-use OpenAPI 3.x spec from a plain-language resource description.
---

# /api-design Command

Designs a complete OpenAPI 3.x spec for a new API resource from a plain-language description.

## Usage

```
/api-design <resource description>
```

## Examples

```
/api-design orders resource with status tracking
/api-design user profile with avatar upload
/api-design payment methods for a customer
/api-design product catalog with search and filtering
```

## What This Does

Given a resource description, Claude will:

1. **Identify the resource** — name, ownership, relationships
2. **Define endpoints** — standard CRUD + any domain-specific operations
3. **Design schemas** — request bodies, response envelopes, error shape
4. **Apply security** — declare appropriate security scheme per operation
5. **Add pagination** — for all collection endpoints
6. **Output OpenAPI YAML** — complete, valid, paste-ready

## Steps Claude Follows

### Step 1 — Resource Analysis
- Extract the primary resource noun (singular and plural)
- Identify parent resource if nested (`/users/{userId}/orders`)
- List attributes: required vs optional, types, constraints
- Identify domain-specific actions beyond CRUD (e.g., `POST /orders/{id}/cancel`)

### Step 2 — Endpoint Set
Standard set per resource:

| Method | Path | Purpose |
|---|---|---|
| `GET` | `/resources` | List (paginated) |
| `POST` | `/resources` | Create |
| `GET` | `/resources/{id}` | Get by ID |
| `PUT` | `/resources/{id}` | Full replace |
| `PATCH` | `/resources/{id}` | Partial update |
| `DELETE` | `/resources/{id}` | Remove |

Add domain actions only when they cannot be modeled as resource state changes.

### Step 3 — Schema Design
- All schemas in `components/schemas`
- `Create` (request body — no id, no readOnly fields)
- `Update` (PATCH body — all fields optional)
- `Resource` (full response — includes id, timestamps)
- `ResourceList` (paginated collection envelope)
- `Error` (shared error shape)

### Step 4 — Output

Delivers:
```
1. OpenAPI 3.x YAML spec (complete)
2. Design decisions log (what was assumed and why)
3. Open questions (anything that needs caller input)
```

## Output Format

```yaml
openapi: "3.1.0"
info:
  title: ...
  version: "1.0.0"
paths:
  ...
components:
  schemas:
    ...
  securitySchemes:
    ...
```

Followed by:

**Design Decisions:**
- [List of assumptions made]

**Open Questions:**
- [Anything requiring clarification before finalizing]

## Quality Gates (auto-applied from `openapi` skill)

- [ ] All paths are plural nouns, no verbs
- [ ] Every operation has a unique `operationId`
- [ ] All error responses use shared `Error` schema
- [ ] Collection endpoints include pagination
- [ ] Security scheme declared and applied
- [ ] `required` declared on all schemas

---

**Executing command...**

Apply the `openapi` skill throughout. Use `$args` as the resource description. Follow the 4-step process above. Output the complete OpenAPI YAML, then list design decisions and open questions.
