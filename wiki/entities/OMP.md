---
type: entity
title: "OMP"
address: c-000007
entity_type: product
role: "Alternative agent harness that connects to a Claude Subscription via OAuth"
first_mentioned: "[[orca-bots-token-savings]]"
created: 2026-12-03
updated: 2026-12-03
tags:
  - entity
  - ai-tooling
  - claude-code
  - harness
status: seed
related:
  - "[[Orca]]"
  - "[[Prompt Cache TTL]]"
  - "[[Agent Harness Token Overhead]]"
  - "[[orca-bots-token-savings]]"
sources:
  - "[[orca-bots-token-savings]]"
---

# OMP

Agent harness mentioned in [[orca-bots-token-savings]]. The post does not expand the abbreviation, and this wiki does not guess it.

## What the source says

- Connects to a Claude Subscription through OAuth.
- Wants to change the internal harness loop, so it extracts the OAuth token and presents itself as Claude Code when calling Anthropic models (author's description).
- The author calls this a ToS violation, yet reports using OMP with a subscription for over a year with no ban, and says they update OMP constantly so the impersonation stays current.
- The author credits the design with high cache hit rate and token savings. See [[Prompt Cache TTL]].
- Promised follow-up post on the topic; not in this source.

## Risk framing from the source

Harnesses that go through the Agents SDK are seen as lower ban risk than ones that impersonate Claude Code with an extracted token. This is the author's opinion, unverified here.

> [!gap] Needs primary source
> Before acting on the ToS claims, read Anthropic's current terms and usage policy directly. This page records a claim, not a ruling.
