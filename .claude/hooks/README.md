# Hooks

Shell commands that execute in response to Claude Code events.

## Hook Events
- `PreToolUse` - Before any tool executes
- `PostToolUse` - After any tool executes
- `Notification` - On Claude notifications
- `Stop` - When Claude finishes responding

## Configuration

Hooks are configured in `~/.claude/settings.json` or project `settings.json`:

```json
{
  "hooks": {
    "PostToolUse": [
      {
        "matcher": "Bash",
        "hooks": [
          {
            "type": "command",
            "command": ".claude/hooks/post-bash.sh"
          }
        ]
      }
    ]
  }
}
```

## Files
Place hook scripts here. Make them executable: `chmod +x script.sh`
