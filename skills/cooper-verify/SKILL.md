---
name: cooper-verify
disable-model-invocation: true
description: "Write or maintain a repo's own verification skill, named `verify`: how to launch the real app, drive it the way a user does, capture evidence, and clean up, plus a feature map with one recipe per user-facing feature. Create builds it from the codebase and proves it once. Maintain checks every feature against source and drives each one live, then fixes drift in one PR. Manual-only: `/cooper-verify [create|maintain]` in Claude Code, `$cooper-verify ...` in Codex. `cooper` offers it when a repo has none."
---

# Verify

Every repo Cooper works in needs a scripted way to prove behavior on the surface a user touches. That proof is specific to the repo, so it lives there as its own skill, `verify`. This skill writes it and keeps it true.

## Where the verify skill lives

- `.agents/skills/verify/`, committed in the repo it covers, so any agent in the repo can ask for `verify` without knowing which tool wrote it. Codex, Amp, Cursor, and most other agents read `.agents/skills/`. A repo with several apps that each launch differently gets one skill per app, `verify-<app>`, where `<app>` is the app's short name.
- `.claude/skills/verify` (or `verify-<app>`), a relative symlink to that folder, because Claude Code reads only `.claude/skills/`.
- It has `SKILL.md` (launch, doctor, drive, evidence, cleanup, helpers) and `features/` (the feature map).
- It's written for an agent reading it cold, mid-task, who has never seen the app. Every command is real and every handle comes from this repo.

## Start

1. Find existing verify skills: `verify`, `verify-*`, or older `cooper-verify-*` under `.claude/skills/` or `.agents/skills/`, or any repo skill with launch and drive steps and a feature map. Maintain the existing skill in place. A name change in another repo requires the user's explicit migration scope; it is not part of ordinary maintenance. Name new skills `verify`, or `verify-<app>` in a repo with several apps.
2. Pick the playbook.
   - **Create.** The repo has none, or the user asks for one for another surface. `playbooks/create.md`.
   - **Maintain.** One exists and the user asks to check it, or a Cooper run found it wrong. `playbooks/maintain.md`. With several, ask which.
3. Put the playbook's steps on the todo list exactly as written. Steps you won't do stay on the list, marked `skip: <why>`.

## Rules

- Never edit product code here. When the app doesn't do what the map says, decide whether the map is wrong (fix it) or the app is broken (report it to the user, outside this change).
- Drive only instances this run started. Kill what you started, by PID or session, never by process name.
- Evidence survives cleanup. Check it's still at its named location after teardown.
- Subagents run on your own model and never drive the app; the main thread does all driving.
- Follow the repo's AGENTS.md for branches, commits, and PRs.
- Show replies per `../cooper/references/visuals.md`, with short text around them. Ask per **How to ask** in `../cooper/SKILL.md`.
