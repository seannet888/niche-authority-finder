# Search Validation Guide — Niche Authority Finder v1.1.0
<!-- version: 1.1.0 | skill: niche-authority-finder -->

## Why Automated Search Validation Is Non-Negotiable

Scoring without search data is opinion. The `web_fetch` tool (via `multi-search-engine`) runs all nine queries automatically — do NOT ask the user to search manually. Three searches per candidate take under two minutes and prevent months of content investment in a dead niche.

**Rule:** Call `web_fetch` for every top candidate before finalizing scores or producing the ranking table.

---

## The Three WEB_FETCH Queries — Exact Templates

### Query 1 — Demand Probe

**Web_fetch call (English keyword):**
```
web_fetch({"url": "https://www.google.com/search?q=AI+video+for+real+estate+agents"})
```

**Web_fetch call (Chinese keyword):**
```
web_fetch({"url": "https://www.baidu.com/s?wd=AI%E8%A7%86%E9%A2%91+%E6%88%BF%E5%9C%B0%E4%BA%A7"})
```

**What to look for:**
- Reddit threads (r/[relevant subreddit])
- Quora / 知乎 answers
- YouTube / Bilibili videos
- Facebook groups / 小红书 posts
- Forum posts or community threads

**Interpretation:**
- Active threads with many replies = strong demand signal (Score 3)
- A few scattered mentions = moderate demand (Score 2)
- No community results, only generic articles = weak demand (Score 1)

---

### Query 2 — Competition Probe

**Web_fetch call:**
```
web_fetch({"url": "https://www.google.com/search?q=[KEYWORD]+blog"})
```
Or Chinese:
```
web_fetch({"url": "https://www.baidu.com/s?wd=[KEYWORD]+博客"})
```

**What to look for:**
Dedicated blogs or content sites appearing in results. Count sites that are entirely focused on this intersection niche — not just articles on general sites.

**Interpretation:**

| Dedicated Sites Found | Interpretation | Score |
|---|---|---|
| 0-2 | Strong opportunity — no dominant authority exists | 3 |
| 3-7 | Moderate competition — examine content quality | 2 |
| 8+ | Heavy competition — niche too broad | 1 |

**Important distinction:** An article on Forbes.com about AI video tools is not a dedicated resource for this niche. Count only sites whose entire focus is this intersection.

---

### Query 3 — Monetization Probe

**Web_fetch call:**
```
web_fetch({"url": "https://www.google.com/search?q=[KEYWORD]+affiliate+program"})
```
Or Chinese:
```
web_fetch({"url": "https://www.baidu.com/s?wd=[KEYWORD]+联盟+佣金"})
```

**What to look for:**
- Direct affiliate programs (ShareASale, CJ, Impact, etc.)
- SaaS tools with referral programs
- Course platforms (Udemy, Teachable creators with affiliate options)
- Amazon Associates products in this niche

**Interpretation:**

| Result | Score | Action |
|---|---|---|
| 2+ direct programs confirmed | 3 | Monetization = strong |
| 1 direct OR 2+ adjacent programs | 2 | Monetization = moderate |
| No programs found | 1 | Monetization = weak; expand niche or find adjacent |

**Adjacent program strategy:** If no direct programs exist, search for tools/services the target audience uses:
- `"AI video tools" affiliate program` (for real estate agents using AI video)
- `"financial planning software" affiliate` (for emergency responders)

---

## Advanced Search Operators (multi-search-engine)

Use these operators to refine searches:

| Operator | Example | Use Case |
|---|---|---|
| `site:` | `site:zhihu.com AI 视频` | Search Zhihu only |
| `site:` | `site:xiaohongshu.com 育儿` | Search Xiaohongshu only |
| `filetype:pdf` | `filetype:pdf market research` | Find reports/ebooks |
| `intitle:` | `intitle:guide AI tools` | Find guides/tutorials |
| `tbs=qdr:m` | Google + `tbs=qdr:m` | Past month only |
| `tbs=qdr:y` | Google + `tbs=qdr:y` | Past year only |

**Chinese platform shortcuts:**
- `site:wechat.com` — WeChat official accounts
- `site:douban.com` — Douban reviews/discussions
- `site:bilibili.com` — Bilibili videos

---

## URL Encoding for Chinese Keywords

Chinese keywords must be URL-encoded for Google:

| Original | URL-Encoded |
|---|---|
| `AI 辅助孩子学习` | `AI%E8%BE%85%E5%8A%A9%E5%AD%A9%E5%AD%90%E5%AD%A6%E4%B9%A0` |
| `财务规划` | `%E8%B4%A2%E5%8A%A1%E8%A7%84%E5%88%92` |
| `急救人员` | `%E6%80%A5%E6%95%91%E4%BA%BA%E5%91%98` |

**Tools:** Use online URL encoder or JavaScript's `encodeURIComponent()`.

**Baidu alternative:** Baidu accepts Chinese directly in `wd=` parameter (no encoding needed in most cases).

---

## Signal Interpretation Matrix

| Demand | Competition | Monetization | Interpretation | Action |
|---|---|---|---|---|
| High (3) | Low (3) | High (3) | Perfect niche — move fast | Proceed to Step 4 |
| High (3) | Low (3) | Low (1) | Good niche, weak monetization | Find adjacent programs |
| High (3) | High (1) | High (3) | Crowded but profitable | Narrow further |
| Low (1) | Low (3) | High (3) | Blue ocean, small market | Validate passion fit |
| Low (1) | High (1) | Low (1) | Dead niche | Return to Step 2 |

---

## Handling Ambiguous Results

### Case 1: Search returns no results
**Possible causes:**
- Keyword too specific or abstract
- URL encoding issue (Chinese keywords)
- Search engine limitation

**Solution:**
1. Shorten the keyword (remove qualifiers)
2. Try alternative search engine (Baidu ↔ Google)
3. Use broader category + `site:` operator

### Case 2: Can't determine if sites are "dedicated"
**Rule of thumb:**
- Homepage focuses on this exact topic = dedicated
- Single article in a general blog = not dedicated
- Subdomain or category page = 0.5 (count as half)

### Case 3: Affiliate program exists but is low-quality
**Evaluation criteria:**
- Commission rate < 5% = low (score 1)
- Cookie duration < 7 days = low (score 1)
- Product reputation poor = reconsider niche

---

## Self-Validation Checklist

Before finalizing scores, confirm:

- [ ] All 9 searches completed (3 candidates × 3 queries each)
- [ ] Search results screenshots/snapshots saved (for reference)
- [ ] Affiliate program links verified (not expired)
- [ ] Competition count documented (list of sites found)
- [ ] URL encoding correct for Chinese keywords

---

## Changelog

### v1.1.0 (2026-04-01)
- ✅ Replaced `WebSearch` with `web_fetch` / `multi-search-engine`
- ✅ Added Chinese keyword URL encoding guidance
- ✅ Added advanced search operators table
- ✅ Added Chinese platform shortcuts (Zhihu, Xiaohongshu, WeChat)
- ✅ Updated signal interpretation matrix

### v1.0.0 (Initial Release)
- Initial search validation guide
- Three-query framework (demand, competition, monetization)
- Signal interpretation matrix
