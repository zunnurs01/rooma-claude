# Custom Agents

Project-specific agents that extend or override user-level agents.

## Creating an Agent

Create `agent-name.md` in this directory:

```markdown
# Agent Name

## Role
What this agent specializes in.

## Tools
List of tools this agent can use.

## Instructions
Detailed behavior and constraints.
```

## Available (inherited from ~/.claude/agents/)
- chief-architect
- docs-researcher
- implementation-planner
- code-implementer
- brahma-investigator
- brahma-deployer
- brahma-monitor
- brahma-optimizer
- brahma-analyzer
