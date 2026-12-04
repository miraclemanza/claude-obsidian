---
type: meta
title: "Concepts Index"
updated: 2026-12-02
updated: 2026-12-03
updated: 2026-12-04
tags:
  - meta
  - index
  - concept
domain: knowledge-management
status: evergreen
related:
  - "[[index]]"
  - "[[dashboard]]"
  - "[[Wiki Map]]"
  - "[[Hot Cache]]"
  - "[[LLM Wiki Pattern]]"
  - "[[Compounding Knowledge]]"
  - "[[LLM Wiki Pattern]]"
  - "[[Hot Cache]]"
  - "[[Compounding Knowledge]]"
---

# Concepts Index

Navigation: [[index]] | [[entities/_index|Entities]] | [[sources/_index|Sources]]

All concept pages — ideas, patterns, and frameworks extracted from sources.

---

## Knowledge Management

- [[LLM Wiki Pattern]] — the core architecture for persistent, compounding knowledge bases
- [[Hot Cache]] — ~500-word session context file, updated after every ingest
- [[Compounding Knowledge]] — why the wiki grows more valuable over time, unlike RAG
- [[DragonScale Memory]] — memory-layer spec: fold operator, deterministic page addresses, semantic tiling, boundary-first autoresearch (status: shipped v0.4, all four mechanisms opt-in)
- [[Persistent Wiki Artifact]]: durable Markdown page as the LLM's memory object (developing)
- [[Source-First Synthesis]]: provenance discipline for LLM wiki layers (developing)
- [[Query-Time Retrieval]]: query synthesis with citations, complementary to Obsidian search (developing)
- [[Claude Code Projects]]: beta coordinator-plus-threads project model for Claude Code; components, setup, quota, limits (developing, single unverified source)
- [[Cross-Model Review]]: producer model plus a different-vendor reviewer in a bounded loop; gate before paid, public or shared-knowledge steps (developing)

---

## AI Tooling

- [[Agent Harness Token Overhead]]: fixed per-request payload that makes the same model cost different amounts across harnesses (seed, single low-confidence source)
- [[Prompt Cache TTL]]: provider-side prompt cache lifetime and what breaks it (seed, values unverified)
- [[Harness Memory]]: managed long-term memory for HarnessRouter agents, shared across harnesses (developing)

---

## AI Use, Learning and Agents

- [[Cognitive Offloading]]: why unguarded chatbot use harms learning (developing)
- [[Verifiable vs Judgment Tasks]]: jagged intelligence framing (developing)
- [[Eval-Driven Agent Development]]: getting agents past the 80% ceiling (developing)

---

## Add new concepts here as they are extracted from sources.
