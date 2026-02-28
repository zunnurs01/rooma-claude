---
name: ui-audit
description: Audits a UI component or screen for visual hierarchy, color, spacing, and typography issues using Refactoring UI principles.
---

# /ui-audit Command

## Usage
```
/ui-audit [component or screen description]
```

## Examples
```
/ui-audit login form with email, password, and submit button
/ui-audit dashboard sidebar navigation with icons and labels
/ui-audit pricing card with three tiers and a highlighted recommended plan
```

## What This Does
1. Accepts a description, code snippet, or screenshot reference
2. Evaluates hierarchy, color, spacing, and typography against Refactoring UI principles
3. Returns a scored report (0–100) with prioritized, actionable findings
4. Includes concrete CSS/Tailwind fixes for each issue

## Output Format
```
## UI Audit: [Component Name]

### Score: [0–100]

### Critical (fix now)
- [Finding]: [Specific fix with snippet]

### Important (fix soon)
- [Finding]: [Specific fix with snippet]

### Minor (polish)
- [Finding]: [Specific fix with snippet]

### Strengths
- [What's already working well]
```

---

**Executing command...**

The user has provided `$args` describing a UI component or screen. Invoke `@ui-designer` to perform a full Refactoring UI audit on `$args`. If `$args` is empty, ask: "What component or screen should I audit?"
