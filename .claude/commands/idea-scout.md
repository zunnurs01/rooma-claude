---
name: idea-scout
description: "Scans GitHub, npm, and the web for existing solutions and returns a 4-dimension Reality Report with a BUILD / DIFFERENTIATE / ADOPT / FORK verdict before writing any code.\nTRIGGER when: user says \"build me\", \"create a\", \"make a\", \"write a script\", \"new project\", \"I want to build\", \"let's create\", or any request to scaffold or start something from scratch.\nDO NOT TRIGGER when: modifying existing code, fixing bugs, refactoring, adding features to an in-progress project, or documentation tasks."
---

# /idea-scout Command

## Usage
```
/idea-scout [one-line idea description]
```

## Examples
```
/idea-scout CLI tool that watches file changes and runs tests
/idea-scout MCP server for scanning GitHub repos before building
/idea-scout React hook for detecting network speed
/idea-scout npm package that converts Markdown tables to CSV
```

## What This Does
1. Parses the idea into a targeted search query
2. Searches GitHub (`gh search repos`), npm/PyPI, and web discussions
3. Scores 4 dimensions: Saturation, Maturity Gap, Scope Delta, Effort Ratio
4. Applies the verdict matrix: BUILD / DIFFERENTIATE / ADOPT / FORK
5. Delivers the Reality Report — then waits for your go-ahead before writing any code

## Output Format
```
## Reality Report: [idea]

### Dimension Scores
| Dimension    | Score | Signal |
|---|---|---|
| Saturation   | 0–100 | Low / Medium / High |
| Maturity Gap | 0–100 | Active / Aging / Abandoned |
| Scope Delta  | 0–100 | Identical / Adjacent / Novel |
| Effort Ratio | 0–100 | Adapt / Mixed / Build |

### Top Existing Solutions
1. [name] — [URL] — [N]★ — last commit [YYYY-MM]
...

### Verdict: BUILD / DIFFERENTIATE / ADOPT / FORK
Rationale + next step
```

---

**Executing command...**

The user wants a reality check on: `$args`. Run the full `@idea-scout` protocol. Search GitHub, npm/PyPI, and the web. Score all 4 dimensions with evidence. Deliver the Reality Report and wait for explicit confirmation before writing any code.
