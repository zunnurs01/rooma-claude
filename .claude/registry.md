# Tool Registry

Navigation index for all Claude tools in this project.
**Not auto-loaded.** Reference manually when needed: `@.claude/registry.md`

---

## How Tools Are Organized

| Type | Loads | Location | Naming |
|---|---|---|---|
| Skills | Auto (every session) — keep lean | `skills/{name}/skill.md` | `{domain}-{topic}` |
| Agents | On-demand (`@agent-name`) | `agents/{name}.md` | `{domain}-{role}` |
| Commands | On-demand (`/command-name`) | `commands/{name}.md` | `{domain}-{action}` |
| Templates | On-demand (explicit ref) | `templates/{name}.md` | `{domain}-{artifact}` |

## Domain Prefix Convention

| Prefix | Domain | Source |
|---|---|---|
| `api-` | API lifecycle, design, governance | Book 1 |
| `react-` | React component patterns, performance, rendering | Book 2 |

---

## Book 1 — API Management

### Skills (auto-loaded, lean)
| Skill | Triggers on |
|---|---|
| `openapi` | OpenAPI files, endpoint design, spec keywords |
| `api-change` | API modifications, versioning, deprecation |
| `api-security` | Auth, JWT, OAuth, rate limiting, CORS |

### Agents (on-demand)
| Agent | Use when |
|---|---|
| `@api-designer` | Designing a new API resource from a requirement |
| `@api-reviewer` | Auditing a spec before publishing (scores 0–100) |
| `@api-lifecycle` | Deciding what an API needs next (Create→Retire) |
| `@api-governance` | Cross-API decisions, ADRs, portfolio audits |

### Commands (on-demand)
| Command | Use when |
|---|---|
| `/api-design [resource]` | Scaffold a new OpenAPI spec |
| `/api-review [spec]` | Audit an existing spec |
| `/api-version [change]` | Plan a versioning or breaking-change strategy |
| `/api-deprecate [what → successor]` | Generate full deprecation package |

### Templates (on-demand)
| Template | Use for |
|---|---|
| `.claude/templates/openapi-spec.md` | Base OpenAPI 3.1 scaffold |
| `.claude/templates/changelog.md` | API changelog format |
| `.claude/templates/adr.md` | API Decision Record |
| `.claude/templates/deprecation-notice.md` | Full deprecation package |

---

## Book 2 — Fluent React

### Skills (auto-loaded, lean)
| Skill | Triggers on |
|---|---|
| `react-patterns` | Component design, hooks, composition, JSX |
| `react-perf` | Performance, memo, lazy, Suspense, profiling |
| `react-rendering` | Rendering models, concurrent features, server components |

### Agents (on-demand)
| Agent | Use when |
|---|---|
| `@react-architect` | Designing component structure and state topology |
| `@react-optimizer` | Diagnosing and fixing React performance issues |
| `@react-reviewer` | Reviewing components for correctness, patterns, accessibility |

### Commands (on-demand)
| Command | Use when |
|---|---|
| `react-component [description]` | Scaffold a typed React component |
| `react-hook [description]` | Design a custom hook |
| `react-optimize [component]` | Analyze and produce an optimization plan |

### Templates (on-demand)
| Template | Use for |
|---|---|
| `.claude/templates/react-component.md` | Functional component scaffold (TypeScript + hooks) |
| `.claude/templates/react-hook.md` | Custom hook scaffold |
| `.claude/templates/react-perf-checklist.md` | Performance optimization checklist |

---

## Project Commands

| Command | Use when |
|---|---|
| `new book: [domain] [prefix]` | Starting tools for a new book — enforces all structure and token rules |

Scaffold formats: `.claude/templates/scaffold.md`

---

## Adding a New Book

Always use `/new-book` — it enforces naming, token budget, and registry updates automatically.
