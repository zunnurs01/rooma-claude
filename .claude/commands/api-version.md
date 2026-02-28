---
name: api-version
description: Plan a versioning or breaking-change strategy for an existing API. Classifies the change, recommends a versioning pattern, and produces an expand-contract migration plan with a changelog entry.
---

# /api-version Command

Takes a proposed API change and produces a complete versioning plan: classification, strategy, migration phases, and changelog.

## Usage

```
/api-version <describe the change you want to make>
```

## Examples

```
/api-version rename `customerId` to `buyerId` in the orders response
/api-version remove the deprecated /v1/products endpoint
/api-version make `email` required on POST /users (currently optional)
/api-version add a `tags` array field to the product schema
/api-version split the monolithic /search endpoint into /products/search and /orders/search
```

## What This Does

1. **Classify** the change as breaking or non-breaking
2. **Select** the right versioning strategy
3. **Plan** the expand-contract migration with phases and dates
4. **Write** the changelog entry
5. **Generate** deprecation headers if applicable

## Steps Claude Follows

### Step 1 — Change Classification

Applies the `api-change` skill classification rules:

- Identifies every affected surface: path, method, field, type, behavior
- Labels each change: **Breaking** / **Non-Breaking**
- Provides the exact rule that applies
- If mixed: treats the entire change as breaking

### Step 2 — Strategy Selection

Picks one versioning pattern:

| Scenario | Strategy |
|---|---|
| Non-breaking addition | No version bump — deploy directly |
| Breaking, major redesign | URL path versioning (`/v2/`) |
| Breaking, single field/behavior | Expand-Contract (no new version) |
| Internal API, frequent changes | Header versioning (`API-Version: YYYY-MM-DD`) |

### Step 3 — Migration Plan

For breaking changes, produces an expand-contract plan:

```
Phase 1 — Expand (deploy now):
  - What to add alongside the old behavior
  - Old behavior remains fully functional
  - Duration: [N weeks/months]

Phase 2 — Notify (start deprecation clock):
  - Add Deprecation + Sunset headers
  - Publish migration guide
  - Notify known consumers
  - Duration: minimum 6 months for external APIs

Phase 3 — Contract (remove old behavior):
  - What gets removed
  - What returns for removed endpoints (410 Gone)
  - Target date: [Sunset date]
```

For non-breaking changes, produces:

```
Deploy plan:
  - Confirm change is additive
  - Add to changelog as [Added]
  - No consumer notification required
```

### Step 4 — Output Package

Delivers four artifacts:

1. **Classification summary** — breaking/non-breaking with reasoning
2. **Strategy recommendation** — which pattern and why
3. **Migration plan** — phases with concrete actions and dates
4. **Changelog entry** — formatted and ready to paste

## Output Format

```
## Versioning Plan: [change description]

### Classification
Type: BREAKING / NON-BREAKING
Reason: [specific rule triggered]
Affected surface: [paths, fields, behaviors]

---

### Strategy: [URL Versioning / Expand-Contract / Header Versioning / Direct Deploy]
[One sentence justification]

---

### Migration Plan

**Phase 1 — Expand** (target: [date])
- [Action 1]
- [Action 2]

**Phase 2 — Notify** (target: [date], duration: 6 months)
- Add headers:
  Deprecation: true
  Sunset: [RFC date]
  Link: <[successor URL]>; rel="successor-version"
- [Communication actions]

**Phase 3 — Contract** (target: [sunset date])
- [Removal actions]
- Removed endpoints return: 410 Gone

---

### Changelog Entry

## [X.Y.Z] - YYYY-MM-DD

### Breaking Changes
- [entry]

### Deprecated
- [entry]

### Added / Fixed
- [entry]
```

---

**Executing command...**

Apply the `api-change` skill. Analyze the change described in `$args`. Classify it, select a strategy, produce the migration plan and changelog entry in the format above.
