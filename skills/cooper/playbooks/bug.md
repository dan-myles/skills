# Bug

The fix is yours. Ship only lines that answer something you saw at runtime. Hunches are experiments and don't ship. When a test refutes an idea, undo the edits it led to.

1. See it fail yourself on the reported surface and show the failing output inline. Ask the user to reproduce only when nothing you have reaches that surface, and name the gap. If it won't fail on demand, build the trigger, narrow conditions, or add logging until it does.
2. List suspects, grounded by `cooper-how`, plus `cooper-why` on the broken code for a regression. Each round, run the check that rules out the most, using real logs, instrumentation, or a debugger, until you can show how the failure happens. Show the suspects as a tree, ruled-out ones struck through with their check. Follow `fix-root-causes`. Switch to `attack-the-premise` after two failed fixes on one assumption.
3. Plan the smallest fix that matches the cause. A change to the schema, infrastructure, a public interface, or another call that's the user's (see **When** in `../cooper-grill/SKILL.md`) is a **Checkpoint**: run `cooper-grill` first. If only the right behavior is unclear, pick what the code, tests, and docs point to and name it in the PR. Run `cooper-architect` when it crosses modules or designs a schema or an API, and `cooper-blast-radius` when it touches code other modules depend on, with its risks in the plan. For more than one file, show a file map of the plan per **File maps** in `references/visuals.md`.
4. When the bug is in business logic and a local test is cheap, write a regression test per `test-behavior-not-implementation` and the repo's conventions, watch it fail, and commit it. `/cooper` on a bug counts as asking for it. If it would be slow, need heavy setup, or has no clear shape, mark it `skip: <why>` and commit the step 1 repro script instead if there is one.
5. Build the fix yourself, prove it with the step 4 test or the repro, and commit it on top of the test.
6. Review per **Review** in the skill.
7. Verify on the final code: rerun the step 1 repro on the same surface and show the failure beside the pass as a **Proof gallery** per `references/visuals.md`. Unit tests alone don't show the bug is gone. Run the repo's checks. Any later code change, Babysit fixes included, reruns this check for what it touched before it's pushed.
8. Run `playbooks/open-pr.md`. Stop when it stops.

**Reply:** what went wrong, the cause and its evidence, the fix, how you checked it, the repro output before and after copied exactly, and the branch. **Show:** the failure path with where it broke, the repro before and after, and the file map of what changed.

**End-of-work reply:** the [required interactive recap](../references/visuals.md#required-end-of-work-recap) (in T3, `html_preview` then `html_render`; in Capy, `show_visual`) first, then short caveats and links, including when this ends in a PR or babysit handoff.
