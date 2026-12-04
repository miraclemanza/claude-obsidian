---
type: concept
title: "Eval-Driven Agent Development"
address: c-000007
created: 2026-12-04
updated: 2026-12-04
tags:
  - ai-agents
  - evals
  - concept
status: developing
related:
  - "[[Andrew Ng CS329Z Fireside Chat (Thai summary)]]"
  - "[[Andrew Ng]]"
  - "[[Verifiable vs Judgment Tasks]]"
sources:
  - "[[.raw/articles/andrew-ng-cs329z-fireside-chat-thai-summary-2026-12-04.md]]"
complexity: intermediate
domain: ai-agents
aliases:
  - "80% ceiling"
  - "Golden set"
---

# Eval-Driven Agent Development

What separates agent teams that ship from teams that stall, per [[Andrew Ng]] in [[Andrew Ng CS329Z Fireside Chat (Thai summary)]]: disciplined error analysis and evals, applied at the right project phase.

## Two Phases

| Phase | Mode | Typical result |
|---|---|---|
| Exploration | Quick and dirty: wire up a coding agent, iterate prompts, build several prototypes | 0 to about 80% accuracy, fast |
| Hardening | Golden set, evals, CI regression testing | 80% to 90-98%, about 1% at a time |

The percentages are Ng's illustrative figures as relayed by the summary, not measured data.

## Failure Modes

- Only fast mode: plateau near 80%. Each prompt or tool tweak fixes one case and breaks another. Never reaches production.
- Only rigorous mode (common in people from large organisations): too slow during exploration.

## Practices

- Try the real thing early. Model and API behaviour is not predictable from documentation (Ng's example: a public API with a rate limit far below the published figure).
- Start with workflows humans already perform step by step, so an agent failure can be located against the human procedure.
- Constrain by code, not by trust: sandbox, restrict tool permissions to one working folder, test heavily.
- Keep human review for small, high-stakes code.

## Relation to This Wiki

The vault's own tooling follows the same pattern: opt-in scripts with tests (`make test`) and adversarial review rounds, recorded in [[DragonScale Memory]].
