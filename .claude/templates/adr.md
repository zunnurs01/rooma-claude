# Template: API Decision Record (ADR)

Use for any significant API design decision with portfolio-wide implications.
Referenced by the `api-governance` agent.

## When to Write an ADR

Write an ADR when:
- A decision will affect more than one API
- A decision is hard to reverse once consumers depend on it
- Two valid approaches exist and the team needs to align on one
- A standard is being established or changed
- A previous decision is being overridden

Do not write an ADR for:
- Implementation details invisible to consumers
- Decisions that only affect one API with no cross-team impact
- Obvious choices with no real alternatives

## Numbering

ADRs are numbered sequentially: `ADR-001`, `ADR-002`, etc.
Store as: `.claude/decisions/ADR-NNN-short-title.md`

---

## Template

```markdown
# ADR-[NNN]: [Decision Title]

**Date**: YYYY-MM-DD
**Status**: Proposed | Accepted | Deprecated | Superseded by ADR-[NNN]
**Owner**: [Team or person responsible]
**Scope**: [Which APIs, domains, or teams this applies to]

---

## Context

[What situation, constraint, or question forced this decision?

Include:
- The problem being solved
- Technical or organizational constraints
- Consumer requirements or expectations
- Any time pressure or triggers]

---

## Decision

[State the decision clearly and concisely.

One or two sentences. This is what will be enforced.]

---

## Rationale

[Why this option was chosen over alternatives.

Address:
- The primary reason this option wins
- Key trade-offs accepted
- What would have to change for a different option to be chosen]

---

## Alternatives Considered

| Option | Pros | Cons | Reason Rejected |
|---|---|---|---|
| [Option A — the chosen one] | [Benefit 1], [Benefit 2] | [Trade-off 1] | — (selected) |
| [Option B] | [Benefit] | [Cost] | [Why it lost] |
| [Option C] | [Benefit] | [Cost] | [Why it lost] |

---

## Consequences

### Positive
- [Benefit 1 this decision creates]
- [Benefit 2]

### Negative / Trade-offs
- [Cost or limitation accepted]
- [What becomes harder or impossible]

### Migration Impact
- [What existing APIs must change to comply, if any]
- [Timeline for migration, if needed]
- [Who is affected]

---

## Compliance Criteria

An API is compliant with this decision when:

- [ ] [Verifiable criterion 1 — specific and testable]
- [ ] [Verifiable criterion 2]
- [ ] [Verifiable criterion 3]

---

## Review Date

[Optional: Date when this decision should be revisited, e.g., after 1 year or after a specific milestone]

Next review: YYYY-MM-DD
```

---

## Example: Completed ADR

```markdown
# ADR-001: Use URL Path Versioning for All Public APIs

**Date**: 2026-03-01
**Status**: Accepted
**Owner**: Platform Team
**Scope**: All public-facing APIs

---

## Context

As the API portfolio grows, we need a consistent versioning strategy across all
public APIs. Without a standard, teams have used URL versioning, header versioning,
and content negotiation interchangeably, creating confusion for external consumers
who work with multiple APIs.

Consumers have explicitly asked for predictable, visible version identifiers.

---

## Decision

All public APIs must use URL path versioning with a `/vN/` prefix
(e.g., `/v1/orders`, `/v2/orders`).

---

## Rationale

URL versioning is explicit and visible in logs, browser tools, and API gateways
without any special tooling. It is the most widely understood convention among
external developers and requires no custom headers or content negotiation logic
on the client side.

---

## Alternatives Considered

| Option | Pros | Cons | Reason Rejected |
|---|---|---|---|
| URL versioning (`/v1/`) | Visible, cacheable, simple routing | Changes URLs on major version | — (selected) |
| Header versioning (`API-Version: 2024-01-01`) | Clean URLs | Invisible in browser, harder to test | External consumers unfamiliar with this pattern |
| Content negotiation (`Accept: application/vnd.api.v2+json`) | HTTP-native, resource-level control | Complex client implementation | Too high a burden for external consumers |

---

## Consequences

### Positive
- Consumers can target a specific version using only the URL
- Gateway routing by version requires no header parsing
- Old and new versions can coexist and be tested side-by-side

### Negative / Trade-offs
- Major versions require path changes in all clients
- Maintaining two live versions increases operational overhead

### Migration Impact
- Existing APIs without a version prefix must add `/v1/` and redirect old paths
- Migration window: 6 months for external APIs

---

## Compliance Criteria

- [ ] All public API paths begin with `/vN/` where N is a positive integer
- [ ] No public API uses `API-Version` headers as the primary versioning mechanism
- [ ] Old paths without version prefix return `301 Moved Permanently` to `/v1/` equivalent

---

Next review: 2027-03-01
```
