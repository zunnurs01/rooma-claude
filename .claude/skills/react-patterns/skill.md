---
name: react-patterns
description: Activates when designing or reviewing React components. Enforces composition, hook extraction, and component responsibility rules.
auto_invoke: true
tags: [react, components, hooks, composition, patterns]
---

# React Patterns Skill

## Triggers
- Working with `.tsx` / `.jsx` files
- User mentions component design, hooks, props, state, or composition
- User asks how to structure or refactor a React component

## Do Not Trigger
- Non-React JS/TS files (plain utilities, Node scripts, config)
- Discussing React at a conceptual level with no code in scope

## Core Rules

**Composition over inheritance** — build flexible APIs by accepting `children` or slot props, not by extending classes

**One responsibility per component** — if a component fetches, transforms, and renders, split it

**Extract logic into hooks** — stateful behaviour belongs in `use*` hooks, not component bodies; hooks are testable in isolation

**Controlled by default** — own the value and onChange; use uncontrolled (`ref`) only for DOM-imperative needs (focus, measurements)

**Lift state to the lowest common ancestor** — not higher; avoid context for state that only two siblings share

**Stable component identity** — never define a component inside another component's render; it remounts every render

**Compound components for flexible APIs**
```tsx
// ✅ consumers control layout
<Select>
  <Select.Trigger />
  <Select.Options>...</Select.Options>
</Select>
```

**Keys must be stable and unique** — never use array index for dynamic lists; use entity id

> Full detail: `@react-architect` or `@react-reviewer`
