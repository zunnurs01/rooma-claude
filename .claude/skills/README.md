# Skills

Project-specific skills auto-invoked by Claude based on context.

## Creating a Skill

Create a directory with an `index.md` (or a single `.md` file):

```
skills/
  my-skill/
    index.md      # Skill definition
    context.md    # Additional context
```

## Skill Definition Format

```markdown
# Skill Name

TRIGGER when:
- Condition 1
- Condition 2

DO NOT TRIGGER when:
- Exception 1

## Instructions
What Claude should do when this skill is active.
```

## Inherited Skills (from ~/.claude/skills/)
- research-methodology
- planning-methodology
- quality-validation
- pattern-recognition
- context-engineering
