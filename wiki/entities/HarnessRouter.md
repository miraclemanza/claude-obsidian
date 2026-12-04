---
type: entity
title: "HarnessRouter"
created: 2026-12-04
updated: 2026-12-04
tags:
  - product
  - agent-infrastructure
  - open-source
status: current
related:
  - "[[Harness Memory]]"
  - "[[LLM Wiki Pattern]]"
sources:
  - "[[harness-memory-peesamac-post]]"
address: c-000019
---

# HarnessRouter

**Type**: Agent-harness gateway (cloud service + self-hosted Community Edition)
**URL**: https://harnessrouter.ai
**Repo**: https://github.com/HarnessRouter/harnessrouter (Apache-2.0, about 4.6k stars on 2026-12-04)
**Company**: Epsilla (YC S23), per the Product Hunt product history
**Protocol**: Unified Harness Protocol (UHP), https://unifiedharnessprotocol.org

## What It Is

A single API in front of several agent harnesses (Codex, Claude Code, Hermes, PI, DSH and others). A product backend calls an OpenAI Responses-compatible endpoint and selects the harness with `metadata.harness_id`. Sessions, streaming, files, cancellation and failure handling are handled by the router.

It is infrastructure for teams embedding agents in their own product. It is not a plugin for a personal Claude Code or Codex CLI.

## Self-Hosting (Community Edition)

Requirements: Docker, about 4 GB of disk, one model-provider API key. No HarnessRouter account.

```bash
docker run -d --name harnessrouter \
  -p 127.0.0.1:3000:3000 \
  -v harnessrouter:/data \
  harnessrouter/harnessrouter

docker logs -f harnessrouter          # wait for "[harnessrouter] ready on :3000"
docker exec harnessrouter cat /data/selfhost-initial-password
```

Then open http://localhost:3000, sign in as `harnessrouter`, change the password in Profile, add a provider key under **Bring your own key**, and build the first agent from **Start**.

API call once a harness works in the console (key from **API Keys**):

```bash
export HARNESSROUTER_BASE_URL=http://localhost:3000/api/harness
curl --fail-with-body -sS "$HARNESSROUTER_BASE_URL/v1/responses" \
  -H "Authorization: Bearer ${HARNESSROUTER_API_KEY:?}" \
  -H 'content-type: application/json' \
  -d '{"input":"Reply with exactly: it works.",
       "metadata":{"harness_id":"codex"},
       "model":"gpt-5.4-mini","stream":false}'
```

## Cloud Pricing (pricing page, 2026-12-04)

| Item | Price |
|---|---|
| Free plan | No card, no expiry; tasks draw from top-up credit; 7-day task-record retention |
| Developer plan | 20 USD per month, fully usable as included usage |
| Agent work | 0.014 USD per active minute on a plan, 0.020 USD without; waiting time is free |
| Model usage | Provider price, no markup; own keys billed by the provider |
| Top-up | Minimum 10 USD, 5.5% processing fee (minimum 0.80 USD), valid 12 months |
| [[Harness Memory]] | 0.0019 USD per memory operation, storage included (beta) |

## Launch History (Product Hunt)

- 2026-07-24: HarnessRouter, ranked 5th of the day
- 2026-08-16: Community Edition, ranked 1st of the day
- 2026-11-12: [[Harness Memory]], 140 upvotes, no daily-rank badge shown
