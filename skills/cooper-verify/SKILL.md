---
name: cooper-verify
disable-model-invocation: true
description: "Write or maintain a repo's own verification skill, named `verify`: how to launch the real app, drive it the way a user does, capture evidence, and clean up, plus a feature map with one recipe per user-facing feature. Create builds it from the codebase and proves it once. Maintain checks every feature against source and drives each one live, then fixes drift in one PR. Manual-only: `/cooper-verify [create|maintain]` in Claude Code, `$cooper-verify ...` in Codex and Capy. `cooper` offers it when a repo has none."
---

# Verify

Each repo keeps its own scripted proof of behavior on the surface a user touches, as a skill named `verify`. This skill writes it and keeps it true.

## Where the verify skill lives

- `.agents/skills/verify/`, committed in the repo. A repo with several apps that launch differently gets one `verify-<app>` per app, `<app>` being its short name.
- `.claude/skills/verify` (or `verify-<app>`), a relative symlink to that folder, because Claude Code reads only `.claude/skills/`.
- It holds `SKILL.md` (launch, doctor, drive, evidence, cleanup, helpers) and `features/` (the feature map), written for an agent who has never seen the app, with real commands and this repo's handles.

## Start

1. Find existing verify skills: `verify`, `verify-*`, or older `cooper-verify-*` under `.claude/skills/` or `.agents/skills/`, or any repo skill with launch and drive steps and a feature map. Maintain an existing one in place; renaming it needs the user's explicit migration scope.
2. Pick the playbook. **Create** (`playbooks/create.md`) when the repo has none or the user wants one for another surface. **Maintain** (`playbooks/maintain.md`) when one exists and the user asks to check it, or a Cooper run found it wrong. With several, ask which.
3. Put the playbook's steps on the todo list exactly as written. Steps you won't do stay, marked `skip: <why>`.

## Rules

- Never edit product code here. When the app doesn't match the map, fix the map or report the broken app to the user, outside this change.
- Drive only instances this run started. Kill them by PID or session, never by process name.
- Evidence survives cleanup. Check it's still at its named location after teardown.
- Subagents run on the model their step names and never drive the app.
- Follow the repo's AGENTS.md for branches, commits, and PRs.
- Show replies per `../cooper/references/visuals.md`, with short text around them. Ask per **How to ask** in `../cooper/SKILL.md`.
