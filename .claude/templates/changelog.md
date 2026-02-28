# Template: API Changelog

Follow this format for all API changelog entries.
Referenced by `/api-version` and `/api-deprecate` commands.

## Format Rules

- Versions follow **Semantic Versioning**: `MAJOR.MINOR.PATCH`
  - `MAJOR` — breaking changes
  - `MINOR` — backward-compatible additions
  - `PATCH` — backward-compatible bug fixes
- Dates use **ISO 8601**: `YYYY-MM-DD`
- Entries appear in **reverse chronological order** (newest first)
- Every release must have at least one entry
- `[Unreleased]` section collects changes not yet versioned

## Change Categories (in order)

| Category | Use for |
|---|---|
| `Breaking Changes` | Any change that requires consumer updates |
| `Deprecated` | Features still working but scheduled for removal |
| `Added` | New endpoints, fields, parameters, or behaviors |
| `Changed` | Non-breaking modifications to existing behavior |
| `Fixed` | Bug fixes that align behavior with documented contract |
| `Removed` | Items that completed the deprecation lifecycle |
| `Security` | Vulnerability fixes or auth changes |

---

## Template

```markdown
# Changelog

All notable changes to this API are documented here.

Breaking changes follow the [versioning policy](link-to-policy).
Deprecated features are supported for a minimum of 6 months.

---

## [Unreleased]

### Added
-

---

## [1.2.0] - YYYY-MM-DD

### Added
- `GET /[resources]` — new `status` query parameter for filtering by resource state.
- `[Resource]` response — new optional `tags` array field (non-breaking; existing consumers can ignore).

### Fixed
- `GET /[resources]/{id}` — now returns `404` instead of `500` when the resource does not exist.

---

## [1.1.0] - YYYY-MM-DD

### Deprecated
- `GET /v1/[resources]` — sunset date: YYYY-MM-DD. Use `GET /v2/[resources]` instead.
  Migration guide: https://docs.example.com/migration/v1-to-v2

### Added
- `GET /v2/[resources]` — new version with cursor-based pagination (see migration guide).

---

## [1.0.1] - YYYY-MM-DD

### Security
- `POST /[resources]` — rate limit reduced from 1000 to 100 req/min to prevent abuse.

### Fixed
- `PATCH /[resources]/{id}` — partial update no longer overwrites unrelated fields.

---

## [1.0.0] - YYYY-MM-DD

### Added
- Initial release.
- `GET /[resources]` — list with pagination.
- `POST /[resources]` — create.
- `GET /[resources]/{id}` — get by ID.
- `PUT /[resources]/{id}` — full replace.
- `PATCH /[resources]/{id}` — partial update.
- `DELETE /[resources]/{id}` — delete.
```

---

## Entry Writing Rules

### Breaking Changes entry format
```
- `[METHOD] /[path]` — [what changed]. [Impact on consumers]. [Link to migration guide].
```
Example:
```
- `GET /orders` — removed `legacyId` field from response. Consumers must use `id` instead. See migration guide.
```

### Deprecated entry format
```
- `[METHOD] /[path]` — sunset date: YYYY-MM-DD. Use [successor] instead. Migration: [URL].
```

### Added entry format
```
- `[METHOD] /[path]` — [what was added and what it enables].
```

### Fixed entry format
```
- `[METHOD] /[path]` — [what the old behavior was] → [what the correct behavior is now].
```

---

## Versioning Decision Matrix

| Change type | Version bump |
|---|---|
| Breaking change (removal, rename, type change, required added) | MAJOR |
| New endpoint, new optional field, new optional parameter | MINOR |
| Bug fix, documentation correction | PATCH |
| Security fix (non-breaking) | PATCH |
| Security fix (breaking) | MAJOR |
