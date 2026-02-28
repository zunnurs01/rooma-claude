---
name: git-config
description: Generates a complete Git configuration artifact — .gitconfig, .gitattributes, or a hook — for a named workflow concern.
---

# /git-config Command

## Usage
```
/git-config [concern or artifact type]
```

## Examples
```
/git-config enforce conventional commits via commit-msg hook
/git-config .gitattributes for a Node.js monorepo
/git-config global .gitconfig for a new machine setup
/git-config pre-push hook that blocks direct pushes to main
```

## What This Does
1. Identifies the artifact type: `.gitconfig`, `.gitattributes`, or a specific hook
2. Determines the scope: global, local (project), or system
3. Produces the complete file content with inline comments
4. Outputs installation instructions with correct permissions

## Output Format
```
## Git Configuration: [Concern]

### [filename]
```[bash/ini/text]
[complete file content]
```

### Installation
```bash
[exact commands, including chmod +x for hooks]
```

### What This Enforces
- [Rule 1]
- [Rule 2]
```

---

**Executing command...**

Parse `$args` for the configuration concern. Invoke the `@git-configurator` protocol. Always include installation instructions. For hooks, always include `#!/usr/bin/env bash` and `set -euo pipefail`. Use the `git-hooks` and `git-config` templates as scaffolds. If `$args` is empty, ask: (1) what behavior to configure or enforce? (2) global or project-level?
