# Open PR

Turn finished work in this checkout into a ready-for-review PR and babysit it. Feature, Bug, Refactor, and Perf end here unless the user or task said not to open a PR. It also runs on request ("open the PR", "ship this", "put it up").

1. **Find the work.** Read `git status`, the branch's commits since its base, and any open PR for the branch (`gh pr view`), which this run updates instead of duplicating. The base is the user's target, the open PR's base, or the branch the work was cut from; ask when these disagree. Leave out changes that aren't this work, and say which.
2. **Review.** Run **Review** in the skill on the whole diff, unless it already ran in this thread on this diff. Work by the user or another session gets it too.
3. **Check.** Run the repo's fix and check commands (format, lint, types, tests, generated files) until clean.
4. **Commit.** Branch off the base first, or keep a branch the harness or brief named. Make small standalone commits in story order, with conventional commit titles unless the repo says otherwise, even when it squash-merges. When the diff mixes kinds of change, stack them bottom to top as separate layers, skipping empty ones: prep (renames, moves, deletions with no behavior change), generated (codegen, dependency bumps, migrations, shared types), the change (one layer per component, a risky piece alone), tests, docs. Each layer passes the checks and reads without the ones above. A decision doc (ADR, ARCHITECTURE) rides with the layer that carries it out. A fix of a few dozen lines with its test stays one PR.
5. **Open it** with the repo's PR skill if there is one, letting it own what it covers (tickets, titles, stack linking); otherwise `gh pr create`. Ready for review, never draft. Prefer several narrow PRs. Open dependent ones as a GitHub stack: `gh stack init <bottom> ... <top>` (`--base` when not the default branch) or `gh stack add <branch>`, then `gh stack submit --auto --open` (without `--open` it opens drafts), then write each title and body with `gh pr edit`, and confirm order with `gh stack view`.

   In T3, link every PR to the thread.
6. **Write the body** so a reviewer gets the change in under a minute, pictures first. Use these `##` headings in order, dropping empty ones. If the repo's PR skill has a body format, use it and fold these in.
   - **Why:** the user's goal, then the problem and approach, one to three sentences.
   - **Architecture:** a ```` ```mermaid ```` diagram of the part the PR modifies: services, stores, queues, and data flow for backend; routes, screens, components, and data hooks for frontend; both joined at the API for full-stack. Highlight changes with a `classDef` and a legend line. Check it parses: `npx -y @mermaid-js/mermaid-cli -i <file>.mmd -o /tmp/<file>.svg`.
   - **Proof:** the playbook's final check, posted, not described. Trimmed command output as text blocks. Screenshots and recordings only for frontend changes, uploaded with `gh`'s `--attach` (on `gh pr create`, `gh pr edit`, or `gh pr comment`) and referenced as `![<caption>](./<file>)`, captioned before next to after. Perf gets one before → after number, with runs, range, and limiter in the details or a linked artifact. List failures and checks you couldn't run.
   - **What changed:** one to three bullets, then the file map as a text tree, per **File maps** in `references/visuals.md`.
   - **Scope:** what it covers and leaves out.
   - **Tradeoffs:** only alternatives a reviewer would ask about.
   - **Decisions made here:** each choice the request or design didn't settle, with why. One touching a decided or reserved call names where the user approved it.
   - **Blast radius:** who or what it touches and why that's safe, including `cooper-blast-radius`'s safety fact.

   No SHAs, file-by-file lists, or walls of text. Run `unslop` on it.
7. **Babysit it.** Put `playbooks/babysit.md`'s Drive steps on the todo list and run them until the PR is merge-ready, with one AI review round. Skip this only when the user said not to ("don't babysit", "just open the PR").
8. **Verify.** Once Babysit reaches merge-ready, or right after opening when Babysit was skipped, start one read-only verifier per PR, all at once: a `delegate_task` child in its own worktree at the PR's head, using `gpt-6-astra` with `{reasoningEffort: xhigh}` on provider family `codex`, per [launch mechanics](../references/delegation.md). It's from a different model family than the author. It runs the repo's checks and the playbook's proof, edits nothing, and returns pass or fail with the commands and output. A verdict covers one head SHA. A failure goes back through Babysit; any new push needs a new verdict.
9. **Stop at merge-ready.** Merge only when the user says to, even if the repo's PR skill would merge; stop before that step. The one exception is a bug fix in a repo whose normal flow merges fixes once they're ready: follow that flow.

**Reply:** the owning worker's clickable thread link per **Review handoffs** in the skill (in review-ready updates too), the PR link and base, what Review found and changed, the verifier's verdict and head, and Babysit's status: PR state, what was fixed and dismissed, what needs the user. **Show:** the file map, and for a stack, the PRs bottom to top with their states and owning worker links.

**End-of-work reply:** the [required interactive recap](../references/visuals.md#required-end-of-work-recap) (`html_preview`, then `html_render`) first, then concise caveats and handoff links, including when this ends in a PR or babysit handoff.
