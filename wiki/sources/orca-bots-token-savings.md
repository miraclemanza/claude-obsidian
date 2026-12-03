---
type: source
title: "Orca, Bots and Token Savings (Thai social post)"
address: c-000003
created: 2026-12-03
updated: 2026-12-03
tags:
  - source
  - claude-code
  - token-economics
  - harness
  - orca
status: developing
related:
  - "[[Agent Harness Token Overhead]]"
  - "[[Prompt Cache TTL]]"
  - "[[Orca]]"
  - "[[OMP]]"
sources:
  - "[[.raw/articles/orca-bots-token-savings-2026-12-03]]"
source_type: article
author: "unknown (byline not included in the pasted text)"
date_published: ""
url: ""
confidence: low
key_claims:
  - "Same model and prompts cost less through Orca Chat UI ($0.96) than Orca Terminal ($1.12), Claude Code CLI ($1.31) or Claude Desktop ($1.45)"
  - "Anthropic harnesses attach tools many users never use (SendFeedbackTool, Artifact tools, Next Prompt Suggestions) to every request"
  - "Disabling Artifact tools and Prompt Suggestions is said to recover roughly 10-30% of tokens"
  - "Prompt cache lifetime is 60 min on a Claude Subscription, 5 min on an API key and 5 min for sub-agents, and is reported as adjustable"
  - "Orca Chat UI runs through the Agents SDK (author believes this is within Anthropic ToS for personal use); OMP impersonates Claude Code with an extracted OAuth token (author says this violates ToS)"
---

# Source: Orca, Bots and Token Savings

**Type**: Thai-language social media post, pasted by the vault owner.
**Raw file**: `.raw/articles/orca-bots-token-savings-2026-12-03.md` (verbatim, Thai).
**Author / date / platform**: not included in the paste. Treat as an anonymous practitioner report.

## Summary

A practitioner describes moving from Claude Code CLI to [[Orca]] (an agent session orchestrator with a Terminal mode and a Chat UI mode) as the main harness, and explains why. The argument has three parts: (1) harness choice changes cost for the same model, backed by a small proxy-captured benchmark; (2) most of the saving comes from stripping tools and features that the vendor harness sends on every request; (3) workflow design (fewer roundtrips) and prompt cache lifetime matter more than most users assume. See [[Agent Harness Token Overhead]] and [[Prompt Cache TTL]].

## Benchmark as reported

Setup per the post: identical prompt set (stated as 9 prompts, see inconsistency below) run sequentially through each harness, with a self-built proxy capturing every request sent to Claude. Model: Opus 5.5, Medium effort. Units for request size are not stated (presumably tokens).

| Harness | First request | Last request | Cost to finish |
|---|---|---|---|
| Orca Chat UI | 28.9K | 45.5K | $0.96 |
| Orca Terminal | 38.3K | 53.5K | $1.12 |
| Claude Code CLI (TUI) | 45.7K | 60.1K | $1.31 |
| Claude Desktop | 70.7K | 88.2K | $1.45 |

Source trace: all four columns are copied from the post (a). The derived figures below are calculations from those numbers made in this ingest (b), not claims in the post.

| Comparison (Orca Chat UI vs) | First request smaller by | Last request smaller by | Cost lower by |
|---|---|---|---|
| Orca Terminal | 24.5% | 15.0% | 14.3% |
| Claude Code CLI | 36.8% | 24.3% | 26.7% |
| Claude Desktop | 59.1% | 48.4% | 33.8% |

Observation (b): the first-to-last growth is similar across harnesses (about 14 to 18K), so the gap is mostly a fixed per-request base, not per-turn growth.

## Per-request overhead items named in the post

- SendFeedbackTool: 1.9K (Orca removes it automatically, per the post).
- Artifact tools: 7.7 to 12.1K.
- Next Prompt Suggestions: about 13 to 14% of a session.
- Claim: turning off Artifact tools and Prompt Suggestions returns roughly 10 to 30% depending on situation.
- Orca has its own "Orca Artifact" which the author says uses fewer tokens than Claude Artifact.

## Authentication and ToS claims (author's opinion, unverified)

- [[Orca]] Chat UI is described as a thin harness that calls the Agents SDK and so uses the same Claude Subscription quota. The author reasons this is acceptable for personal use because a wrapper cannot change the SDK's internal harness loop.
- [[OMP]] is described as extracting the OAuth token and presenting itself as Claude Code so that it can modify harness behaviour (and improve cache hit rate). The author calls this a ToS violation, while reporting years of use without a ban.
- The author advises checking how any harness authenticates to Claude. Wiki status: these are the author's interpretations. No Anthropic ToS text was consulted in this ingest.

## Workflow advice

- Fewer roundtrips and handoffs between bots and agents, because each carries duplicated context and costs tokens.
- Keep work continuous inside the cache window. See [[Prompt Cache TTL]].
- Toggling Artifact or suggestion features in Claude Code CLI mid-use changes the system prompt and drops cache hits, so the author keeps CLI at defaults and uses Orca Chat for the trimmed setup.

## Weaknesses and open questions

> [!gap] Evidence quality
> Single run, single author, one model and effort level, no repeats or variance reported. The "full report" is promised but not in the source ("ขอแบบเต็ม").

> [!gap] Internal inconsistency
> The post says 9 prompt sets, then labels the final request "Prompt 10". One request per prompt would not match 9; possibly an initial warm-up or a counting slip. Not resolvable from the text.

> [!gap] Unexplained gap
> Claude Desktop's first request is 41.8K larger than Orca Chat UI's (calculation b). The named items (1.9K + 7.7 to 12.1K) account for only about 9.6 to 14K at most. The remainder (system prompt, other tools, harness context) is not itemized in the post.

> [!gap] Cost basis
> Dollar figures are presumably API-equivalent cost computed from proxy traces. Subscription users do not pay per token, so the practical effect there is quota consumption, which the post does not measure.

## Pages created from this source

- [[Agent Harness Token Overhead]]
- [[Prompt Cache TTL]]
- [[Orca]]
- [[OMP]]
