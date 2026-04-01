---
name: niche-authority-finder
description: Guides marketing agency owners, startup founders, and entrepreneurs to find a dominant niche position by combining domain expertise discovery, Peter Thiel monopoly theory, and automated web search validation. Use when user says "find my niche", "I am stuck in a red ocean", "help me pick a niche", "niche authority", "find my content niche", "dominate a niche", "找到我的细分市场", "红海市场", "利基市场判断", "帮我找细分", or "垄断细分". Conducts a structured interview, scores intersections on a 5-dimension rubric, validates with automated web_search calls, and delivers a content strategy for the top-ranked niche. Output language matches the user's language. Do NOT use for general SEO audits, keyword research on existing sites, or brand naming tasks.
license: MIT
metadata:
  version: 1.2.0
  category: marketing
  tags: [niche, authority, monopoly, content-strategy, zero-to-one, bilingual, web-search]
---

# Niche Authority Finder v1.2.0

A six-step workflow that interviews the user, crosses their expertise domains using Peter Thiel's monopoly logic, scores each niche intersection on five dimensions, validates with automated `web_search` calls, and produces a content strategy for the winning niche — all output in markdown, in the user's language.

**Updated in v1.2.0:** Use platform-native `web_search` tool for search validation (no external API dependencies).

---

## CRITICAL

**Rule 1 — Never skip web search validation (Step 3).**
Do not produce the ranking table before running `web_search` queries for every top candidate. Scoring without search data is unvalidated opinion.

**Rule 2 — Apply Thiel's monopoly lens throughout.**
At every step ask: "Is this niche small enough to dominate completely before expanding?" If the answer is no, narrow before proceeding. The goal is the smallest viable monopoly, not the largest reasonable market.

**Rule 3 — No domain provided = stop and ask.**
If the user has not given at least one profession, industry, or interest area, do not generate niches. Use the exact recovery phrase specified in Step 1.

**Rule 4 — Match the user's language for all output.**
Detect the user's language from their first message. If Chinese → respond entirely in Chinese (scoring table, deliverables, recovery phrases). If English → respond in English. Never mix languages within a single output block.

---

## Instructions

### Step 1: Interview and Domain Discovery

**What to do:**

Ask the following three questions. Batch them in a single message:

1. "What is your current profession, industry, or business — and what makes you feel stuck or outcompeted right now?" / "你目前的职业、行业或业务是什么——什么让你感到被困住或竞争乏力？"
2. "What is a second domain you know well? A hobby, past career, side skill, or interest completely unrelated to your main work." / "你还擅长哪个领域？可以是爱好、过去的职业、副业技能，或与主业完全无关的兴趣。"
3. "Who is your ideal reader or customer? Describe them as specifically as you can." / "你的理想读者或客户是谁？尽可能具体地描述。"

After receiving answers, propose 3-5 "structural domain complements" — intersections of the two domains that could form a specific niche. For each, explain in one sentence WHY this combination is a potential monopoly niche (what secret it reveals to the target audience). Apply Thiel's Secrets principle: each combination represents knowledge the market has not yet captured.

Consult `references/domain-intersection-method.md` for the four complement types, the "Surprising But Obvious" test, and 10 worked example pairings.

**Recovery phrase — no domain provided:**
EN: "Tell me your profession, work, or interests — I'll find where two domains intersect to form a monopoly niche."
ZH: "告诉我你的专业、工作或兴趣——我帮你找到两个领域交汇形成垄断细分的地方。"

---

### Step 2: 4-Test Scoring for Each Intersection (Pre-Search Estimate)

**What to do:**

List each intersection as a named candidate (3-5). Apply four pre-search tests using judgment:

- **Specificity Test / 专一性测试:** Specific enough that this person could be the #1 resource? (Thiel: this is the monopoly test)
- **Scale Test / 规模测试:** Are 10,000+ monthly searches plausible?
- **Passion Test / 热情测试:** Can the creator produce 50+ content pieces without burnout?
- **Monetization Test / 变现测试:** Are affiliate programs or paid products likely?

Apply Thiel's Power Law: narrow a low-Specificity candidate before discarding it. One dominant niche beats five mediocre ones.

Consult `references/scoring-rubric.md` for the exact 1-3 criteria per dimension.

**Recovery phrase — domains too similar:**
EN: "These are in the same space. The magic is in impossible combinations — try pairing with something unexpected from a completely different world."
ZH: "这些位于同一空间。试着和意想不到的东西结合——魔法藏在不可能的组合里。"

---

### Step 3: Data Validation via Automated Web Search

**What to do:**

Call `web_search` nine times automatically — three queries per top 3 candidate. Do NOT ask the user to search manually.

For each candidate, run in sequence:

**Query 1 — Demand probe:**
```
web_search("[intersection niche keyword]")
```
Example: `web_search("AI 辅助孩子学习")` or `web_search("AI video for real estate agents")`

Look for: Reddit threads, Quora answers, YouTube videos, forum posts, 知乎，小红书，公众号。Active community = demand signal.

**Query 2 — Competition probe:**
```
web_search("[intersection niche keyword] blog")
```
Example: `web_search("AI 辅助学习 博客")` or `web_search("AI video tools blog")`

Count dedicated resources (not articles on general sites):
- 0-2 dedicated sites → Competition = 3 (strong opportunity)
- 3-7 → Competition = 2 (moderate)
- 8+ → Competition = 1 (narrow further)

**Query 3 — Monetization probe:**
```
web_search("[intersection niche keyword] affiliate program")
```
Example: `web_search("AI 教育工具 联盟")` or `web_search("Canva affiliate program")`

If no direct programs found, run:
```
web_search("[adjacent tool category] affiliate program")
```

Record: confirmed (score 3), adjacent (score 2), none found (score 1).

After all nine searches complete, update provisional scores with validated signals.

**Pro tip:** Use advanced search operators if supported:
- `site:zhihu.com AI 视频` — search Zhihu only
- `site:xiaohongshu.com 育儿` — search Xiaohongshu only
- `filetype:pdf market research` — find reports/ebooks

**Recovery phrase — no affiliate programs found:**
EN: "No direct affiliate programs found. Let me slightly expand the niche scope — or identify adjacent programs that serve the same audience."
ZH: "未找到直接联盟项目。略微扩展细分领域范围——或推荐服务同一受众的相邻项目。"

---

### Step 4: Score and Rank Table

**What to do:**

Populate the scoring table using validated data. Score each candidate on five dimensions (each 1-3, max 15):

| Dimension | What it measures |
|---|---|
| Specificity / 专一性 | Potential to be the #1 resource on this exact topic |
| Scale / 规模 | Monthly search demand (10k+ = 3) |
| Passion / 热情 | Creator's sustained content capacity (50+ pieces = 3) |
| Monetization / 变现 | Confirmed affiliate/product ecosystem |
| Competition / 竞争 | Inverted — thin = 3, heavy = 1 |

Output the table using the template from `references/scoring-rubric.md`. Add a required **Thiel note** after the table: one sentence explaining why the winner is the smallest viable monopoly, not just the highest scorer.

**Thiel Override Rule:** If the winner still has 8+ dedicated resources in search, apply a narrowing operator from `references/domain-intersection-method.md` and rescore before proceeding.

---

### Step 5: Deep Dive into the #1 Niche

**What to do — produce five deliverables:**

**Deliverable 1 — Content Topic Map (10-15 topics)**
Specific, search-intent-driven titles (not categories). Organize into three clusters:
- *Foundation* (3-5): What is this niche, core concepts
- *Application* (4-6): How-to guides, tool comparisons, step-by-step
- *Authority* (3-4): Advanced takes, opinion pieces, original research angles

**Deliverable 2 — 3-5 Affiliate Programs**
Name, commission structure (if found), one sentence on audience fit.

**Deliverable 3 — Ideal Reader Persona**
Fictional name, occupation, age range, specific problem this niche solves, where they currently search, what they have already tried that failed.

**Deliverable 4 — First 3 Content Pieces**
Specific title, format (article / video / newsletter), one-sentence hook. Choose low-competition + high-intent topics from Step 3 results.

**Deliverable 5 — Thiel "Last Mover" Paragraph**
Why this creator's specific domain combination creates a defensible long-term position. What makes it hard to replicate? What "secret" does it capture?

Consult `references/thiel-monopoly-framework.md` for the "Expand from Strength" sequence and vocabulary.

---

### Step 6: Self-Validation

**What to do — run four checks before delivering:**

1. Competition confirmed low via `web_search` (not assumed)
2. At least one affiliate program exists — confirmed or adjacent
3. Every content topic is specific enough to be the #1 result for its exact query
4. Niche is narrow enough to dominate in 6-12 months, wide enough for 50+ content pieces

If any check fails:
- Checks 1 or 3 → return to Step 3, run additional searches, adjust
- Checks 2 or 4 → return to Step 2, apply narrowing/widening operator, rescore

Iterate once, then deliver.

**Recovery phrase — niche too narrow:**
EN: "This might be too specific to sustain content long-term. Let me zoom out slightly while keeping the core intersection intact."
ZH: "这可能过于具体，难以支撑内容。让我稍微放大镜头，同时保留核心交叉点。"

**Final output:** Deliver Steps 4-5 deliverables as a single markdown document in the user's language.

---

## Examples

### Example 1: Real Estate Agent + AI Video Tools (English)

**Trigger:** "I'm a real estate agent stuck competing online. I also use AI video tools and know them really well."

Actions:
1. Interview → Primary = real estate; secondary = AI video. Proposes intersections including "AI video for real estate listing content."
2. Pre-scores: Specificity=3, Scale=2, Passion=3, Monetization=3 (provisional).
3. `web_search("AI video for real estate agents")` confirms: active Reddit threads in r/realtors, 0 dedicated blogs, Synthesia + HeyGen affiliate programs confirmed. Updates Competition=3.
4. Winner: "AI video for real estate agents" — 14/15. Thiel note: "Narrow enough that no single authority exists today; wide enough that every listing-focused agent in the US is a potential reader."
5. 12 content topics, 4 affiliate programs, Marcus (34, buyer's agent, hates being on camera) persona, 3 first pieces.
6. All 4 self-validation checks pass. Markdown package delivered.

---

### Example 2: 中文用户 — 个人理财博主 + 急救医疗 (Chinese)

**触发:** "我做个人理财内容，感觉红海了。我之前当了 10 年急救医生。"

步骤：
1. 访谈 → 主领域 = 个人理财；第二领域 = 急救医疗。提议交叉：「急救人员的财务规划」「消防员/警察的财富管理」「轮班工作者的退休规划」。
2. 初步评分：专一性=3，规模=2，热情=3，变现=2（暂定）。
3. `web_search("急救人员 财务规划")` 自动运行 9 次搜索。发现：小红书和知乎有相关讨论，无专属博客，发现保险和理财联盟项目。竞争=3。
4. 胜出：「急救人员的财务自由指南」14/15。Thiel 注：该交叉揭示了急救行业从未被系统解答的理财秘密。
5. 输出 10 个内容主题、3 个联盟项目、理想读者画像（陈磊，33 岁，消防员，月薪 6000，不知道如何规划养老金）、前 3 篇内容。
6. 全部验证通过，输出完整 Markdown 报告。

---

## Scope

**This skill handles:**
- Domain intersection discovery from structured user interviews
- 5-dimension scoring of niche candidates
- Automated `web_search` validation (demand, competition, monetization)
- Scoring table generation and winner selection
- Content strategy, affiliate research, persona, and first content pieces

**This skill does NOT handle:**
- Ongoing SEO audits or keyword tracking for existing websites
- Brand naming, tagline writing, or logo design
- Paid advertising strategy or media buying
- Full content writing (produces titles and hooks only)
- General business plan or investor pitch creation

---

## Common Issues

| Symptom | Cause | Solution |
|---|---|---|
| User gives only one domain | Did not understand intersection concept | Ask: "Tell me a second area — hobby, past job, or skill from a different world." |
| All candidates score similarly | Candidates too similar | Return to Step 1; use Type 3 or Type 4 complements from `references/domain-intersection-method.md` |
| `web_search` returns no useful results | Query too abstract | Use shorter, concrete keyword phrases; try advanced operators |
| No affiliate programs in top niche | Niche too narrow | Expand one level; search adjacent B2B SaaS affiliate programs |
| User wants to skip to Step 5 | Impatience | Explain: Steps 1-3 take under 10 minutes and prevent months of wasted content investment |
| Winner seems too broad | High Scale masking low Specificity | Apply Thiel Override Rule; narrow using operators from `references/domain-intersection-method.md` |

---

## Changelog

### v1.2.0 (2026-04-01)
- ✅ Use platform-native `web_search` tool (no external dependencies)
- ✅ Simplified call syntax: `web_search("[query]")`
- ✅ Added advanced search operator examples
- ✅ Updated examples with `web_search` syntax

### v1.1.0 (2026-04-01)
- Replaced generic `WebSearch` with `multi-search-engine` (`web_fetch`)
- Added support for 17 search engines
- Added URL encoding guidance for Chinese keywords

### v1.0.0 (Initial Release)
- Initial release with bilingual support (EN/ZH)
- 6-step workflow with Peter Thiel monopoly framework
- 4 reference documents
