---
name: api-deprecate
description: Generate a complete deprecation package for an API endpoint or field. Produces deprecation headers, OpenAPI annotations, a migration guide, and a consumer notification draft.
---

# /api-deprecate Command

Produces everything needed to safely deprecate an API endpoint, field, or version — from HTTP headers to consumer-facing migration docs.

## Usage

```
/api-deprecate <what is being deprecated and what replaces it>
```

## Examples

```
/api-deprecate GET /v1/orders — replaced by GET /v2/orders
/api-deprecate `legacyId` field in order response — use `id` instead
/api-deprecate POST /users/register — replaced by POST /auth/signup
/api-deprecate the `format=xml` query parameter — JSON only going forward
```

## What This Does

Produces a complete deprecation package:

1. **HTTP headers** — `Deprecation`, `Sunset`, `Link` (RFC 8594)
2. **OpenAPI annotation** — `deprecated: true` with description
3. **Sunset timeline** — calculated based on API audience
4. **Migration guide** — step-by-step for consumers
5. **Notification draft** — email/docs announcement ready to send
6. **Monitoring note** — what to track during the deprecation window

## Sunset Timeline Rules

| API Audience | Minimum Deprecation Window |
|---|---|
| Public / third-party | 6 months |
| Partner / B2B | 3 months |
| Internal teams | 30 days |
| Undocumented / experimental | At discretion (announce 2 weeks) |

Default: 6 months from today unless audience specified.

## Steps Claude Follows

### Step 1 — Parse the Deprecation
- What exactly is being deprecated (endpoint / field / parameter / version)
- What replaces it (successor URL, field name, behavior)
- Who the consumers are (public / partner / internal)

### Step 2 — Calculate Dates
- Deprecation start: today
- Sunset date: today + minimum window for audience
- Removal date: sunset date + 30-day final warning period

### Step 3 — Generate Artifacts

**A. HTTP Headers**
```http
Deprecation: true
Sunset: <RFC 7231 date>
Link: <successor-url>; rel="successor-version"
```

**B. OpenAPI annotation**
```yaml
deprecated: true
description: |
  ⚠️ Deprecated as of YYYY-MM-DD. Sunset: YYYY-MM-DD.
  Use [successor] instead. See migration guide: [URL]
```

**C. Sunset response (after sunset date)**
```http
HTTP/1.1 410 Gone
Content-Type: application/json

{
  "code": "ENDPOINT_SUNSET",
  "message": "This endpoint was removed on YYYY-MM-DD.",
  "successor": "https://api.example.com/v2/orders",
  "migrationGuide": "https://docs.example.com/migration/v1-to-v2"
}
```

**D. Migration guide**
Structured as:
```
## Migrating from [old] to [new]

### What changed
[One paragraph: what is different and why]

### Before (deprecated)
[Code example using old API]

### After (recommended)
[Code example using new API]

### Step-by-step
1. [Action]
2. [Action]

### Timeline
- YYYY-MM-DD: Deprecation announced
- YYYY-MM-DD: Sunset date (last day of support)
- YYYY-MM-DD: Endpoint removed (returns 410)

### Need help?
[Contact/support channel]
```

**E. Consumer notification draft**
```
Subject: [API Name] Deprecation Notice — Action Required by [Sunset Date]

We are deprecating [endpoint/field/version] effective [date].

What's changing: [one sentence]
When: Sunset on [date], removed on [date]
What to do: [one sentence action]
Migration guide: [URL]

Timeline: ...
Questions: ...
```

**F. Monitoring recommendation**
- Track usage of deprecated endpoint via API gateway logs
- Alert if traffic is still > 0 within 30 days of sunset
- Identify top consumers from logs to notify directly

---

## Output Format

```
## Deprecation Package: [what is deprecated]

### Timeline
- Deprecation start: YYYY-MM-DD
- Sunset date: YYYY-MM-DD
- Removal date: YYYY-MM-DD
- Audience: [public/partner/internal]

---

### A. HTTP Headers
[headers block]

### B. OpenAPI Annotation
[yaml block]

### C. Sunset Response (410 Gone)
[json block]

### D. Migration Guide
[migration guide]

### E. Consumer Notification
[notification draft]

### F. Monitoring
[what to watch and when to alert]
```

---

**Executing command...**

Apply the `api-change` skill. Parse what is being deprecated and what replaces it from `$args`. Infer audience (default: public). Calculate dates. Generate all six artifacts in the format above.
