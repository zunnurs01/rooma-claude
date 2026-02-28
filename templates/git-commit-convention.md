# Template: Git Commit Convention

Scaffold for a project commit message convention. Referenced by `@git-historian` and `/git-history`.

---

## Commit Message Convention: [PROJECT NAME]

---

## Format

```
<type>(<scope>): <subject>

[optional body]

[optional footer]
```

## Types

| Type | Use for |
|---|---|
| `feat` | New feature visible to users |
| `fix` | Bug fix visible to users |
| `docs` | Documentation only |
| `style` | Formatting, no logic change |
| `refactor` | Code restructure, no behavior change |
| `test` | Adding or updating tests |
| `chore` | Build, tooling, dependencies |
| `perf` | Performance improvement |
| `ci` | CI/CD pipeline changes |
| `revert` | Reverting a previous commit |

## Scope

`(<scope>)` is optional. Use the affected module, package, or layer:
- `(auth)`, `(api)`, `(ui)`, `(db)`, `(config)`
- Omit if the change is global or cross-cutting

## Subject Rules
- Imperative mood: `Add` not `Added` or `Adding`
- ≤ 72 characters
- No period at the end
- Capital first letter

## Body (optional)
- Blank line after subject
- Explain *why*, not *what*
- Wrap at 72 characters

## Footer (optional)
- Breaking changes: `BREAKING CHANGE: [description]`
- Issue references: `Closes #[ISSUE]`, `Fixes #[ISSUE]`
- Co-authors: `Co-authored-by: [NAME] <[EMAIL]>`

## Examples

```
feat(auth): Add OAuth2 login with Google provider

Replaces the existing username/password flow with OAuth2.
Maintains backwards compatibility via feature flag.

Closes #142
```

```
fix(api): Return 422 instead of 500 for invalid JSON body
```

```
chore(deps): Upgrade eslint to v9.0
```

## Rules / Notes
- Replace `[PROJECT NAME]` with your project name
- Adjust the Types table if your project uses a different convention
- Consider enforcing with a `commit-msg` hook — use `/git-config enforce commit convention`
