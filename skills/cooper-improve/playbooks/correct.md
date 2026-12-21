# Correct

Change a repo so its agents can't repeat the same mistakes. Assume each agent sees only the files it opened, copies the nearest example, and takes the shortest path that compiles. Work on a branch in the target repo and follow its AGENTS.md.

1. **Collect mistakes** from recent commits and reverts, PR review comments (`gh pr view <n> --comments`), AGENTS.md and CLAUDE.md rule tables, workaround comments, this repo's own agent sessions (Claude Code's `~/.claude/projects/<slug>/`, Codex sessions whose `cwd` is this repo, Capy threads on this repo via `tools.thread.list`), and Reflect Backlog rows the user passes in.
2. **Group them into classes.** A class needs at least two cited instances.
3. **Pick the highest level that works** for each class, per `../cooper-principle-encode-lessons-in-structure/SKILL.md`.
   1. **Architecture removes it.** One owner per piece of state, one supported way per task, internals hidden so the wrong import fails, one source of truth instead of hand-synced lists, old ways and dead code deleted.
   2. **Types make the bad state unwritable**, per `../cooper-principle-type-system-discipline/SKILL.md`.
   3. **A lint or CI check fails**, with an error naming what to use instead. When the pattern is already common, fail only on new occurrences.
   4. **A test catches it**, per `../cooper-principle-test-behavior-not-implementation/SKILL.md`. Fix or delete tests that pass when their behavior breaks or fail when only internals change.
   5. **Docs or agent rules**, only for judgment calls.
4. **Checkpoint:** show every class, most frequent first, with its evidence, the level picked, and why a higher one didn't work. Wait for the user's picks.
5. **Fix** the picked classes, most frequent first, one commit each.
6. **Prove each check.** On a scratch branch, reapply a real past mistake and show the check failing with its message, then passing on the fixed code. It runs from the same command locally and in CI. An exception sits on the offending line with a reason, an expiry date, and who approved it.
7. **Update the rule table** in AGENTS.md: each rule next to what enforces it (type, lint rule, test, or "judgment"). Drop rules whose mistake can no longer happen.
8. **Open the PR** per `../cooper/playbooks/open-pr.md` and stop at merge-ready.

Afterward, when the user corrects an agent in this repo, fix it and add the rule. A rule already in the table with nothing enforcing it is a repeat: enforce it at the highest level that works, in the same change.

**Reply:** each class with its evidence, the level picked and why a higher one didn't work, the proof each check fails on a past mistake, the rule table changes, the PR link, and the classes left for later. **Show:** the classes by frequency, each with its level and proof.
