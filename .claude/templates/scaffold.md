# Template: Tool Scaffold Reference

Canonical formats for all tool types. Used by `/new-book` command.
**Never auto-loaded.** Reference as: `@.claude/templates/scaffold.md`

---

## Skill — ≤ 50 lines, auto-loaded every session

```markdown
---
name: {prefix}-{topic}
description: [One sentence: activates when X, enforces Y.]
auto_invoke: true
tags: [{tag1}, {tag2}]
---

# [Skill Name] Skill

## Triggers
- [Specific condition]
- [Specific condition]

## Do Not Trigger
- [Exception]

## Core Rules

**[Rule group]** — [rule in one line]
\```
[good example]  ✅     [bad example]  ❌
\```

**[Rule group]** — [rule in one line]

**[Rule group]** — [rule in one line]

**[Rule group]** — [rule in one line]

**[Rule group]** — [rule in one line]

> Full detail: `@{prefix}-{agent}` or `/{prefix}-{command}`
```

**Budget check**: `wc -l skills/{prefix}-{topic}/skill.md` must be ≤ 50.

---

## Agent — no line limit, lazy-loaded on `@{name}`

```markdown
---
name: {prefix}-{role}
description: [Sentence 1: what it does. Sentence 2: when to invoke it.]
---

# [Agent Name]

## Core Mission

**[Prime directive in one sentence.]**

Prime directives:
- [Directive 1]
- [Directive 2]
- [Directive 3]

---

## When to Use This Agent

✅ Use when:
- [Specific scenario]
- [Specific scenario]

❌ Do not use when:
- [Boundary — name the right tool instead]

---

## [Domain] Protocol

### Phase 1 — [Name]
[Steps Claude follows]

### Phase 2 — [Name]
[Steps Claude follows]

### Phase 3 — [Name]
[Steps Claude follows]

---

## Output Format

\```
[Exact output structure with section headers]
\```

---

## Quality Gate (self-check before delivering)

- [ ] [Verifiable criterion]
- [ ] [Verifiable criterion]
- [ ] [Verifiable criterion]
```

---

## Command — no line limit, lazy-loaded on `/name`

```markdown
---
name: {prefix}-{action}
description: [One sentence: what this command produces.]
---

# /{prefix}-{action} Command

## Usage

\```
/{prefix}-{action} [argument description]
\```

## Examples

\```
/{prefix}-{action} concrete example 1
/{prefix}-{action} concrete example 2
\```

## What This Does

1. [Step 1]
2. [Step 2]
3. [Step 3]

## Steps Claude Follows

### Step 1 — [Name]
[Detail]

### Step 2 — [Name]
[Detail]

## Output Format

\```
[Exact output structure]
\```

---

**Executing command...**

Apply the `{prefix}-{skill}` skill. [Instruction referencing $args.] Output in the format above.
```

---

## Template — no line limit, never auto-loaded

```markdown
# Template: [Artifact Name]

[One sentence: what this is for and which tool references it.]

---

## [Section heading]

\```[yaml|json|markdown|http]
# All fill-in values use [PLACEHOLDER] format
[scaffold content]
\```

## [Rules / Notes section if needed]

| Column | Rule |
|---|---|
| [aspect] | [rule] |
```

---

## Registry Entry (update after each new book)

Add to `.claude/registry.md` under `## Book N — [Domain]`:

```markdown
### Skills (auto-loaded, lean)
| Skill | Triggers on |
|---|---|
| `{prefix}-{topic}` | [trigger description] |

### Agents (on-demand)
| Agent | Use when |
|---|---|
| `@{prefix}-{role}` | [use case] |

### Commands (on-demand)
| Command | Use when |
|---|---|
| `/{prefix}-{action} [arg]` | [use case] |

### Templates (on-demand)
| Template | Use for |
|---|---|
| `.claude/templates/{prefix}-{artifact}.md` | [use case] |
```
