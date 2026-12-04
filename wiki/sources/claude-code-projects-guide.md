---
type: source
title: "Claude Code Projects Guide (Thai article)"
created: 2026-11-29
updated: 2026-11-29
tags:
  - source
  - claude-code
  - projects
  - thai
status: developing
related:
  - "[[Claude Code Projects]]"
  - "[[Claude Projects Across Surfaces]]"
  - "[[Claude Code]]"
  - "[[Boris Cherny]]"
sources:
  - "[[.raw/articles/claude-code-projects-guide-2026-11-29.md]]"
address: c-000003
source_type: article
author: ""
date_published: 2026-11-29
url: ""
confidence: medium
key_claims:
  - "Claude Code Projects launched in beta on 2026-09-17: one continuous conversation where Claude acts as coordinator and spawns cloud threads."
  - "Available on Pro and Max only, gradual rollout, desktop Code tab and iOS/Android apps. Not in the CLI, Bedrock, Vertex or Foundry."
  - "Project memory (MEMORY.md index) and project instructions (max 16,000 characters) are separate from CLAUDE.md and from local auto memory."
  - "Usage runs faster than ordinary Claude Code: idle threads watching PRs wake on CI failures and comments, and threads that hit limits resume on quota reset."
  - "Cloud limits: github.com only, 4 vCPU, 16 GB RAM, 30 GB disk, no AWS SSO. Single-user, not shareable."
---

# Source: Claude Code Projects Guide (Thai article)

**Type**: Pasted article, Thai, blog or social-media style. No URL or byline supplied.
**Raw file**: `.raw/articles/claude-code-projects-guide-2026-11-29.md` (verbatim paste, unmodified body)
**Language note**: wiki pages below are written in English; product terms (thread, coordinator, Overview, Library) are kept as in the source.

## Summary

A long-form guide to Claude Code Projects, the beta feature Anthropic opened on 2026-09-17 (date as stated by the article). Structure of the article: what it is, how it differs from chat and Cowork projects, how it works, the eight components, a nine-step setup, a shortcut for converting a cloud session, tips, six usage techniques, three weaknesses, and a closing summary.

The central framing is a shift from the user coordinating many sessions by hand to briefing one coordinator conversation that spawns and tracks threads. Details are consolidated in [[Claude Code Projects]]; the cross-surface comparison is in [[Claude Projects Across Surfaces]].

## Pages Created from This Source

- [[Claude Code Projects]]: concept page with architecture, components, setup, quota behaviour, limits
- [[Claude Projects Across Surfaces]]: chat vs Cowork vs Claude Code Projects
- [[Claude Code]]: product entity
- [[Boris Cherny]]: person entity (attributed claims only)

## Reliability Notes

> [!gap] Unverified against primary documentation
> Every fact in the wiki pages above traces only to this one secondary article. The feature launched after the model knowledge cutoff, and no Anthropic documentation was consulted in this ingest. Treat UI labels, limits (16,000 characters, 4 vCPU / 16 GB / 30 GB, version 2.1.280, one-week auto-resolve, roughly one hour cache) and plan availability as claims to confirm before relying on them.

- The article attributes statements to Anthropic's launch material, to Boris Cherny, and to The Register. None of those primary texts were seen.
- The article's default-model sentence is ambiguous ("Opus everywhere, thread effort high, coordinator effort low, which uses quota fastest"). Recorded as written, not resolved.
- One setup step says to specify the model "เป็นรายงาน" (per report); likely a typo for per-thread. Not relied on.
- Tone is promotional-friendly with a candid "weaknesses" section. The weaknesses section is the more useful part for planning.

## Contradiction Check

No existing wiki page covers Claude Code Projects, so no conflicts were found. Index search for "project", "coordinator", "thread" returned only unrelated pages.
