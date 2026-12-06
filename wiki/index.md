---
type: meta
title: "Wiki Index"
updated: 2026-12-02
updated: 2026-12-03
updated: 2026-12-04
tags:
  - meta
  - index
status: evergreen
related:
  - "[[overview]]"
  - "[[log]]"
  - "[[hot]]"
  - "[[dashboard]]"
  - "[[Wiki Map]]"
  - "[[concepts/_index]]"
  - "[[entities/_index]]"
  - "[[sources/_index]]"
  - "[[LLM Wiki Pattern]]"
  - "[[Hot Cache]]"
  - "[[Compounding Knowledge]]"
  - "[[Andrej Karpathy]]"
---

# Wiki Index

Last updated: 2026-12-04 | Total pages: 56 | Sources ingested: 7

Navigation: [[overview]] | [[log]] | [[hot]] | [[dashboard]] | [[Wiki Map]] | [[getting-started]]

---

## Concepts

- [[LLM Wiki Pattern]] — the pattern for building persistent, compounding knowledge bases using LLMs (status: mature)
- [[Hot Cache]] — ~500-word session context file, updated after every ingest and session (status: mature)
- [[Compounding Knowledge]] — why wiki knowledge grows more valuable over time, unlike RAG (status: mature)
- [[cherry-picks]] — prioritized feature backlog from ecosystem research; 13 features to add to claude-obsidian (status: current)
- [[SVG Diagram Style Guide]] — canonical visual style for all diagrams: Space Grotesk, #0A0A0A dark theme, #E07850 accent, full design tokens (status: evergreen)
- [[Pro Hub Challenge]] — community challenge pattern for building claude-seo/claude-blog extensions; first challenge produced 6 submissions, 5 integrated in v1.9.0 (status: evergreen)
- [[Semantic Topic Clustering]] — SERP-based keyword grouping replacing paid tools; hub-spoke architecture with interactive visualization (status: evergreen)
- [[Search Experience Optimization]] — "read SERPs backwards" methodology for page-type mismatch detection and persona scoring (status: evergreen)
- [[SEO Drift Monitoring]] — "git for SEO" baseline/diff/track with 17 comparison rules and SQLite persistence (status: evergreen)
- [[DragonScale Memory]] — memory-layer spec inspired by the Heighway dragon curve; fold operator, deterministic page addresses, semantic tiling, boundary-first autoresearch (status: shipped v0.4, all four mechanisms opt-in)
- [[Persistent Wiki Artifact]]: durable Markdown page as the LLM's memory object, distinct from ephemeral chat turns (status: developing)
- [[Source-First Synthesis]]: provenance discipline; raw sources stay immutable while the wiki layer is synthesized and cited (status: developing)
- [[Query-Time Retrieval]]: wiki query path synthesizes with citations; complementary to Obsidian's in-vault search (status: developing)
- [[Claude Code Projects]]: beta coordinator-plus-threads project model for Claude Code; components, setup, quota behaviour, limits (status: developing, single unverified source)
- [[Cross-Model Review]]: producer model plus a different-vendor reviewer in a bounded loop; gate before paid, public or shared-knowledge steps (status: developing)
- [[Agent Harness Token Overhead]]: per-request base payload that makes harness choice change cost for the same model (status: seed)
- [[Prompt Cache TTL]]: provider prompt cache lifetime (subscription vs API vs sub-agent, as reported) and what invalidates it (status: seed)
- [[Harness Memory]]: long-term memory layer for HarnessRouter agents; pluggable engines (Mem0, Graphiti, Hindsight, ReMe), shared across harnesses (status: developing)
- [[Cognitive Offloading]]: handing the thinking to AI raises assisted performance and lowers unassisted performance; PNAS 2025 evidence verified (status: developing)
- [[Verifiable vs Judgment Tasks]]: Andrew Ng's jagged-intelligence framing; AI improves fast where output is checkable, slowly where judgment is needed (status: developing)
- [[Eval-Driven Agent Development]]: quick-and-dirty to 80%, then golden sets, evals and regression tests to reach production (status: developing)

---

## Entities

- [[Andrej Karpathy]] — AI researcher, creator of the LLM Wiki pattern, former Tesla AI director (status: developing)
- [[Ar9av-obsidian-wiki]] — multi-agent compatible LLM Wiki plugin; delta tracking manifest (status: current)
- [[Nexus-claudesidian-mcp]] — native Obsidian plugin + MCP bridge; workspace memory, task management (status: current)
- [[ballred-obsidian-claude-pkm]] — goal cascade PKM; auto-commit hooks, /adopt command (status: current)
- [[rvk7895-llm-knowledge-bases]] — 3-depth query system, Marp slides, parallel deep research (status: current)
- [[kepano-obsidian-skills]] — official skills from Obsidian creator; defuddle, obsidian-bases (status: current)
- [[Claudian-YishenTu]] — native Obsidian plugin embedding Claude Code; plan mode, @mention (status: current)
- [[Orca]]: agent-session orchestrator with Terminal and Chat UI modes (status: seed)
- [[OMP]]: Claude-compatible harness using OAuth; ToS claim unverified (status: seed)
- [[Claude SEO]] — Tier 4 Claude Code skill for SEO analysis; 23 skills, 17 agents, 30 scripts at v1.9.0 (status: evergreen)
- [[Claude Code]]: Anthropic's agentic coding tool; surfaces, session types, Remote Control (status: seed)
- [[Boris Cherny]]: head of the Claude Code team per one source; attributed claims only (status: seed)
- [[codex-plugin-cc]] — OpenAI's official Codex plugin for Claude Code; read-only review, adversarial review, optional review gate (status: current)
- [[iampoom]] — Thai-language AI tips creator; author of the Claude/Codex cross-review video and post (status: current)
- [[HarnessRouter]]: one API in front of Codex, Claude Code, Hermes and other agent harnesses; Apache-2.0 Community Edition (status: current)
- [[Andrew Ng]]: founder of DeepLearning.AI, co-founder of Coursera; positions on AI and learning, agents, coding (status: seed)

---

## Sources

- [[claude-obsidian-ecosystem-research]] — 2026-04-08 | web research across 16+ repos | 8 wiki pages created
- [[claude-code-projects-guide]]: 2026-11-29 | Thai article on Claude Code Projects (beta) | 4 pages created
- [[ai-cross-review-claude-codex]] — 2026-12-02 | YouTube Short + blog post (Thai) | 3 wiki pages created
- [[orca-bots-token-savings]]: 2026-12-03 | Thai social post, harness token overhead and cache TTL | 4 pages created (confidence: low)
- [[harness-memory-peesamac-post]]: 2026-12-04 | Thai social post cross-checked against official docs | 2 wiki pages created
- [[Andrew Ng CS329Z Fireside Chat (Thai summary)]]: 2026-12-04 | Thai secondhand summary of a Stanford CS329Z talk | 5 wiki pages created

---

## Questions

- [[How does the LLM Wiki pattern work]] — how the pattern works and why it outperforms RAG at human scale (status: developing)

---

## Comparisons

- [[Wiki vs RAG]] — when to use a wiki knowledge base versus RAG; verdict: wiki wins at <1000 pages
- [[claude-obsidian-ecosystem]] — feature matrix of 16+ Claude+Obsidian projects; where claude-obsidian wins and gaps
- [[Claude Projects Across Surfaces]]: chat vs Cowork vs Claude Code Projects; coordinator model adds task decomposition and self-memory

---

## Decisions

- [[2026-04-14-community-cta-rollout]] - Skool community CTA footer added to 6 skill repos with per-tool frequency rules (status: active)
- [[2026-04-15-slides-and-release-session]] - Claude SEO v1.9.0 slides (15-slide HTML deck) + GitHub release v1.9.0 with PDF asset (status: complete)
- [[2026-04-15-release-report-session]] - Claude SEO v1.9.0 Release Report PDF: dark theme, 13 pages, WeasyPrint layout fixes, Challenge v2 added (status: complete)
- [[2026-04-14-claude-seo-v190-session]] - Claude SEO v1.9.0 Pro Hub Challenge integration: 5 submissions, 4 new skills, 4 review rounds, cybersecurity audit (status: complete)

---

## Domains

<!-- Add domain entries here after scaffold -->
