# Agent notes

## Cooper has two copies

Cooper lives in two places:

- `skills/cooper*` (and `skills/unslop`): the main copy, written for Capy only. `$personal-capy-sync` mirrors it into Dan's personal Capy Drive after a push to `main`.
- `amp/skills/`: the Amp copy, bundled into the Cooper Amp plugin (`amp/cooper-plugin/`) when it's published by hand; see `amp/README.md`.

When you change Cooper's general behavior (playbooks, rules, principles, checkpoints, what a PR contains), make the same change in both copies, in the same commit. Each copy keeps its own harness parts. Don't copy those across:

- Main copy: Capy's tools and nothing else. Subagents with `anthropic/` and `openai/` model ids (`skills/cooper/references/delegation.md`), `show_visual` and `make-a-page` (`skills/cooper/references/visuals.md`), `request_decision`, background `bash`, `pr_create`, `tools.pr.uploadAsset`, Capy review findings, `grills/` in Drive, and the Orchestrate playbook. Don't add branches for other harnesses. The one exception is `cooper-improve`'s Eval, which runs candidates in the `claude` and `codex` CLIs to keep them off the Drive copy.
- Amp copy: `cooper_subagent`, `cooper_checkpoint`, `creating-views` visual artifacts (Mermaid only in PR bodies), artifacts, Amp thread links, GitHub subscriptions, Amp secrets, archiving each subagent thread when it returns, and no Orchestrate playbook (Amp Spaces coordinate big jobs instead). The harness parts live in `amp/skills/cooper/references/delegation.md`, `amp/skills/cooper/references/visuals.md`, and the matching lines of `cooper/SKILL.md`, the playbooks, `cooper-grill`, `cooper-how`, `cooper-why`, and `cooper-no-comments`.

`cooper-improve` and `cooper-models` maintain this loadout and exist only in the main copy. See `amp/README.md` for the plugin itself.
