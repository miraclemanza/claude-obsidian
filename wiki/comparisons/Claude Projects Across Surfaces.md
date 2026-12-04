---
type: comparison
title: "Claude Projects Across Surfaces"
created: 2026-11-29
updated: 2026-11-29
tags:
  - comparison
  - claude-code
  - projects
  - cowork
status: developing
related:
  - "[[Claude Code Projects]]"
  - "[[Claude Code]]"
  - "[[claude-code-projects-guide]]"
sources:
  - "[[.raw/articles/claude-code-projects-guide-2026-11-29.md]]"
address: c-000005
subjects:
  - "[[Claude Code Projects]]"
  - "Chat Projects"
  - "Cowork Projects"
dimensions:
  - "unit of work"
  - "memory"
  - "where work runs"
  - "plans and sharing"
verdict: "Chat and Cowork projects store context for Claude to use; Claude Code Projects adds a coordinator that decomposes, tracks and remembers the work itself."
---

# Claude Projects Across Surfaces

> [!gap] Single unverified source
> Chat and Cowork details are second-hand: they appear only as contrast points in [[claude-code-projects-guide]].

Source's one-line summary: chat and Cowork projects are context containers Claude draws on; Claude Code Projects is a conversation with a supervisor inside it. Older projects help Claude remember context the user supplied; the new one helps Claude remember and coordinate its own work.

| Dimension | Chat Projects | Cowork Projects | Claude Code Projects |
|-----------|---------------|-----------------|----------------------|
| Origin | Since 2024 | Added later | Beta, opening 2026-09-17 |
| Unit of work | Separate chats, isolated from each other | Tasks share context; nobody decomposes or follows up | One conversation; Claude chooses to answer, spawn a thread or route to an existing thread; code threads own a branch and PR |
| Context store | Uploaded document library plus project instructions | Local folders or chat-project context | Library (user files plus thread output) plus project instructions |
| Memory | None described beyond instructions and documents | Per-project memory | Claude-written project memory indexed by `MEMORY.md` |
| Scheduling | Not described | Scheduled tasks | Routines tab in Overview |
| Where work runs | Chat | Not described | Anthropic cloud VMs; individual threads can run on the user's machine via Remote Control |
| Plans | All plans | Not described | Pro and Max only (beta) |
| Sharing | Team and Enterprise can share | Not described | Single user, no sharing |

## Direction of travel

Per the source, Anthropic stated that the new format will extend to chat, Cowork, and Team and Enterprise plans in a later round. Existing Pro and Max projects keep working and are upgraded when the rollout reaches them.

## Choosing between surfaces and neighbours

| Need | Source's recommendation |
|------|-------------------------|
| Goal spans several sessions and spawns sub-tasks | Claude Code Projects |
| Finishes in one session | Ordinary cloud session |
| Everything needs the local machine | Local session or agent view |
| Repeating scheduled job, no dialogue | Routine |
| Whole team commands work in Slack | Claude Tag |
