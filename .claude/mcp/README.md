# MCP Servers

MCP server configuration lives in `.claude/mcp.json` (project-scoped) or `~/.claude/mcp.json` (global).

## Adding a Server

Edit `.claude/mcp.json`:

```json
{
  "mcpServers": {
    "server-name": {
      "command": "npx",
      "args": ["-y", "@scope/mcp-server"],
      "env": {
        "API_KEY": "${ENV_VAR}"
      }
    }
  }
}
```

## Common Servers
- `@modelcontextprotocol/server-filesystem` - File system access
- `@modelcontextprotocol/server-github` - GitHub integration
- `@modelcontextprotocol/server-postgres` - PostgreSQL queries
- `deepwiki` - Repository documentation (already active)
