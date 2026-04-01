# Scoring Rubric — Niche Authority Finder
<!-- version: 1.0.0 | skill: niche-authority-finder -->

## Scoring Philosophy

Each candidate niche is scored on five dimensions, each rated 1-3. The narrow scale (not 1-10) forces a clear ranking decision — the goal is relative comparison, not precision measurement.

**Tiebreaker order:** Specificity wins. If still tied: Passion wins.
Rationale: A specific niche with a passionate creator outlasts a scalable niche with a disengaged one. Content dies without creator commitment; content succeeds with positioning clarity.

---

## Dimension Criteria

### Dimension 1: Specificity

*Question: Could this person realistically become the #1 resource on this exact topic?*

| Score | Meaning | Signals |
|---|---|---|
| 1 | Broad | Category-level topic (e.g., "personal finance", "AI tools"); 10+ established dedicated resources exist |
| 2 | Moderate | Topic has one qualifier (e.g., "personal finance for millennials"); 3-9 dedicated resources; some dominant players |
| 3 | Specific | Topic has two or more qualifiers (e.g., "personal finance for millennial nurses"); 0-2 dedicated resources; no dominant authority |

---

### Dimension 2: Scale

*Question: Is there enough search demand to build a sustainable audience?*

| Score | Meaning | Signals |
|---|---|---|
| 1 | Low | Fewer than 1,000 estimated monthly searches; very few search results |
| 2 | Moderate | 1,000-10,000 estimated monthly searches; scattered search results; some community activity |
| 3 | High | 10,000+ estimated monthly searches; consistent results across platforms; active communities |

*Note: Scores are confirmed by automated WebSearch in Step 3. Pre-Step 3 scores are provisional.*

---

### Dimension 3: Passion

*Question: Can the creator produce 50+ content pieces on this topic without burning out?*

| Score | Meaning | Signals |
|---|---|---|
| 1 | Low | Creator shows reluctant or obligatory interest; cannot name 5+ sub-topics spontaneously |
| 2 | Moderate | Creator is engaged; can sustain 20-30 pieces; limited personal investment |
| 3 | High | Creator expresses genuine enthusiasm; names 10+ sub-topics unprompted; clear personal investment |

---

### Dimension 4: Monetization

*Question: Are there affiliate programs or paid products in this niche?*

| Score | Meaning | Signals |
|---|---|---|
| 1 | None found | WebSearch returns no affiliate programs; product ecosystem thin |
| 2 | Adjacent | No direct programs found, but adjacent programs serve the same audience |
| 3 | Confirmed | Two or more direct affiliate programs confirmed via WebSearch |

---

### Dimension 5: Competition

*Inverted scale: lower competition = higher opportunity = higher score.*

| Score | Meaning | Signals |
|---|---|---|
| 1 | Heavy | Top search results dominated by established brands or high-DA sites |
| 2 | Moderate | Mix of large and small sites; some thin or off-topic content |
| 3 | Thin | Few or no dedicated resources; top results generic or tangentially related |

---

## Scoring Table Template

```markdown
| 细分市场候选 / Niche Candidate | 专一性 / Specificity (1-3) | 规模 / Scale (1-3) | 热情 / Passion (1-3) | 变现 / Monetization (1-3) | 竞争 / Competition (1-3) | 总分 / Total (/15) |
|---|---|---|---|---|---|---|
| [候选 1 / Candidate 1] | | | | | | |
| [候选 2 / Candidate 2] | | | | | | |
| [候选 3 / Candidate 3] | | | | | | |
| [候选 4 / Candidate 4] | | | | | | |
| [候选 5 / Candidate 5] | | | | | | |

**Winner / 胜出:** [Name] — [N]/15

**Thiel note:** [One sentence: why this is the smallest viable monopoly, not just the highest scorer.]
```

*Output table headers in the user's language (Chinese or English).*

---

## Tiebreaker Rule

1. Compare Specificity — higher wins
2. If still tied: compare Passion — higher wins
3. If still tied: prefer confirmed (not adjacent) Monetization

---

## Thiel Override Rule

If the winner still has 8+ dedicated resources in search, apply a narrowing operator from `references/domain-intersection-method.md` Section 6 and rescore. A score-12 narrow niche beats a score-13 broad niche.

**Trigger:** Winner scores 3 on Scale but only 1-2 on Specificity → narrow → rescore → compare.
