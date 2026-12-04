---
type: source
title: "Harness Memory (peesamac post + official docs check)"
created: 2026-12-04
updated: 2026-12-04
tags:
  - agent-memory
  - social-post
  - fact-check
status: current
related:
  - "[[Harness Memory]]"
  - "[[HarnessRouter]]"
  - "[[DragonScale Memory]]"
raw_file: ".raw/articles/harness-memory-peesamac-post-2026-12-04.md"
address: c-000017
---

# Source: Harness Memory (peesamac post + official docs check)

**Type**: Thai social media post (hashtag #peesamac), pasted by the user; original URL unknown
**Date ingested**: 2026-12-04
**Cross-checked against** (all fetched 2026-12-04):

- https://harnessrouter.ai/harness-memory (product page)
- https://harnessrouter.ai/docs/harness-memory (docs)
- https://harnessrouter.ai/pricing
- https://github.com/HarnessRouter/harnessrouter (README)
- https://www.producthunt.com/products/harnessrouter (launch list)

## Summary

The post introduces [[Harness Memory]], the long-term memory layer of [[HarnessRouter]]. Its core description holds up against the official pages. Two details do not: the memory pricing model, and the Product Hunt rank, which could not be confirmed.

## Claim check

| Claim in post | Status | Evidence |
|---|---|---|
| Long-term memory for agents built on HarnessRouter | Confirmed | Product page, docs |
| Written by a Codex agent, recalled by a Claude Code agent in a new session | Confirmed, with scope | Product page demo. Both agents are HarnessRouter-hosted and share one memory. Not a statement about standalone local CLI sessions |
| Engines: Mem0, Graphiti, Hindsight, ReMe, or your own | Confirmed | Product page section 05 |
| Engine auto-picked with a reason; a translator-type agent gets none | Confirmed | Product page section 01 |
| Data tab shows records and who wrote them; editable and deletable | Confirmed | Product page sections 02 and 04 |
| Community Edition is open source, Apache-2.0, self-hostable | Confirmed | GitHub README |
| Developer plan at 20 USD per month; free plan exists | Confirmed | Pricing page |
| Memory billed by data size per hour | Contradicted | Docs: 0.0019 USD per memory operation, storage included, beta price |
| Launched on Product Hunt 12 Nov 2026 | Confirmed | Product Hunt launch list |
| Ranked 7th of the day | Unverified | Launch list shows 140 upvotes and no daily-rank badge |
| About 30 supported harnesses | Unverified | README names Codex, Claude Code, Hermes, PI, DSH "and more" |
| Standing team rules settable only by people | Partly confirmed | Docs describe about 2,000 tokens of standing records per turn; the "people only" detail comes from Product Hunt comments, which were not retrievable |
| Conflicting records kept with author labels | Unverified | Product Hunt comments not retrievable |
| No time-based expiry; no awareness of deleted files or functions | Unverified | Product Hunt comments not retrievable |

## Pages Created from This Source

- [[Harness Memory]]
- [[HarnessRouter]]
