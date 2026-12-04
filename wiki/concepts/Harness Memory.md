---
type: concept
title: "Harness Memory"
created: 2026-12-04
updated: 2026-12-04
tags:
  - agent-memory
  - long-term-memory
  - multi-agent
status: developing
related:
  - "[[HarnessRouter]]"
  - "[[DragonScale Memory]]"
  - "[[LLM Wiki Pattern]]"
  - "[[Persistent Wiki Artifact]]"
  - "[[Hot Cache]]"
sources:
  - "[[harness-memory-peesamac-post]]"
address: c-000018
---

# Harness Memory

Long-term memory built into [[HarnessRouter]] agents. Launched 2026-11-12, in beta. Available in Community Edition and on the cloud service.

## Mechanism

1. **Engine chosen at agent build time.** The console picks a memory engine to fit the agent's job and states the reason. An agent that only transforms its input (a translator) gets none. The choice can be changed.
2. **Loaded at task start.** About 2,000 tokens of standing records are placed in the agent's instructions each turn.
3. **Used through tools during the turn.** The agent can recall, remember, read, revise, forget, list, and follow links. Some engines allow structured queries.
4. **Kept when the turn ends**, so later tasks start from earlier ones.

Record kinds: episodes, facts, notes, procedures, links, entities. Memories nest like folders; access is granted per memory and inherited downward.

## Engines

| Engine | License | How it stores memory |
|---|---|---|
| Mem0 | Apache-2.0 | Short facts drawn from what was said |
| Graphiti | Apache-2.0 | A graph of things and their relations over time |
| Hindsight | MIT | Facts and the things they involve, consolidated in the background |
| ReMe | Apache-2.0 | Markdown files in folders, with links |
| Own service | n/a | Any provider implementing the UHP Memories chapter |

## Sharing and Safety

- One memory can be switched on for agents on different harnesses. In the vendor demo a Codex agent saves a plan and a Claude Code agent recalls it in a new session.
- Per-person memory: send `"user": "<your id>"` on `POST /{harness_id}/v1/responses`; that task reads and writes only that person's memory.
- Recalled memory reaches the agent as data fenced off from instructions, labelled with its author.
- Agents can forget a record; only people can erase a memory.
- The Memory page has Data, Schema and Settings tabs. Records can be viewed, edited and deleted.

## Limits and Cost

- One recall returns 1 to 100 records (default 8), across at most 200 memories.
- One tool result is capped at 60,000 characters.
- 0.0019 USD per memory operation; storage included; beta price.

## Known Gaps

> [!warning] Unverified
> These come from Product Hunt comments relayed by [[harness-memory-peesamac-post]]. The comments could not be retrieved on 2026-12-04.

- No time-based expiry of records.
- No detection when a remembered file or function has been deleted; a source-sync feature is said to be in progress.
- Conflicting records from two agents are both kept, labelled by author, for a person to resolve.

## Relation to This Vault

Both approaches give several agents one persistent memory. This vault does it with plain Markdown read through `CLAUDE.md`, `AGENTS.md` and `GEMINI.md` ([[LLM Wiki Pattern]], [[DragonScale Memory]]). Harness Memory does it with a managed service and retrieval tools, for agents hosted inside HarnessRouter.

| | This vault | Harness Memory |
|---|---|---|
| Works with a local Claude Code or Codex CLI | Yes | Only for agents run through HarnessRouter |
| Storage | Markdown in git | Engine-specific store (ReMe is closest: Markdown files) |
| Recall | Agent reads [[Hot Cache]], index, then pages | Tool-based recall plus standing records |
| Per-end-user isolation | No | Yes |
| Cost | None beyond model tokens | Per memory operation |
| Staleness control | Lint, folds, git history | Manual edit in the Data tab |
