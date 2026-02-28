# Template: Git Configuration

Scaffold for `.gitconfig` and `.gitattributes`. Referenced by `@git-configurator` and `/git-config`.

---

## Template: `.gitconfig` (Global)

```ini
[user]
  name  = [YOUR NAME]
  email = [YOUR EMAIL]
  # signingkey = [GPG KEY ID]   # optional: enable GPG signing

[core]
  editor     = [vim|code --wait|nano]
  autocrlf   = input            # use "true" on Windows
  whitespace = trailing-space,space-before-tab

[pull]
  rebase = true                 # always rebase on pull

[push]
  default        = current      # push current branch to same-name remote
  autoSetupRemote = true        # auto-set upstream on first push

[fetch]
  prune = true                  # auto-prune stale remote refs

[rebase]
  autoSquash = true             # honor fixup!/squash! commit prefixes
  autoStash  = true             # stash dirty tree before rebase

[merge]
  conflictstyle = zdiff3        # show base in conflict markers (Git 2.35+)
  # tool = [vimdiff|vscode|kdiff3]

[diff]
  algorithm  = histogram        # better diff quality for moved blocks
  colorMoved = default

[log]
  date        = iso
  abbrevCommit = true

[alias]
  lg       = log --oneline --graph --decorate --all
  st       = status -sb
  co       = checkout
  br       = branch
  unstage  = reset HEAD --
  undo     = reset --soft HEAD~1
  wip      = commit -am "wip: checkpoint"
```

---

## Template: `.gitattributes` (Project Root)

```gitattributes
# Normalize line endings
* text=auto eol=lf

# Explicitly binary — never convert line endings
*.png   binary
*.jpg   binary
*.gif   binary
*.ico   binary
*.pdf   binary
*.zip   binary
*.wasm  binary

# Source files — always LF
*.js    text eol=lf
*.ts    text eol=lf
*.jsx   text eol=lf
*.tsx   text eol=lf
*.json  text eol=lf
*.md    text eol=lf
*.yml   text eol=lf
*.yaml  text eol=lf
*.sh    text eol=lf

# Windows scripts — CRLF
*.bat   text eol=crlf
*.cmd   text eol=crlf

# Diff drivers (optional — requires diff driver config in .gitconfig)
*.md    diff=markdown
```

## Rules / Notes
- Replace `[PLACEHOLDER]` values before using
- Commit `.gitattributes` to the repository root — it applies team-wide
- Never commit your personal `.gitconfig`; share only fragments via a `.gitconfig.team` file with documented setup steps
- `autocrlf = input` is correct for macOS/Linux; use `true` on Windows
- `zdiff3` conflict style requires Git ≥ 2.35; fall back to `diff3` on older systems
