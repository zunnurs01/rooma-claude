---
name: react-hook
description: Design and scaffold a custom React hook from a behaviour description. Produces a typed, testable hook with a clear interface and usage example.
---

# react-hook Command

## Usage

```
react-hook [behaviour description]
```

## Examples

```
react-hook debounced value with configurable delay
react-hook fetch data from a URL with loading, error, and data states
react-hook track whether an element is visible in the viewport
react-hook manage a multi-step form with validation per step
react-hook local storage sync for a given key and default value
```

## What This Does

1. Derives the hook's interface: inputs, return value, internal state
2. Identifies side effects and their cleanup requirements
3. Scaffolds the hook with correct dependency arrays
4. Produces a usage example and test scaffold

## Steps Claude Follows

### Step 1 — Define the Interface

```
Name:    use[BehaviourNoun]
Input:   [parameters the caller passes in]
Returns: [value, state, handlers the caller gets back]
Effects: [any useEffect, subscription, or external call]
```

### Step 2 — Identify Risks

Check for:
- **Stale closure** — does any effect read state/props not in its dep array?
- **Memory leak** — does any subscription, timer, or async op need cleanup?
- **Infinite loop** — does any effect set state that triggers itself?

### Step 3 — Scaffold

Follow `.claude/templates/react-hook.md` exactly.

### Step 4 — Deliver

1. Hook file (complete)
2. Usage example
3. Minimal test scaffold (what to test, not full implementation)

## Output Format

```tsx
// use[Name].ts
[complete hook]
```

```tsx
// Usage
[minimal usage example]
```

```tsx
// Tests to write
[describe blocks with test names — no implementation]
```

**Design decisions:**
- [Any assumption about inputs, debounce behaviour, error shape, etc.]

---

**Executing command...**

Apply the `react-patterns` skill. Parse `$args` into hook name, interface, effects, and risks. Scaffold using the react-hook template. Output hook file, usage, and test scaffold.
