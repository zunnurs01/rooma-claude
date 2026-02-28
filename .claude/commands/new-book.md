---
name: new-book
description: Scaffold all Claude tools for a new book domain. Enforces the project structure, naming convention, and token budget rules. Always run this before building tools for a new book.
---

# /new-book Command

Guides the creation of a complete, correctly structured tool set for a new book domain.

## Usage

Tell Claude directly — no slash syntax needed:

```
new book: [domain-name] [prefix]
```

## Examples

```
new book: System Design sys
new book: Domain-Driven Design ddd
new book: API Security in Practice apisec
```

---

## What This Does

Runs a structured 6-step process that produces all tools for a new book domain
following the exact project conventions — naming, token budget, and load category.

---

## Step 1 — Register the Domain

Before creating any file, add the new domain to the registry:

Edit `.claude/registry.md`:
- Add prefix to the **Domain Prefix Convention** table
- Add a new **Book N — [Domain Name]** section with empty tables for Skills, Agents, Commands, Templates

Edit `.claude/CLAUDE.md`:
- Add one line under `## Domains`: `- \`{prefix}-*\` — [one-line description]`

---

## Step 2 — Identify the Tools

From the book's core concepts, derive:

| Tool type | How many | Rule |
|---|---|---|
| Skills | 2–4 | One per major cross-cutting concern (auto-loaded — keep lean) |
| Agents | 2–5 | One per autonomous domain role |
| Commands | 2–5 | One per explicit user action |
| Templates | 2–4 | One per reusable artifact |

State the proposed tool list and wait for confirmation before creating any files.

---

## Step 3 — Create Skills (lean)

For each skill, create `.claude/skills/{prefix}-{topic}/skill.md`.

**Token budget: ≤ 50 lines per skill. No exceptions.**

Follow this exact structure:

```markdown
---
name: {prefix}-{topic}
description: [One sentence: when it activates and what it enforces.]
auto_invoke: true
tags: [{tag1}, {tag2}, {tag3}]
---

# [Skill Name] Skill

## Triggers
- [Condition 1]
- [Condition 2]

## Do Not Trigger
- [Exception 1]

## Core Rules

[5–8 rules maximum. Use inline code for examples. No exhaustive tables.]

> Full detail: `@{prefix}-{agent}` or `/{prefix}-{command}`
```

After creating all skills, verify: `wc -l .claude/skills/*/skill.md` — each must be ≤ 50 lines.

---

## Step 4 — Create Agents (full detail, lazy-loaded)

For each agent, create `.claude/agents/{prefix}-{role}.md`.

No line limit — agents only load when explicitly called.

Follow this exact structure:

```markdown
---
name: {prefix}-{role}
description: [2 sentences: what this agent does and when to invoke it.]
---

# [Agent Name]

## Core Mission
[One sentence prime directive.]

Prime directives:
- [Directive 1]
- [Directive 2]

---

## When to Use This Agent
✅ Use when: [specific conditions]
❌ Do not use when: [boundaries — point to other agents]

---

## [Domain] Protocol

### Phase 1 — [Phase Name]
[Steps]

### Phase 2 — [Phase Name]
[Steps]

[Additional phases as needed]

---

## Output Format
[Exact output structure Claude must produce]

---

## Quality Gate (self-check before delivering)
- [ ] [Criterion 1]
- [ ] [Criterion 2]
```

---

## Step 5 — Create Commands (full detail, lazy-loaded)

For each command, create `.claude/commands/{prefix}-{action}.md`.

Follow this exact structure:

```markdown
---
name: {prefix}-{action}
description: [One sentence: what this command produces.]
---

# /{prefix}-{action} Command

## Usage
\```
/{prefix}-{action} [argument]
\```

## Examples
\```
/{prefix}-{action} example 1
/{prefix}-{action} example 2
\```

## What This Does
[Numbered list of steps Claude follows]

## Output Format
[Exact output structure]

---

**Executing command...**

[Instruction telling Claude what to do when invoked, referencing $args]
```

---

## Step 6 — Create Templates (full detail, never auto-loaded)

For each template, create `.claude/templates/{prefix}-{artifact}.md`.

Follow this exact structure:

```markdown
# Template: [Artifact Name]

[One sentence: what this template is for and which tool references it.]

---

## [Section 1]

\```[format]
[Fill-in-the-blank scaffold with [PLACEHOLDER] values]
\```

## Rules / Notes
[Any formatting rules or decisions the template enforces]
```

---

## Step 7 — Update Registry

After all files are created, update `.claude/registry.md`:
- Fill in the Skills, Agents, Commands, Templates tables for the new book section
- Verify the domain prefix is unique and not a substring of another prefix

---

## Final Checklist

Before declaring the book complete:

- [ ] `CLAUDE.md` has one-line domain entry
- [ ] `registry.md` has full section for this book
- [ ] Every skill is ≤ 50 lines
- [ ] Every skill ends with `> Full detail:` pointer to agent or command
- [ ] Every agent has a `## When to Use` section with ✅ and ❌
- [ ] Every agent has a `## Quality Gate` self-check
- [ ] Every command ends with `**Executing command...**` block
- [ ] Every template uses `[PLACEHOLDER]` for fill-in values
- [ ] No `@`-imports added to `CLAUDE.md` (templates stay lazy)
- [ ] **Start a new Claude session before the next book** — context accumulated during tool creation drains tokens. A fresh session costs nothing and resets the window.

---

**Executing command...**

Parse `$args` for domain name and prefix. If not provided, ask:
1. What is the book's domain name? (used in registry and file descriptions)
2. What prefix? (2–6 chars, lowercase, no existing conflict — check registry.md)

Then run Steps 1–7 in order. Pause after Step 2 to confirm the proposed tool list.
