# Rooma Claude

A curated collection of Claude Code tools — agents, skills, commands, hooks, and MCP integrations — built on established software engineering principles.

## Purpose

This project translates proven software engineering disciplines into practical Claude tooling:

- **API Management** — lifecycle, versioning, governance, and contract design
- **System Design** — scalability patterns, service boundaries, data modeling
- **Developer Experience** — consistent interfaces, clear documentation, predictable behavior
- **Operational Excellence** — observability, reliability, and safe deployment practices

Each tool is distilled from first principles: not reinventing patterns, but encoding them into reusable Claude capabilities.

---

## Directory Structure

```
.claude/
├── CLAUDE.md           # Project-level Claude instructions (loaded automatically)
├── README.md           # This file
├── mcp.json            # MCP server configuration (project-scoped)
│
├── agents/             # Specialized subagents for domain-specific tasks
├── commands/           # Slash commands (/command-name)
├── hooks/              # Event-driven shell scripts (PreToolUse, PostToolUse, etc.)
├── memory/             # Persistent cross-session knowledge
├── skills/             # Auto-invoked context skills
└── templates/          # Reusable prompt and code scaffolds
```

---

## Feature Types

### Agents
Autonomous subagents that handle a focused domain end-to-end. Each agent encapsulates its own tools, constraints, and decision logic. Defined as `.md` files in `agents/`.

### Commands
Slash commands invoked explicitly during a session (`/command-name`). The filename becomes the command. Defined as `.md` files in `commands/`.

### Skills
Passively active capabilities that Claude picks up based on context — no explicit invocation needed. Organized as directories under `skills/`.

### Hooks
Shell scripts that execute in response to Claude Code events. Used for quality gates, safety checks, and side effects. Scripts live in `hooks/`, wired via `settings.json`.

### MCP Servers
External tool servers connected over the Model Context Protocol. Configured in `mcp.json`. Extend Claude with databases, APIs, file systems, and custom services.

### Memory
Markdown files in `memory/` that persist knowledge across sessions. Acts as the project's long-term working memory — architecture decisions, API contracts, naming conventions.

### Templates
Reusable prompt scaffolds and code patterns referenced from `CLAUDE.md` with `@.claude/templates/name.md`.

---

## Design Principles

- **Minimal surface area** — each tool does one thing well
- **Composable** — tools combine without coupling
- **Documented at the source** — every feature explains itself
- **Inherited, not duplicated** — project tools extend user-level tools (`~/.claude/`), never copy them

---

## Contributing a Tool

1. Identify the software engineering principle it encodes
2. Choose the right feature type (agent vs. command vs. skill)
3. Create the file in the appropriate directory
4. Document trigger conditions, constraints, and expected output
5. Reference it from `CLAUDE.md` if it needs to be always active
