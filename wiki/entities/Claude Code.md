---
type: entity
title: "Claude Code"
created: 2026-11-29
updated: 2026-11-29
tags:
  - entity
  - product
  - claude-code
  - anthropic
status: seed
related:
  - "[[Claude Code Projects]]"
  - "[[Claude Projects Across Surfaces]]"
  - "[[claude-code-projects-guide]]"
  - "[[Boris Cherny]]"
sources:
  - "[[.raw/articles/claude-code-projects-guide-2026-11-29.md]]"
address: c-000006
entity_type: product
role: "Anthropic's agentic coding tool; CLI, desktop, web and mobile surfaces"
first_mentioned: "[[claude-code-projects-guide]]"
---

# Claude Code

Anthropic's agentic coding tool. This page records only what [[claude-code-projects-guide]] says; it is a seed and should be extended from primary documentation.

## Facts from the source

- Used "for the largest and longest tasks" among Claude surfaces, yet had no Projects feature until [[Claude Code Projects]] (beta, 2026-09-17 per the article).
- Surfaces named: CLI (terminal), desktop app Code tab, iOS and Android apps, cloud sessions.
- Session types named: cloud session, local session, agent view, routine (recurring scheduled work), plus Claude Tag for Slack-based team use.
- Remote Control: lets a cloud project thread run on the user's machine; needs Claude Code 2.1.280 or later; started with `claude remote-control`.
- Project-related repository conventions: `CLAUDE.md`, `.claude/skills/`, `.claude/agents/`, `.claude/commands/`, `.mcp.json`, `.claude/settings.json`.
- Not supported for Projects: CLI, Amazon Bedrock, Google Cloud, Microsoft Foundry. The `claude project` CLI command is unrelated to Projects.
- Head of the Claude Code team, per the article: [[Boris Cherny]].
