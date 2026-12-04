---
type: concept
title: "Verifiable vs Judgment Tasks"
address: c-000006
created: 2026-12-04
updated: 2026-12-04
tags:
  - ai-capabilities
  - concept
status: developing
related:
  - "[[Andrew Ng CS329Z Fireside Chat (Thai summary)]]"
  - "[[Andrew Ng]]"
  - "[[Cognitive Offloading]]"
  - "[[Eval-Driven Agent Development]]"
sources:
  - "[[.raw/articles/andrew-ng-cs329z-fireside-chat-thai-summary-2026-12-04.md]]"
complexity: intermediate
domain: ai-capabilities
aliases:
  - "Jagged intelligence"
---

# Verifiable vs Judgment Tasks

[[Andrew Ng]]'s framing of why AI capability is uneven ("jagged intelligence"), as reported in [[Andrew Ng CS329Z Fireside Chat (Thai summary)]].

| | Verifiable tasks | Judgment tasks |
|---|---|---|
| Definition | Output can be checked automatically | No single right answer, only better and worse ones |
| Examples | Code that passes tests, maths proofs | System architecture, feature priority, hiring timing, market choice |
| Training signal | Simulated environments, millions of scored attempts | Expert labelling, hard-to-specify rewards, reward hacking |
| Benchmarking | Easy | Hard |
| Rate of AI progress | Fast | Slow |

## Consequences

- Wins on narrow verifiable tasks (Deep Blue, Watson, AlphaGo) did not generalise as widely as people assumed.
- Expert asymmetry: in your own field you see the model's weak answers. Outside it, the same fluency reads as competence. Treat confident answers in unfamiliar fields as unverified.
- Humans retain off-screen context that models do not have.
- Career advice that follows: build field-specific judgment and pair it with AI, since tool skills alone commoditise quickly.

## Link to Learning

Judgment is built by doing the work. [[Cognitive Offloading]] removes that practice, so heavy offloading erodes the one capability the framing says humans keep.
