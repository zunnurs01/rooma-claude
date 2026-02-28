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
| `ui-` | UI design: hierarchy, color, typography, polish | Book 3 |
| `evo-` | Evolutionary architecture: fitness functions, coupling, incremental change | Book 4 |
| `dso-` | DevSecOps: shift-left security, pipeline hardening, secrets management, threat modeling | Book 5 |
| `git-` | Git version control: branching, history, remotes, internals, and customization | Book 6 |
| `idea-` | Pre-build reality check: scan for existing solutions before writing new project code | Book 7 |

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

## Book 3 — Refactoring UI

### Skills (auto-loaded, lean)
| Skill | Triggers on |
|---|---|
| `ui-hierarchy` | Visual hierarchy, sizing, weight, contrast, spatial relationships |
| `ui-color` | Color palettes, HSL, design tokens, theming |
| `ui-typography` | Font choices, type scales, line-height, letter spacing |

### Agents (on-demand)
| Agent | Use when |
|---|---|
| `@ui-designer` | Full UI audit: hierarchy, color, spacing, typography (scored 0–100) |
| `@ui-polisher` | Finishing touches on a structurally sound UI: shadows, radius, interactions |
| `@ui-color-architect` | Build a complete HSL color system from scratch |

### Commands (on-demand)
| Command | Use when |
|---|---|
| `/ui-audit [screen]` | Audit a component or screen for design quality |
| `/ui-color [description]` | Generate a full color palette with 9-shade scales |
| `/ui-polish [component]` | Apply finishing touches to an existing component |

### Templates (on-demand)
| Template | Use for |
|---|---|
| `.claude/templates/ui-color-scale.md` | HSL color scale scaffold (50–900, CSS + Tailwind) |
| `.claude/templates/ui-spacing-scale.md` | Spacing and type scale scaffold |

---

## Book 4 — Building Evolutionary Architectures

### Skills (auto-loaded, lean)
| Skill | Triggers on |
|---|---|
| `evo-fitness` | fitness functions, architectural tests, quality gates, measurable characteristics |
| `evo-coupling` | component dependencies, modularity, afferent/efferent coupling, connascence |
| `evo-change` | incremental change, strangler fig, schema migration, deployment strategies |

### Agents (on-demand)
| Agent | Use when |
|---|---|
| `@evo-assessor` | Auditing a system for evolutionary fitness — gaps, coupling hotspots, risk areas |
| `@evo-fitness-designer` | Designing fitness functions for a specific architectural characteristic |
| `@evo-migrator` | Planning an incremental architectural migration with rollback |

### Commands (on-demand)
| Command | Use when |
|---|---|
| `/evo-assess [system]` | Score a system's evolutionary readiness |
| `/evo-fitness [concern]` | Generate fitness functions for a named architectural concern |
| `/evo-migrate [change]` | Produce a step-by-step incremental migration plan |

### Templates (on-demand)
| Template | Use for |
|---|---|
| `.claude/templates/evo-fitness-function.md` | Fitness function definition scaffold |
| `.claude/templates/evo-adr.md` | Evolutionary Architecture Decision Record |

---

## Book 5 — The DevSecOps Playbook

### Skills (auto-loaded, lean)
| Skill | Triggers on |
|---|---|
| `dso-shift-left` | SAST, DAST, SCA, dependency scanning, pipeline security gates |
| `dso-secrets` | Hardcoded credentials, env vars, vault, secret rotation |
| `dso-compliance` | SOC 2, NIST, CIS, IaC scanning, policy-as-code, audit evidence |

### Agents (on-demand)
| Agent | Use when |
|---|---|
| `@dso-auditor` | Full DevSecOps posture audit — scored report across 6 dimensions |
| `@dso-threat-modeler` | STRIDE threat modeling for a system, component, or data flow |
| `@dso-pipeline-hardener` | Hardening a CI/CD pipeline config with security gates |

### Commands (on-demand)
| Command | Use when |
|---|---|
| `/dso-audit [target]` | Produce a scored DevSecOps posture report |
| `/dso-threat-model [component]` | Generate a STRIDE threat model |
| `/dso-harden [pipeline-file]` | Emit a hardened pipeline config with security gates |

### Templates (on-demand)
| Template | Use for |
|---|---|
| `.claude/templates/dso-threat-model.md` | STRIDE threat model scaffold |
| `.claude/templates/dso-pipeline-gates.md` | Security gates reference for CI/CD pipelines |

---

## Book 6 — Pro Git

### Skills (auto-loaded, lean)
| Skill | Triggers on |
|---|---|
| `git-branching` | branch strategies, merging, rebasing, conflict resolution |
| `git-history` | commit hygiene, log, reflog, bisect, rewriting history |
| `git-remotes` | fetch/pull/push, remote tracking, distributed workflows |
| `git-internals` | objects (blob/tree/commit/tag), refs, packfiles, plumbing vs porcelain |

### Agents (on-demand)
| Agent | Use when |
|---|---|
| `@git-strategist` | Designing a branching model or workflow for a project/team |
| `@git-historian` | Auditing or repairing commit history, planning a rebase/cleanup |
| `@git-collaborator` | Planning remote collaboration, upstream PRs, distributed team workflows |
| `@git-internals-explorer` | Deep-diving into Git objects, refs, packfiles, plumbing commands |
| `@git-configurator` | Generating .gitconfig, .gitattributes, or hooks for a policy concern |

### Commands (on-demand)
| Command | Use when |
|---|---|
| `/git-branch [scenario]` | Recommend and scaffold a branching model |
| `/git-history [branch]` | Inspect and produce a history cleanup plan |
| `/git-workflow [team]` | Generate a distributed collaboration workflow guide |
| `/git-internals [object/concept]` | Trace a Git object or concept through plumbing commands |
| `/git-config [concern]` | Generate .gitconfig, hooks, or .gitattributes for a concern |

### Templates (on-demand)
| Template | Use for |
|---|---|
| `.claude/templates/git-branch-model.md` | Branching model scaffold (main/develop/feature/hotfix/release) |
| `.claude/templates/git-commit-convention.md` | Commit message convention and hygiene rules |
| `.claude/templates/git-hooks.md` | Client/server hook scaffolds with common gates |
| `.claude/templates/git-config.md` | .gitconfig + .gitattributes scaffold |

---

## Book 7 — Idea Scout

### Skills (auto-loaded, lean)
| Skill | Triggers on |
|---|---|
| `idea-scout` | "build me", "create a", "new project", "write a script", any from-scratch request |

### Agents (on-demand)
| Agent | Use when |
|---|---|
| `@idea-scout` | Full reality check before starting a new project — 4-dimension scored report |

### Commands (on-demand)
| Command | Use when |
|---|---|
| `/idea-scout [idea]` | Run a reality check on any new project or tool idea |

### Templates (on-demand)
| Template | Use for |
|---|---|
| `.claude/templates/idea-scout-report.md` | Reality Report scaffold with scoring rubric |

---

## Project Commands

| Command | Use when |
|---|---|
| `new book: [domain] [prefix]` | Starting tools for a new book — enforces all structure and token rules |

Scaffold formats: `.claude/templates/scaffold.md`

---

## Adding a New Book

Always use `/new-book` — it enforces naming, token budget, and registry updates automatically.
