# Rooma Claude

A curated collection of Claude Code tools — agents, slash commands, and skills — built on established software engineering principles.

Each tool encodes a specific discipline from a reference book or domain into reusable Claude capabilities.

---

## Requirements

- [Claude Code](https://claude.ai/code) CLI installed
- A Claude account (Pro or above recommended)

---

## Installation

### Option 1 — Global (recommended)

Tools become available in **every project**, and slash commands are suggested whenever you type `/` in any Claude Code session.

```bash
git clone https://github.com/<your-username>/rooma-claude.git
cd rooma-claude

# Symlink into ~/.claude/ so git pull updates flow through automatically
for f in .claude/agents/*.md;   do ln -sf "$(realpath $f)" ~/.claude/agents/;   done
for f in .claude/commands/*.md; do ln -sf "$(realpath $f)" ~/.claude/commands/; done
for d in .claude/skills/*/;     do ln -sfn "$(realpath $d)" ~/.claude/skills/;  done
```

To update later:
```bash
cd rooma-claude && git pull
```
No re-linking needed — symlinks keep pointing to the updated files.

### Option 2 — Single project

Copy the `.claude/` directory into any existing project:

```bash
cp -r .claude/ /path/to/your-project/
```

Tools are then available only when Claude Code is opened inside that project.

### Option 3 — Explore in isolation

Clone and open Claude Code inside the repo itself:

```bash
git clone https://github.com/<your-username>/rooma-claude.git
cd rooma-claude
claude
```

---

## How Slash Command Suggestions Work

Claude Code automatically discovers commands from two locations:

| Location | Scope |
|----------|-------|
| `~/.claude/commands/` | All projects (global) |
| `.claude/commands/` | Current project only |

Type `/` in any Claude Code session and all available commands appear as suggestions — no extra configuration needed.

---

## What's Included

Tools are organized by domain prefix:

| Prefix | Domain | Source |
|--------|--------|--------|
| `api-` | API lifecycle, design, versioning, governance | Book 1 |
| `react-` | Component patterns, performance, rendering | Book 2 |
| `ui-` | Visual hierarchy, color systems, typography, polish | Book 3 |
| `evo-` | Evolutionary architecture, fitness functions, coupling | Book 4 |
| `dso-` | DevSecOps, pipeline hardening, secrets, threat modeling | Book 5 |
| `git-` | Branching, history, remotes, internals, customization | Book 6 |

---

## Usage

### Slash Commands

Invoke explicitly during any Claude session:

```
/api-design orders resource with status tracking
/api-review path/to/openapi.yaml
/api-version deprecate /v1/users in favor of /v2/users
/api-deprecate POST /v1/payments → POST /v2/payments

/react-component product card with image, title, and price
/react-hook debounced search input
/react-optimize UserList component

/ui-audit screenshots/dashboard.png
/ui-color deep blue SaaS product
/ui-polish ProductCard component

/evo-assess payment service
/evo-fitness high availability for checkout service
/evo-migrate monolith to microservices

/dso-audit repo
/dso-threat-model user authentication flow
/dso-harden .github/workflows/ci.yml

/git-branch small team, continuous delivery
/git-history main
/git-workflow open-source project
/git-config conventional commits enforcement
/git-internals how does git store a commit
```

### Agents

For deeper, autonomous analysis — invoke by name:

```
@api-designer       Design a new API from a requirement
@api-reviewer       Audit a spec before publishing (scored 0–100)
@api-lifecycle      Decide what an API needs next
@api-governance     Cross-API decisions and ADRs

@react-architect    Design component structure and state topology
@react-optimizer    Diagnose and fix React performance issues
@react-reviewer     Review components for correctness and accessibility

@ui-designer        Full UI audit: hierarchy, color, spacing, typography
@ui-polisher        Finishing touches: shadows, radius, interaction states
@ui-color-architect Build a complete HSL color system

@evo-assessor       Audit a system's evolutionary fitness
@evo-fitness-designer  Design fitness functions for an architectural concern
@evo-migrator       Plan an incremental architectural migration

@dso-auditor        Full DevSecOps posture audit (scored report)
@dso-threat-modeler STRIDE threat model for a component or data flow
@dso-pipeline-hardener  Hardened CI/CD pipeline with security gates

@git-strategist     Design a branching model for your team
@git-historian      Audit and clean up commit history
@git-collaborator   Plan remote collaboration and distributed workflows
@git-internals-explorer  Deep-dive into Git objects and plumbing
@git-configurator   Generate .gitconfig, .gitattributes, or hooks
```

### Skills

Skills activate automatically — no invocation needed. They run in the background based on what you're working on (OpenAPI files, React components, pipeline configs, etc.).

---

## Project Structure

```
.claude/
├── CLAUDE.md           # Project instructions (auto-loaded by Claude)
├── agents/             # Specialized subagents
├── commands/           # Slash commands
├── skills/             # Auto-invoked context capabilities
├── hooks/              # Event-driven shell scripts
├── memory/             # Persistent cross-session knowledge
└── templates/          # Reusable prompt scaffolds
```

Full tool index: `.claude/registry.md`

---

## Adding New Tools

Use the `/new-book` command to scaffold a new domain. It enforces naming conventions, token budget rules, and updates the registry automatically.

```
/new-book System Design sys-
```

---

## Contributing

1. Identify the software engineering principle the tool encodes
2. Choose the right type: agent vs. command vs. skill
3. Create the file in the appropriate directory
4. Document trigger conditions, constraints, and expected output
5. Add an entry to `.claude/registry.md`

See `.claude/README.md` for full contribution guidelines.
