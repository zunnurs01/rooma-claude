#!/usr/bin/env bash
set -e

CLAUDE_DIR="${CLAUDE_DIR:-$HOME/.claude}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_DIR="$SCRIPT_DIR/.claude"

echo "Installing Rooma Claude tools to $CLAUDE_DIR"

# Ensure target directories exist
mkdir -p "$CLAUDE_DIR/agents" "$CLAUDE_DIR/commands" "$CLAUDE_DIR/skills"

# Copy agents
count=0
for f in "$SOURCE_DIR"/agents/*.md; do
  [ "$(basename "$f")" = "README.md" ] && continue
  cp "$f" "$CLAUDE_DIR/agents/"
  count=$((count + 1))
done
echo "  agents:   $count files"

# Copy commands
count=0
for f in "$SOURCE_DIR"/commands/*.md; do
  [ "$(basename "$f")" = "README.md" ] && continue
  cp "$f" "$CLAUDE_DIR/commands/"
  count=$((count + 1))
done
echo "  commands: $count files"

# Copy skills (each is a directory)
count=0
for d in "$SOURCE_DIR"/skills/*/; do
  cp -r "$d" "$CLAUDE_DIR/skills/"
  count=$((count + 1))
done
echo "  skills:   $count directories"

echo ""
echo "Done. Open Claude Code in any project and type / to see commands."
echo "To update: git pull && ./install.sh"
