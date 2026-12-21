# Agent notes

## Cooper has two copies

Cooper lives in two places:

- `skills/cooper*` (and `skills/unslop`): the loadout copy, for T3, Claude Code, Codex, and Capy. Loadout syncs it to Dan's machines; `$personal-capy-sync` mirrors it into his personal Capy Drive after a push to `main`.
- `amp/skills/`: the Amp copy, bundled into the Cooper Amp plugin (`amp/cooper-plugin/`) when it's published by hand; see `amp/README.md`.

When you change Cooper's general behavior (playbooks, rules, principles, checkpoints, what a PR contains), make the same change in both copies, in the same commit. Each copy keeps its own harness parts. Don't copy those across:

- Loadout copy: T3 tools, `delegate_task`, `AskUserQuestion`, `html_preview` and `html_render` pages, T3 thread links, `~/.cooper/grills/`, and the Orchestrate playbook (T3 worktree threads, `delegate_task` verifiers). Its Capy parts sit beside the T3 ones as "in Capy" clauses, never a separate copy: **In Capy** in `skills/cooper/references/delegation.md` (subagents, `anthropic/` and `openai/` model ids, machines), **Building it in Capy** in `skills/cooper/references/visuals.md` (`show_visual`, `make-a-page`), `request_decision` for questions, background `bash` instead of tmux, `pr_create`, `tools.pr.uploadAsset`, Capy review findings, and Drive `grills/`. Every playbook step keeps working in both.
- Amp copy: `cooper_subagent`, `cooper_checkpoint`, `creating-views` visual artifacts (Mermaid only in PR bodies), artifacts, Amp thread links, GitHub subscriptions, Amp secrets, archiving each subagent thread when it returns, and no Orchestrate playbook (Amp Spaces coordinate big jobs instead). The harness parts live in `amp/skills/cooper/references/delegation.md`, `amp/skills/cooper/references/visuals.md`, and the matching lines of `cooper/SKILL.md`, the playbooks, `cooper-grill`, `cooper-how`, `cooper-why`, and `cooper-no-comments`.

`cooper-improve` and `cooper-models` maintain this loadout and exist only in the loadout copy. See `amp/README.md` for the plugin itself.
