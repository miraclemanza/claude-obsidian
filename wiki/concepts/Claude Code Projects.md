---
type: concept
title: "Claude Code Projects"
created: 2026-11-29
updated: 2026-11-29
tags:
  - concept
  - claude-code
  - projects
  - agents
  - orchestration
status: developing
related:
  - "[[Claude Projects Across Surfaces]]"
  - "[[Claude Code]]"
  - "[[Boris Cherny]]"
  - "[[claude-code-projects-guide]]"
  - "[[Hot Cache]]"
  - "[[Persistent Wiki Artifact]]"
sources:
  - "[[.raw/articles/claude-code-projects-guide-2026-11-29.md]]"
address: c-000004
complexity: intermediate
domain: claude-code
aliases:
  - "Claude Code Projects (beta)"
  - "Projects in Claude Code"
---

# Claude Code Projects

> [!gap] Single unverified source
> All content below comes from [[claude-code-projects-guide]], a Thai secondary article. No Anthropic documentation was checked. Confirm numbers and UI labels before relying on them.

## Definition

One continuous conversation per project in which Claude acts as **coordinator**. The user states work; Claude answers directly or spawns a **thread**, a cloud Claude Code session that does the work. Threads run in parallel, report back, and keep running when the user's laptop is closed. Beta, announced as opening 2026-09-17.

Framing quoted from the source: Anthropic compares it to briefing a chief of staff. [[Boris Cherny]] is said to have stopped managing sessions himself and to send ideas as they occur.

## Two-layer model

| Layer | Role | Visibility |
|-------|------|------------|
| Project conversation (coordinator) | Receives requests, decides thread vs direct answer, remembers all open threads | Sees thread reports, not every step |
| Threads | Do the work, one Claude Code session each, own context window, auto-compacting | Full transcript openable from Overview |

Thread spawn behaviour: short questions are answered inline; new work goes to a new thread or an existing thread on the same topic; Claude may post "Suggested threads" to start one by one or all. Threads can use their own subagents.

Coding threads: branch from main, run in auto mode when the model supports it, open a PR on request or for clear fixes, then watch the PR (auto-fix on CI failure and review comments). Two threads touching the same code produce an ordinary merge conflict.

## Eight components

1. **Project conversation**: single long session; coordinator model and effort set separately from threads.
2. **Threads**: cloud by default; can be told to run locally. Cannot move between projects. Messages typed in a thread's own box always arrive; messages in the main conversation arrive only if Claude matches them to that thread. Permission approvals must be given inside the thread.
3. **Overview panel**: six groups: Ready for review, Waiting on you, Working, Landing, Idle, Resolved. Resolved is set by the user, by Claude after merge, or automatically after one week of quiet; reversible. Tabs: Library, Pull requests, Routines. A dot on the Overview button marks threads waiting on the user.
4. **Project memory**: notes Claude writes itself, indexed by `MEMORY.md`, read by every cloud thread at start. Editable in Project settings, Memory, Auto memory. Separate from local Claude Code auto memory and from `CLAUDE.md`. Rule of thumb: repository facts in `CLAUDE.md`, project facts in memory.
5. **Project instructions**: user-written brief, max 16,000 characters, applied verbatim to the coordinator and every new thread. Edits affect new threads only. Use for non-negotiable rules.
6. **Repositories, files, environment**: all project repositories are cloned into every cloud thread. Uploaded files and Google Drive folders sit at `/mnt/project-files`. The cloud environment sets network access, environment variables, API credentials and a setup script. Default environment is Anthropic's, access level "Trusted" (package registries, GitHub, allowlisted domains).
7. **Connectors, skills, plugins**: claude.ai connectors work in every thread. Skills, subagents and commands load from each repository's `.claude/` folder plus skills enabled on the account. Plugins must be added in Project settings, Plugins; plugins declared in a repository are not installed. Other CLI tools go in the setup script.
8. **Project settings**: five sections: General, Memory, Environment, Plugins, Usage. Text fields need Save changes; every change affects new threads only. General holds Pause (stops all threads and routines until Resume), Archive (hides project, stops threads including PR watchers, threads must be unarchived individually) and Delete (permanent for threads, memory, files; branches and PRs remain on GitHub).

## Availability and requirements

- Plans: Pro and Max only, gradual rollout starting with accounts that have used cloud sessions and have no existing chat or Cowork projects. Team and Enterprise not yet. Waitlist form at claude.com/form/projects.
- Surfaces: Code tab of the desktop app, iOS and Android apps. Not the CLI (the `claude project` CLI command is unrelated), not Amazon Bedrock, Google Cloud or Microsoft Foundry.
- Code host: github.com only (not GitHub Enterprise Server, GitLab, Bitbucket). Account needs push rights and the Claude GitHub App installed (the `/web-setup` token is not enough). Non-owner org members trigger an approval request to the owner. SAML SSO orgs must re-link GitHub and authorize the Claude app.

## Setup sequence (as given in the source)

1. Confirm plan and menu visibility. 2. GitHub app and permissions. 3. Cloud environment (Custom level for internal APIs; setup script runs as root on Ubuntu 24.04; never put secrets in environment variables, use API credentials, which can only be added on an existing environment's edit page and cannot be viewed after saving). 4. New project: one-line measurable Goal, Context limited to repositories almost every task needs. 5. Handle Setup recommendations: first project gets one automatic Claude turn that uses quota; recommended repositories and routines arrive switched on, so untoggle unwanted ones. 6. Write instructions (goal, where work happens, verification, what to do when blocked, what needs approval). 7. Choose models and effort. 8. Trial with one small task, ask for proposed threads first, cap concurrency. 9. Track and close: PR cards offer Resolve conflicts, Fix CI, Address comments, Merge it, Review PR, Create PR.

Shortcut: from a cloud session menu choose "Continue as a project" or "Move to project"; the "Set up project" bar above the input also stops the in-flight turn. The original session stays listed.

## Models and effort (as stated)

Default is Opus throughout; thread effort high, coordinator effort low. Can be lowered per project in Project settings, General (Thread model, Thread effort); a running thread can switch model from its own page.

## Quota behaviour

- Shares the Claude Code quota but is consumed faster.
- Quota consumers: running threads, the coordinator, and idle threads still watching PRs (they wake on CI failure or new comments; stop watching to avoid this).
- Idle or archived projects consume nothing.
- Prompt cache lasts about one hour on Pro and Max; messaging a thread idle longer forces a full re-read, so open a new thread for new work.
- Threads that hit a limit resume automatically when quota resets. A user-stated cap such as "max 2 threads" in conversation is a preference, not enforcement; put hard rules in instructions.
- Usage tab shows tokens by thread and by model.

## Local threads ("Work locally")

Requires Claude Code 2.1.280 or later on the machine, Remote Control enabled (desktop Settings, Claude Code, "Use this computer from your phone and claude.ai", or run `claude remote-control` in the folder). Approve with Allow once. Local thread gets instructions but not project memory, runs in auto mode if enabled locally, and works only while the machine is awake. Not usable when "Require trusted devices" is on. Other threads stay in the cloud.

## Tooling in cloud threads

Commit shared tooling in the repository: `CLAUDE.md`, `.claude/skills/`, `.claude/agents/`, `.claude/commands/`. `.mcp.json` and `.claude/settings.json` are honoured only for single-repository projects. Setup script should finish in about 5 minutes; the environment is cached and rebuilt roughly every 7 days or when the script or domain list changes. Turning off a connector in one thread changes the account-wide default. Secrets: API credentials are injected by Anthropic's proxy after the request leaves the VM, so Claude never sees the key, but APIs behind a VPN cannot be reached this way. GitHub uses its own proxy that allows pushes only to the session's branch.

## Limits (as stated)

- Beta, partial rollout, single-user, no sharing of projects or thread transcripts, no organization controls.
- Quota-hungry; defaults are the most expensive.
- Cloud VM: 4 vCPU, 16 GB RAM, 30 GB disk; github.com only; AWS SSO unsupported.
- Local threads: awake machine only, no memory; local sessions cannot be imported into a project; uncommitted work may be lost.

## When not to use it

Per the source: single-session tasks (plain cloud session), tasks needing the local machine throughout (local session or agent view), recurring scheduled work with no dialogue (routine), team-wide Slack-driven work (Claude Tag).

## Editorial note (not from the source)

The memory design (index file read at start, details opened on demand) resembles this vault's own [[Hot Cache]] then [[Persistent Wiki Artifact]] pattern. This is an observation by the vault maintainer, not a claim made by the article.

## Open questions

- Exact default model and effort wording (source is ambiguous).
- Whether the 16,000-character, 4 vCPU/16 GB/30 GB, 1-week, 7-day and 2.1.280 figures match current official docs.
- Rollout status of the chat and Cowork versions promised for "the next round".
