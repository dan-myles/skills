---
name: executor
description: Reach every outside service (GitHub, Slack, Linear, Notion, Gmail, Calendar, Sentry, PostHog, Vercel, Cloudflare, databases, docs, and more) through Executor, the one MCP server that connects them all. Must always apply whenever a task could use a tool, account, or live data beyond the local files.
---

# Executor

Our MCP servers are connected through Executor. Its tools are `search`, `describe`, `call`, `execute`, `resume`, and `skills`, plus one tool per connected app named after its slug (`github`, `slack`, `linear`, …). Before saying a service isn't available, or reaching for a CLI, a web search, or memory, check Executor.

## Which server

- Executor is usually the `executor` MCP server. With more than one connected (say, personal and work accounts, such as `executor` and `executor-work`), pick by whose data it is; when unsure, search each.
- A desktop-control server such as `cua-driver` sits outside Executor.
- In Capy, Executor's tools are `tools.executor.*` inside `execute`. Capy's own GitHub and Slack tools still own Capy's workflows (`pr_create`, PR comments, Slack posts); use Executor for everything else.

## When

1. Live data from a connected service (mail, chat, issues, docs, calendars, errors, analytics, cloud): query Executor first, before local searches, unauthenticated CLIs, the public web, or memory.
2. Asked to draft, file, send, schedule, or save something in a connected service: do it with that app's tools, not by writing the text out. Any messaging rules the user has (such as a `personal-messaging` skill) still apply.
3. Purely local code reading or editing: skip it.

## How

1. `search({ query })` for the tool. It returns the exact path (`tools.<slug>.<tool>`) and input type. An app with its own tool also lists its operations when called with `{}`.
2. `describe({ paths })` for the full signature. Never guess argument names.
3. Independent calls go through `call`, several at once as an array. When one result feeds the next, or a big result needs filtering, write one `execute` program and return only what's needed.
4. A call that pauses for approval or input: show it to the user, then `resume` it. Never repeat the call or rerun the program.
5. An app that isn't connected: say so and name it. Accounts connect through Executor's own links; never ask for a token or key in chat.

Executor's own guides are in `skills({ app: "executor" })`; read `code-mode` before a long `execute` program.
