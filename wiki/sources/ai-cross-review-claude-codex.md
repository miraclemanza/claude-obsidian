---
type: source
title: "AI Cross-Review: Claude Works, Codex Reviews (iampoom)"
address: c-000003
created: 2026-12-02
updated: 2026-12-02
tags:
  - claude-code
  - codex
  - cross-model-review
  - workflow
  - video
status: current
related:
  - "[[Cross-Model Review]]"
  - "[[codex-plugin-cc]]"
  - "[[iampoom]]"
  - "[[LLM Wiki Pattern]]"
  - "[[Source-First Synthesis]]"
raw_file: ".raw/articles/ZC1paXzt9Co-youtube-short-2026-12-02.md"
raw_file_2: ".raw/articles/ai-cross-review-claude-codex-2026-12-02.md"
source_url: "https://www.youtube.com/shorts/ZC1paXzt9Co"
---

# Source: AI Cross-Review, Claude Works, Codex Reviews

**Type**: YouTube Short (2:03, Thai) plus companion blog post
**Creator**: [[iampoom]] (Poom)
**Video**: https://www.youtube.com/shorts/ZC1paXzt9Co (uploaded 2026-12-02)
**Article**: https://iampoom.com/blog/ai-cross-review-claude-codex (2026-12-02)
**Raw files**: `.raw/articles/ZC1paXzt9Co-youtube-short-2026-12-02.md` (description + auto-caption transcript), `.raw/articles/ai-cross-review-claude-codex-2026-12-02.md` (article text)

## Summary

The creator runs a loop where Claude does the work and a Codex instance from a different vendor reviews it automatically. Claude fixes what Codex finds, the work is re-checked once, and the human sees only the result and the decisions that need a person. The pattern is documented in [[Cross-Model Review]].

## Core Claims (author's, not independently tested here)

- A model reviewing its own output has blind spots: same viewpoint, same information and reasoning as when it wrote it, and a tendency to favor its own work. A different vendor's model is a better fault-finder.
- Loop (article): (1) Claude finishes the task. (2) Claude calls Codex, which reads only and does not edit. (3) Claude fixes what Codex found. (4) One re-check, then the work goes to the human. The video's prompt says "re-check only one more round".
- Four stated benefits: higher quality, no manual hand-off between chats, problems caught before a paid or irreversible step, and no need to read every line.
- Three use cases: review before a paid step (a narration script checked before voice recording; Codex once caught sentences that overclaimed the data), review before publishing to a website (Codex comments inline on the spot), and review of a shared knowledge base before every AI agent reads it (Claude writes, Codex reviews, and the writer may not certify its own work, because an error would propagate to every agent that reads it).
- Setup: Claude Code plus Codex (a ChatGPT account works, including free). Two prompts are given in the source: one asking Claude Code to set up Codex review, one telling it to call Codex after finishing documents or presentations and save the method as a skill.

## Caveats

- **Evidence is anecdotal.** The article itself says the two research papers it cites studied self-correction and self-preference, and did not measure how much cross-vendor review improves quality. The improvement claim rests on the author's own experience.
- **Papers cited by the article, not verified in this session**: "Large Language Models Cannot Self-Correct Reasoning Yet" (https://arxiv.org/abs/2310.01798) and "LLM Evaluators Recognize and Favor Their Own Generations" (https://arxiv.org/abs/2404.13076). Titles and URLs are as given in the source; their content was not checked here. Status: UNVERIFIED.
- **Cost and loop risk** (article, citing OpenAI): Codex calls count against the Codex quota, and the optional review gate can loop for a long time and drain quota quickly; enable it only while watching. Details in [[codex-plugin-cc]].
- The video transcript is YouTube auto-captions. Product names are garbled ("คลอส" for Claude, "โคเด็กซ์" for Codex); the description and article were used as the authority for wording.
- Example numbers in the article's images (for example 68% of 420 respondents) are fictional illustrations, not data.
- The description also promotes the creator's paid eBook and skill bundle.

## Entities and Concepts

- [[Cross-Model Review]] (concept, new)
- [[codex-plugin-cc]] (entity, new)
- [[iampoom]] (entity, new)

## Connection to This Vault (wiki synthesis, not from the source)

Use case 3 is the same problem this vault faces: a wiki that agents read must not be wrong, so the writer should not be the only checker. This vault's own history already follows the pattern, with Codex review rounds used as adversarial verifiers during the DragonScale work (see [[hot]] and [[DragonScale Memory]]). The source frames it as a general rule for shared knowledge bases, which fits [[LLM Wiki Pattern]] and strengthens the provenance discipline in [[Source-First Synthesis]].
