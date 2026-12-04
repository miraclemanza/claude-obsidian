---
type: concept
title: "Cross-Model Review"
address: c-000009
created: 2026-12-02
updated: 2026-12-02
tags:
  - llm-workflow
  - verification
  - claude-code
  - codex
status: developing
related:
  - "[[ai-cross-review-claude-codex]]"
  - "[[codex-plugin-cc]]"
  - "[[LLM Wiki Pattern]]"
  - "[[Source-First Synthesis]]"
  - "[[DragonScale Memory]]"
sources:
  - "[[ai-cross-review-claude-codex]]"
---

# Cross-Model Review

Cross-model review is a workflow where one AI system produces work and a model from a different vendor reviews it, with fixes fed back to the producer automatically. The reviewer reads and comments; the producer edits; the human decides what remains.

## Why a Different Vendor

Per [[ai-cross-review-claude-codex]], a model checking its own output shares the original viewpoint, information and reasoning, so what it missed while writing it tends to be missed again while reviewing, and it tends to favor its own work. A model from another vendor brings a different perspective. The source cites two papers on self-correction and self-preference but notes they do not measure the benefit of cross-vendor review; the claim is the author's experience (see caveats in the source page).

## The Loop

1. Producer (Claude) completes the task.
2. Producer calls the reviewer (Codex) in read-only mode.
3. Producer fixes what the reviewer found.
4. One re-check, then hand off to the human with a summary.

Capping the re-check at one round is part of the recipe. It bounds cost and avoids endless producer-reviewer ping-pong.

## Where to Place the Review

Put the review at a gate where a mistake is expensive to undo:

- Before a paid step (for example text-to-speech of a script).
- Before publishing (inline comments on the draft).
- Before content enters a knowledge base that other agents read. The writer must not certify its own work, because one wrong fact propagates to every agent that reads it.

## Tooling Options (from the source)

| Tool | Role |
|------|------|
| [[codex-plugin-cc]] | Codex called from inside a Claude Code session; read-only review and adversarial review commands; optional review gate |
| `codex exec` | Script-level call to Codex, read-only by default |
| Codex review on GitHub | Automatic pull request review focused on important problems |
| Claude Code on GitHub | The Anthropic-side equivalent for pull request review |

## Risks

- Quota use: every reviewer call counts against the reviewer's account limits.
- Unbounded loops: an always-on gate can cycle for a long time; cap rounds and watch the session.
- False confidence: agreement between two models is not ground truth. The human still owns the final decision, and the evidence for quality gains is anecdotal so far.

## In This Vault

The vault already uses a Codex adversarial verifier for large changes (see [[DragonScale Memory]] and [[hot]]). For ingest quality, the same idea would apply to new wiki pages: the model that wrote a page should not be the only one to approve it. Candidate extension, not implemented: an optional review step in the wiki-ingest and wiki-lint skills.
