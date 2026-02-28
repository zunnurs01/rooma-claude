# Template: Git Hooks

Scaffolds for common Git hooks. Referenced by `@git-configurator` and `/git-config`.

---

## Hook: `commit-msg` — Enforce Conventional Commits

**Location**: `.githooks/commit-msg` (team-shared, version-controlled)

```bash
#!/usr/bin/env bash
# Hook: commit-msg — Enforce conventional commit format
set -euo pipefail

COMMIT_MSG_FILE="$1"
COMMIT_MSG=$(cat "$COMMIT_MSG_FILE")
PATTERN="^(feat|fix|docs|style|refactor|test|chore|perf|ci|revert)(\([a-z0-9-]+\))?: .{1,72}"

if ! echo "$COMMIT_MSG" | grep -qE "$PATTERN"; then
  echo "❌ Commit message does not follow Conventional Commits format."
  echo "   Expected: <type>(<scope>): <subject>"
  echo "   Example:  feat(auth): Add OAuth2 login"
  exit 1
fi
```

---

## Hook: `pre-commit` — Block Secrets and Debug Code

```bash
#!/usr/bin/env bash
# Hook: pre-commit — Block accidental secret commits
set -euo pipefail

BLOCKED_PATTERNS=(
  "password\s*="
  "secret\s*="
  "api_key\s*="
  "AWS_SECRET"
  "-----BEGIN.*PRIVATE KEY-----"
  "console\.log("
  "debugger;"
)

for pattern in "${BLOCKED_PATTERNS[@]}"; do
  if git diff --cached | grep -qiE "$pattern"; then
    echo "❌ Blocked pattern found in staged changes: $pattern"
    echo "   Remove it before committing."
    exit 1
  fi
done
```

---

## Hook: `pre-push` — Block Direct Push to Main

```bash
#!/usr/bin/env bash
# Hook: pre-push — Prevent direct pushes to main/master
set -euo pipefail

PROTECTED_BRANCHES="^(main|master)$"
CURRENT_BRANCH=$(git symbolic-ref --short HEAD)

if echo "$CURRENT_BRANCH" | grep -qE "$PROTECTED_BRANCHES"; then
  echo "❌ Direct push to '$CURRENT_BRANCH' is not allowed."
  echo "   Open a pull request instead."
  exit 1
fi
```

---

## Installation

```bash
# Team-shared hooks (Git 2.9+) — preferred
mkdir -p .githooks
cp [hook-file] .githooks/[hook-name]
chmod +x .githooks/[hook-name]
git config core.hooksPath .githooks

# Local hooks only (not version-controlled)
cp [hook-file] .git/hooks/[hook-name]
chmod +x .git/hooks/[hook-name]
```

## Rules / Notes
- Replace `[PLACEHOLDER]` patterns with project-specific values
- Use `.githooks/` (version-controlled) + `core.hooksPath` to share hooks with the team
- Each hook must exit `0` on success, non-zero to abort the operation
- Keep hooks fast — slow hooks frustrate developers and get disabled
- Add `[hook-name].sample` files in `.githooks/` as documentation for optional hooks
