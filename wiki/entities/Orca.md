---
type: entity
title: "Orca"
address: c-000006
entity_type: product
role: "Orchestrator for multiple coding-agent sessions, with Terminal and Chat UI modes"
first_mentioned: "[[orca-bots-token-savings]]"
created: 2026-12-03
updated: 2026-12-03
tags:
  - entity
  - ai-tooling
  - claude-code
  - orchestrator
status: seed
related:
  - "[[OMP]]"
  - "[[Agent Harness Token Overhead]]"
  - "[[Prompt Cache TTL]]"
  - "[[orca-bots-token-savings]]"
sources:
  - "[[orca-bots-token-savings]]"
---

# Orca

Agent-session orchestrator as described in [[orca-bots-token-savings]]. No independent source has been consulted, so everything below is the post author's account.

## What the source says

- Manages many agent sessions from one place and can be driven remotely from a phone app. Earlier versions were a plain terminal manager.
- Two modes for Claude Code:
  - **Terminal**: opens a Claude Code CLI (TUI) session.
  - **Chat UI**: Orca acts as a small harness and calls the Agents SDK, using the same Claude Subscription quota. Orca can adjust system prompt and some parameters.
- Chat UI strips tools the author does not use (for example the feedback tool, automatically) and offers its own "Orca Artifact", reported to cost fewer tokens than Claude Artifact.
- Reported benchmark: Chat UI had the smallest requests and lowest cost of four harnesses tested. See [[Agent Harness Token Overhead]].
- The author thinks T3 Code (a Chat UI product) pulled users from Orca and prompted the Chat UI. Other tools mentioned in passing: herdr (terminal-based remote workflow the author used before).

## ToS position (author's view, unverified)

Chat UI goes through the Agents SDK, whose harness loop the wrapper cannot alter, so the author considers personal use compliant. Contrast with [[OMP]]. No Anthropic ToS text was read in this ingest.
