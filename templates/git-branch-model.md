# Template: Git Branch Model

Scaffold for a project branching model document. Referenced by `@git-strategist` and `/git-branch`.

---

## Branch Model: [MODEL NAME]

> **Workflow type**: [Trunk-Based | GitHub Flow | Gitflow | Integration-Manager | Custom]
> **Team size**: [Solo | Small 2–5 | Medium 5–20 | Large 20+]
> **Release cadence**: [Continuous | Sprint | Scheduled | Ad-hoc]

---

## Branch Inventory

| Branch | Purpose | Lifetime | Created from | Merged into | Naming Pattern |
|---|---|---|---|---|---|
| `main` | Production-ready code | Permanent | — | — | `main` |
| `develop` | Integration branch | Permanent | `main` | `main` | `develop` |
| Feature | New functionality | Until merged | `[SOURCE]` | `[TARGET]` | `feature/[TICKET]-[description]` |
| Release | Release preparation | Until tagged | `[SOURCE]` | `[TARGET]` | `release/[VERSION]` |
| Hotfix | Production patch | Until merged | `main` | `main` + `develop` | `hotfix/[TICKET]-[description]` |

## Merge Policies

| Branch type | Policy | Flag |
|---|---|---|
| Feature → develop | No fast-forward | `--no-ff` |
| Release → main | No fast-forward | `--no-ff` |
| Hotfix → main | No fast-forward | `--no-ff` |
| Local topic branch | Rebase before merge | `git rebase develop` |

## Hotfix Procedure

1. `git checkout -b hotfix/[TICKET]-[description] main`
2. Fix the issue; commit with `fix: [description]`
3. `git checkout main && git merge --no-ff hotfix/[TICKET]-[description]`
4. `git tag -a v[VERSION] -m "[release notes]"`
5. `git checkout develop && git merge --no-ff hotfix/[TICKET]-[description]`
6. `git branch -d hotfix/[TICKET]-[description]`

## Release Procedure

1. `git checkout -b release/[VERSION] develop`
2. Bump version, update changelog; commit with `chore(release): v[VERSION]`
3. `git checkout main && git merge --no-ff release/[VERSION]`
4. `git tag -a v[VERSION] -m "[release notes]"`
5. `git checkout develop && git merge --no-ff release/[VERSION]`
6. `git branch -d release/[VERSION]`

## Rules / Notes
- Replace `[PLACEHOLDER]` values with project-specific values before committing
- Remove inapplicable rows (e.g., `develop` if using trunk-based development)
- Tag every merge to `main` with a semantic version tag
