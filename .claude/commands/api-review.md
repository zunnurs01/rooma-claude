---
name: api-review
description: Audit an existing OpenAPI spec or API design against REST conventions, security, and consistency rules. Returns a scored report with prioritized findings.
---

# /api-review Command

Audits an API spec or design against established quality criteria. Returns a scored report with findings grouped by severity.

## Usage

```
/api-review <paste spec or describe the API>
```

## Examples

```
/api-review [paste OpenAPI YAML here]
/api-review GET /user-list returns all users as array with no pagination
/api-review POST /api/createOrder with orderId in query string
```

## What This Does

Claude will audit the provided spec or description across six dimensions and return:
- A score per dimension (0–10)
- Overall score (0–100)
- Findings by severity: Critical / Warning / Suggestion
- Actionable fix for every finding

## Audit Dimensions

### 1. Resource Design (0–20 pts)
- Paths use plural nouns, no verbs
- Proper nesting for owned resources
- HTTP methods match semantics (GET = safe, PUT = idempotent, etc.)
- No redundant endpoints (e.g., both `/getUser` and `/users/{id}`)

### 2. Schema Quality (0–20 pts)
- All schemas in `components/schemas` (no inline duplicates)
- `required` explicitly declared
- Types use `format` where applicable (uuid, date-time, email)
- `readOnly` / `writeOnly` used correctly
- Consistent field naming (camelCase)

### 3. Response Consistency (0–20 pts)
- Correct status codes per operation
- Shared `Error` schema on all `4xx`/`5xx`
- Collection responses have pagination envelope
- `201 Created` includes `Location` header
- `204 No Content` has no body

### 4. Security (0–20 pts)
- Security scheme declared in `components/securitySchemes`
- Security applied globally or per-operation
- No sensitive data in path/query parameters
- Auth scope declared per-operation

### 5. Documentation Quality (0–10 pts)
- `description` on every path, operation, and non-obvious property
- At least one `example` on request bodies and key responses
- `operationId` present and unique on all operations
- `info.contact` or `info.description` present

### 6. Change Safety (0–10 pts)
- `deprecated: true` operations have `description` with migration path
- No unnecessary `required` on response fields (breaks future extensibility)
- Enum values are stable and documented

---

## Severity Levels

| Level | Meaning | Example |
|---|---|---|
| **Critical** | Breaks consumers or violates REST fundamentals | Verb in path, missing auth, wrong status code |
| **Warning** | Degrades usability or creates future breaking-change risk | No pagination, no error schema, missing `required` |
| **Suggestion** | Polish and best practice | Missing description, no example, inconsistent naming |

---

## Output Format

```
## API Review Report

### Score: XX/100

| Dimension          | Score |
|--------------------|-------|
| Resource Design    | X/20  |
| Schema Quality     | X/20  |
| Response Consistency | X/20 |
| Security           | X/20  |
| Documentation      | X/10  |
| Change Safety      | X/10  |

---

### Critical (must fix before publishing)
1. [Finding] — [Why it matters] — [Fix]

### Warnings (fix before next release)
1. [Finding] — [Why it matters] — [Fix]

### Suggestions (nice to have)
1. [Finding] — [Why it matters] — [Fix]

---

### Corrected Spec
[Only sections that need changes, as a diff or targeted YAML block]
```

---

**Executing command...**

Apply the `openapi` skill. Audit the spec or description provided in `$args`. Score all six dimensions. List every finding with severity and a concrete fix. Deliver the report in the format above.
