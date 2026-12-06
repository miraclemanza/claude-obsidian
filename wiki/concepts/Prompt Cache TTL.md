---
type: concept
title: "Prompt Cache TTL"
address: c-000014
complexity: intermediate
domain: ai-tooling
aliases:
  - "cache hit window"
  - "prompt caching lifetime"
created: 2026-12-03
updated: 2026-12-03
tags:
  - concept
  - ai-tooling
  - token-economics
  - claude-code
status: seed
related:
  - "[[Agent Harness Token Overhead]]"
  - "[[Hot Cache]]"
  - "[[orca-bots-token-savings]]"
sources:
  - "[[orca-bots-token-savings]]"
---

# Prompt Cache TTL

How long a model provider keeps a processed prompt prefix available for reuse. A request that reuses the cached prefix is cheaper and faster; after expiry the full prefix is paid for again (cache hit drops to zero).

> [!note] Not the vault Hot Cache
> This is provider-side prompt caching. The vault's [[Hot Cache]] (`wiki/hot.md`) is an unrelated, file-based session summary.

## Values reported by the source (unverified here)

| Context | Cache lifetime |
|---|---|
| Claude Subscription | 60 min |
| API key | 5 min |
| Sub-agent (either of the above) | 5 min |

Source trace: (a) the table is the author's statement in [[orca-bots-token-savings]]. These values were not checked against Anthropic documentation in this ingest, and provider defaults change. Verify before relying on them.

The author also says the lifetimes are adjustable, without naming the setting.

## Practical implications (from the source)

- A pause longer than the TTL between turns zeroes the hit rate for the next request. Example in the post: a subscription session idle for 60 minutes after the task finishes.
- Heavy sub-agent or API-key workflows are exposed to the 5 min window, so design work to flow continuously inside it.
- Changing the system prompt (for example toggling Artifacts in Claude Code CLI) breaks the cached prefix immediately, regardless of TTL.
- The source credits [[OMP]]'s design with prioritizing cache hit rate, at the cost of modifying the harness loop (see that page for the unresolved ToS claim).

## Related

- [[Agent Harness Token Overhead]]: the fixed payload that caching is meant to amortize.
