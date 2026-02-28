# Template: React Performance Checklist

Pre-optimization and post-optimization checklist.
Used by `@react-optimizer` agent and `react-optimize` command.

---

## Before You Optimize

- [ ] Opened React DevTools Profiler and recorded the slow interaction
- [ ] Identified which components rendered and how many times
- [ ] Confirmed render duration exceeds acceptable threshold (> 16ms = dropped frame)
- [ ] Located the root cause (not just the symptom)

**Do not proceed without a baseline profile.**

---

## Render Cause Checklist

For each component flagged in the Profiler:

- [ ] **Props changed?** — is the new value referentially different even if logically equal?
- [ ] **Parent re-rendered?** — is the child unprotected by `React.memo`?
- [ ] **Context changed?** — does it consume a context whose value object is recreated?
- [ ] **Own state changed?** — is the state change intentional and necessary?

---

## Fix Application Checklist

### `React.memo`
- [ ] Child receives stable props (primitives or memoized references)
- [ ] Parent re-renders more often than child needs to update
- [ ] Custom comparator added only if default shallow compare is insufficient

### `useMemo`
- [ ] Computation is provably expensive (measured, not assumed)
- [ ] All values read inside are in the dependency array
- [ ] Not used purely for referential stability of small objects — use `useRef` instead

### `useCallback`
- [ ] Function is passed to a `React.memo`-wrapped child, or
- [ ] Function is in a `useEffect` / `useMemo` dependency array
- [ ] All values closed over are in the dependency array

### `startTransition`
- [ ] State update is non-urgent (search filter, tab switch, navigation)
- [ ] Urgent input (typing, clicking) is NOT wrapped in transition

### `useDeferredValue`
- [ ] Used when the prop comes from a parent (cannot use `startTransition` at the source)
- [ ] UI shows deferred value while computing updated value

### `lazy()` + `Suspense`
- [ ] Component is not needed on initial render
- [ ] `Suspense` boundary placed at a meaningful UX level
- [ ] Fallback UI is appropriate for the loading context

### Virtualization
- [ ] List renders > 100 items
- [ ] Item height is fixed or measurable
- [ ] Library chosen: `@tanstack/react-virtual` (headless) or `react-window` (simple)

---

## After Each Fix

- [ ] Re-profiled the same interaction
- [ ] Render count reduced or duration improved vs baseline
- [ ] No functional regression (behaviour unchanged)
- [ ] No new lint warnings or TypeScript errors introduced

---

## Common Mistakes to Avoid

| Mistake | Why it's wrong |
|---|---|
| Wrapping every component in `React.memo` | Adds comparison cost; only worth it when renders are expensive or frequent |
| `useMemo` for cheap computations | Memoization has overhead; not free |
| `useCallback` on every function | Only useful when the function reference matters downstream |
| Empty dep array `[]` with values read inside | Stale closure — reads initial values forever |
| Optimizing before profiling | Wastes time; may add complexity with no real gain |

---

## Performance Budget Reference

| Metric | Target |
|---|---|
| Frame budget | 16ms per frame (60fps) |
| Interaction response | < 100ms feels instant |
| Component render | < 1ms ideal; > 16ms investigate |
| Initial bundle | < 200KB JS (gzipped) for above-the-fold |
| Lazy chunk | Load on demand; no size limit but keep < 50KB per chunk |
