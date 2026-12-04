---
type: entity
title: "openai/codex-plugin-cc"
address: c-000010
created: 2026-12-02
updated: 2026-12-02
tags:
  - github-repo
  - official
  - claude-code-plugin
  - codex
status: current
related:
  - "[[Cross-Model Review]]"
  - "[[ai-cross-review-claude-codex]]"
  - "[[iampoom]]"
sources:
  - "[[ai-cross-review-claude-codex]]"
---

# openai/codex-plugin-cc

**Type**: Claude Code plugin by OpenAI ("Codex plugin for Claude Code")
**URL**: https://github.com/openai/codex-plugin-cc
**License**: Apache-2.0
**Checked**: 2026-12-02 via the repository README (latest release shown then: v1.0.6, 2026-07-08)

Lets a Claude Code session call Codex for code review or to delegate tasks. It delegates to the locally installed Codex CLI and app server, so it uses the same Codex login and configuration as running Codex directly.

## Why It Matters Here

It is the official tool behind the loop described in [[ai-cross-review-claude-codex]]: Claude produces, Codex reviews read-only. See [[Cross-Model Review]].

## Commands (from the README)

| Command | Purpose |
|---------|---------|
| `/codex:review` | Normal read-only review of uncommitted changes or a branch (`--base <ref>`); not steerable; supports `--wait` and `--background` |
| `/codex:adversarial-review` | Steerable review that challenges design choices and assumptions; accepts focus text; read-only |
| `/codex:rescue` | Hand a task (bug investigation, attempted fix) to Codex through the `codex:codex-rescue` subagent |
| `/codex:transfer` | Create a Codex thread from the current Claude Code session |
| `/codex:status`, `/codex:result`, `/codex:cancel` | Manage background Codex jobs |
| `/codex:setup` | Check Codex install and login; toggle the review gate |

## Install (from the README)

```
/plugin marketplace add openai/codex-plugin-cc
/plugin install codex@openai-codex
/reload-plugins
/codex:setup
```

Requires a ChatGPT subscription (free tier included) or an OpenAI API key, and Node.js 18.18 or later. Usage counts toward Codex usage limits.

## Review Gate

`/codex:setup --enable-review-gate` makes a `Stop` hook run a targeted Codex review of Claude's response; if issues are found, the stop is blocked so Claude addresses them first. The README warns this can create a long-running Claude/Codex loop and drain usage limits quickly, so enable it only when monitoring the session.
