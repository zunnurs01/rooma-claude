# Template: Deprecation Notice

Complete package for deprecating an API endpoint, field, or version.
Referenced by the `/api-deprecate` command.

---

## Part 1: HTTP Response Headers

Add to every response from the deprecated endpoint.

```http
Deprecation: true
Sunset: [Day, DD Mon YYYY HH:MM:SS GMT]
Link: <https://api.example.com/[successor-path]>; rel="successor-version",
      <https://docs.example.com/migration/[guide-slug]>; rel="deprecation"
```

**Sunset date format** (RFC 7231):
```
Sat, 01 Jan 2027 00:00:00 GMT
```

---

## Part 2: OpenAPI Annotation

Add to the deprecated operation or field in the spec.

**Deprecated endpoint:**
```yaml
/[deprecated-path]:
  get:
    operationId: [operationId]
    deprecated: true
    summary: "[Original summary] (deprecated)"
    description: |
      ⚠️ **Deprecated** as of [YYYY-MM-DD]. Sunset date: **[YYYY-MM-DD]**.

      Use [`[METHOD] [successor-path]`]([link to successor in docs]) instead.

      Migration guide: [https://docs.example.com/migration/[guide-slug]]
```

**Deprecated response field:**
```yaml
[fieldName]:
  type: string
  deprecated: true
  description: |
    ⚠️ Deprecated as of [YYYY-MM-DD]. Use `[successorField]` instead.
    This field will be removed on [YYYY-MM-DD].
```

---

## Part 3: Sunset Response (410 Gone)

Return this after the sunset date. Remove the endpoint from the gateway.

```http
HTTP/1.1 410 Gone
Content-Type: application/json
```

```json
{
  "code": "ENDPOINT_SUNSET",
  "message": "This endpoint was permanently removed on [YYYY-MM-DD].",
  "successor": "https://api.example.com/[successor-path]",
  "migrationGuide": "https://docs.example.com/migration/[guide-slug]"
}
```

---

## Part 4: Migration Guide

Publish this at `https://docs.example.com/migration/[guide-slug]`.

```markdown
# Migrating from [deprecated endpoint/field] to [successor]

## Overview

[One paragraph: what changed, why it changed, and what the successor offers.]

## Timeline

| Date | Event |
|---|---|
| [YYYY-MM-DD] | Deprecation announced |
| [YYYY-MM-DD] | `Deprecation` and `Sunset` headers added to responses |
| [YYYY-MM-DD] | Sunset date — last day of support |
| [YYYY-MM-DD] | Endpoint removed — returns `410 Gone` |

## What Changed

| | Deprecated | Successor |
|---|---|---|
| Endpoint | `[METHOD] [old-path]` | `[METHOD] [new-path]` |
| Auth scope | `[old-scope]` | `[new-scope]` |
| [Field name] | `[old-field]` | `[new-field]` |
| [Other difference] | [old behavior] | [new behavior] |

## Before (Deprecated)

```[language]
// Using the deprecated endpoint
[code example showing old usage]
```

## After (Successor)

```[language]
// Using the successor endpoint
[code example showing new usage]
```

## Step-by-Step Migration

1. **[Step 1 title]**
   [Description of what to do]

2. **[Step 2 title]**
   [Description of what to do]

3. **[Step 3 title]**
   [Description of what to do. Include any auth scope changes.]

4. **Test your integration**
   [Describe how to verify the migration is complete]

## Handling Both During Transition

If you need to support both the old and new endpoints during migration:

```[language]
// Example of toggling between old and new
[code showing feature-flag or dual-support pattern]
```

## Frequently Asked Questions

**What happens if I don't migrate by the sunset date?**
After [YYYY-MM-DD], the endpoint returns `410 Gone`. Your integration will stop working.

**Can I request an extension?**
[Contact info / policy]

**Who can I contact for help?**
[Support channel: Slack, email, GitHub issues, etc.]
```

---

## Part 5: Consumer Notification

Send to all known consumers at deprecation start and 30 days before sunset.

### Initial Announcement

```
Subject: Action Required — [API Name] Deprecation Notice ([endpoint/feature])

Hi [Team/Consumer name],

We are writing to inform you that [endpoint/feature] is being deprecated
and will be removed on [sunset date].

──────────────────────────────────────────
What is changing:  [One sentence]
When:              Deprecated now | Removed on [YYYY-MM-DD]
What you must do:  Migrate to [successor] before [YYYY-MM-DD]
Migration guide:   [URL]
──────────────────────────────────────────

Why we are making this change:
[One paragraph explaining the reason — new version, consolidation, security, etc.]

Timeline:
• Today:           Deprecation headers added to all responses
• [Date]:          30-day warning — final reminder sent
• [Sunset date]:   Last day the endpoint is supported
• [Removal date]:  Endpoint returns 410 Gone

Need help? [Support channel / contact]

[Team Name]
```

### 30-Day Reminder

```
Subject: Reminder — [API Name] Sunset in 30 Days ([endpoint/feature])

Hi [Team/Consumer name],

This is a reminder that [endpoint/feature] will be permanently removed
on [sunset date] — 30 days from now.

If you have not yet migrated to [successor], please do so immediately.

Migration guide: [URL]
Support: [contact]

[Team Name]
```

---

## Part 6: Changelog Entry

Add to the API changelog at deprecation start and again at removal.

**At deprecation:**
```markdown
### Deprecated
- `[METHOD] /[path]` — sunset date: [YYYY-MM-DD].
  Use `[METHOD] /[successor-path]` instead.
  Migration guide: [URL]
```

**At removal:**
```markdown
### Removed
- `[METHOD] /[path]` — removed after deprecation period ending [YYYY-MM-DD].
  Returns `410 Gone`. See migration guide: [URL]
```

---

## Deprecation Timeline by Audience

| Audience | Minimum Window |
|---|---|
| Public / third-party | 6 months |
| Partner / B2B | 3 months |
| Internal teams | 30 days |
| Undocumented / experimental | 2 weeks (announce first) |
