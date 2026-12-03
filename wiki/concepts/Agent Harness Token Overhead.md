---
type: concept
title: "Agent Harness Token Overhead"
address: c-000004
complexity: intermediate
domain: ai-tooling
aliases:
  - "harness overhead"
  - "per-request base cost"
created: 2026-12-03
updated: 2026-12-03
tags:
  - concept
  - ai-tooling
  - token-economics
  - claude-code
status: seed
related:
  - "[[Prompt Cache TTL]]"
  - "[[Orca]]"
  - "[[OMP]]"
  - "[[orca-bots-token-savings]]"
sources:
  - "[[orca-bots-token-savings]]"
---

# Agent Harness Token Overhead

The same model on the same task can cost different amounts depending on the harness that wraps it, because each harness sends a different fixed payload (system prompt, tool definitions, auxiliary features) with every request.

## Claim (single source, low confidence)

[[orca-bots-token-savings]] reports a proxy-captured comparison on one prompt set with Opus 5.5 at Medium effort:

| Harness | First request | Cost |
|---|---|---|
| Orca Chat UI | 28.9K | $0.96 |
| Orca Terminal | 38.3K | $1.12 |
| Claude Code CLI | 45.7K | $1.31 |
| Claude Desktop | 70.7K | $1.45 |

Request growth from first to last request is about 14 to 18K in every harness (calculation from the source's numbers), so most of the difference is a constant base carried on every request.

## Named contributors

- Feedback tool definition: 1.9K.
- Artifact tools: 7.7 to 12.1K.
- Next Prompt Suggestions: about 13 to 14% of a session.
- The source says removing Artifact tools and Prompt Suggestions recovers roughly 10 to 30%.

## Levers

1. Choose a harness that omits unused tools (for example [[Orca]] Chat UI, per the source).
2. Disable features you do not use (Artifacts, Prompt Suggestions). Both are reported as switchable in Claude Desktop and Claude Code CLI.
3. Do not toggle those features mid-session. The system prompt changes, which invalidates the prompt cache. See [[Prompt Cache TTL]].
4. Reduce roundtrips and handoffs between bots and sub-agents. Each carries duplicated context.

## Caveats

> [!gap] Needs replication
> One author, one run, no variance. The source's full report is unpublished. The itemized overheads explain only part of the Claude Desktop gap. Do not quote these figures as general facts without an independent measurement.

> [!note] Subscription vs API
> Dollar costs are presumably API-equivalent. On a subscription the effect shows up as quota use, which the source did not measure.
