# Template: Idea Scout Reality Report

Used by `@idea-scout` and `/idea-scout` to deliver a structured pre-build analysis.

---

## Reality Report: [IDEA IN 5–8 WORDS]

### Dimension Scores
| Dimension    | Score (0–100) | Signal                          |
|---|---|---|
| Saturation   | [0–100]       | [Low / Medium / High]           |
| Maturity Gap | [0–100]       | [Active / Aging / Abandoned]    |
| Scope Delta  | [0–100]       | [Identical / Adjacent / Novel]  |
| Effort Ratio | [0–100]       | [Adapt / Mixed / Build]         |

### Top Existing Solutions
1. **[Name]** — [URL] — [N]★ — last commit [YYYY-MM] — [one-line summary]
2. **[Name]** — [URL] — [N]★ — last commit [YYYY-MM] — [one-line summary]
3. **[Name]** — [URL] — [N]★ — last commit [YYYY-MM] — [one-line summary]

### Verdict: [BUILD / DIFFERENTIATE / ADOPT / FORK]

> **Rationale**: [2 sentences explaining the verdict based on scores above]

#### Next Step
- **BUILD** → proceed — no blockers found
- **DIFFERENTIATE** → [specific gap to target] — confirm focus before coding
- **ADOPT** → `[install command]` — [link to docs]
- **FORK** → fork [repo URL] — confirm before coding

---

## Scoring Rubric

| Dimension    | 0–33 Green              | 34–66 Yellow             | 67–100 Red                  |
|---|---|---|---|
| Saturation   | ≤ 3 quality solutions   | 4–10 solutions           | 10+ active solutions        |
| Maturity Gap | All repos active < 6mo  | Some aging 6–24mo        | Most abandoned > 24mo       |
| Scope Delta  | Identical to existing   | Meaningfully different   | Entirely novel approach     |
| Effort Ratio | Adapting top choice is trivial | Mixed effort      | Must build from scratch     |
