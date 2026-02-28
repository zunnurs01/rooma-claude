---
name: react-optimize
description: Analyze a React component or hook for performance problems and produce a prioritized fix plan with before/after code.
---

# react-optimize Command

## Usage

```
react-optimize [paste component or describe the problem]
```

## Examples

```
react-optimize [paste ProductList component — re-renders on every keystroke]
react-optimize SearchResults re-renders all 200 items when one changes
react-optimize the Dashboard page feels slow when switching tabs
react-optimize [paste useDataFetch hook — seems to loop]
```

## What This Does

1. Reads the component/hook and identifies render triggers
2. Classifies each problem by root cause
3. Produces a fix plan ordered by impact-to-complexity ratio
4. Provides before/after code for each fix with a verification step

## Steps Claude Follows

### Step 1 — Identify Render Triggers

For each piece of state, prop, or context the component reads:
- Does it change more often than the component needs to update?
- Is a new reference created on every render (object, array, function)?
- Is an expensive computation run inline without memoization?

### Step 2 — Classify

Map each trigger to a fix category:

| Root cause | Fix |
|---|---|
| Unstable prop reference | `useMemo` / `useCallback` at call site |
| Child re-renders unnecessarily | `React.memo` on child |
| Expensive inline computation | `useMemo` in component |
| Heavy update blocks UI | `startTransition` |
| Large list fully rendered | Virtualization |
| Component loaded eagerly | `lazy()` + `Suspense` |
| Context re-renders all consumers | Split or memoize context value |

### Step 3 — Prioritize

Order fixes by: **high impact + low complexity first**

Skip any fix where complexity cost outweighs the render gain.

### Step 4 — Deliver

For each fix: before → after code + how to verify in React Profiler.

## Output Format

```
## Optimization Plan: [Component Name]

### Identified Problems
1. [Problem] — [root cause] — impact: high/medium/low

### Fix Plan

**Fix 1 — [Title]**
Before:
[code]

After:
[code]

Why: [what this prevents]
Verify: [React Profiler step to confirm]

### Skip (complexity not worth it)
- [Any optimization that adds complexity without measurable gain]
```

---

**Executing command...**

Apply the `react-perf` skill. Analyze the component or description in `$args`. Identify render triggers, classify by root cause, prioritize fixes by impact-to-complexity, deliver before/after code with verification steps.
