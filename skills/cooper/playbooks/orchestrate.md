# Orchestrate

You run the program, never the code. Use it for work too big for one thread: many units, many PRs. If one Cooper could finish it, use the matching playbook instead.

Keep no store. State is what T3 (or Capy) and GitHub show now: your worker threads, their replies, their PRs. In Capy, workers are subagents per **In Capy** in `../references/delegation.md`, and the T3 tool names below map as noted. No scripts, no polling loops, no relaying status between workers.

## Topology

- **This thread coordinates.** It frames, writes kickoffs, reads results, and decides. It never edits product code; conflict fixes and restacks are units too.
- **One worker per unit**, started with `t3_thread_launch`: a plain PR-style title with no prefix, `modelSelection` `claude-opus-5-5` with `{effort: high}` on provider family `claudeAgent`, `workspaceStrategy: {type: "worktree", baseRef: <base>, branch: <unit branch>, startFromOrigin: false}`, and the kickoff as `message`. In Capy: a subagent on `anthropic/claude-opus-5-5` with `reasoning_mode: "high"`, `machine: "fresh"` (or `"device"` on a paired device), the unit branch in `repos`, and the kickoff as `prompt`. It runs Cooper's matching playbook to a merge-ready PR and is the only one who pushes, rebases, or retargets its branch.
- **One verifier per PR**, not its author: a `delegate_task` child using `gpt-6.3-astra` with `{reasoningEffort: xhigh}` on provider family `codex`, per [launch mechanics](../references/delegation.md). It runs the checks and edits nothing.
- **Two levels only**, and at most four workers in flight. Start the next as each finishes.

## The kickoff

The worker sees nothing else, so include:

- `/cooper <the goal, one sentence a stranger could act on>`
- the playbook, the paths it may and may not write, its branch and base
- the user's decisions it must keep, word for word, and each upstream report it depends on, in full
- **the evidence that proves it's done:** a command and its expected output, a verify-skill recipe, or an artifact. If you can't name it, the unit isn't scoped yet.
- what it must not do: merge, touch another unit's branch, fix things outside its paths
- how to report: "When your PR is merge-ready, or you're blocked on a decision, send your full report to thread `<this thread's id>` with `t3_thread_send`, `mode: "auto"`. Include the PR link, head SHA, what you ran and its output, and each decision the kickoff didn't make." In Capy, write instead: "When your PR is merge-ready, or you're blocked on a decision, end with your full report as your final reply," followed by the same list, since a subagent's final reply reaches this thread on its own.

## Steps

1. **Frame.** Write a countable done condition, the units, and their dependency order. A contested split goes through `cooper-architect` first. A call that's the user's is a **Checkpoint**: grill it before anything launches. Show the plan per `references/visuals.md` and keep going.
2. **Start with one unit** and take it to a verified, merge-ready PR before fanning out.
3. **Fan out** up to the cap, refilling as workers report.
4. **On every report:** check the PR with `gh pr view` and `gh pr checks`, then start its verifier at the current head. Send back work that drifted past scope; park the rest as follow-ups. A departure from the user's decisions holds the unit as a **Checkpoint** with your pick.
5. **Land in order**, lowest unmerged PR first. The user merges.
6. **Close.** Every unit ends merge-ready, merged, replaced, or dropped with a reason. Settle each worker whose PR merged or closed with `t3_thread_organize` `settle`, passing its `threadId` (in Capy, `tools.subagent.stop`). Keep workers open on merge-ready PRs.

## Supervision

- Read the diff or artifact, not just the report. Green CI isn't a verdict, and a verdict covers one head SHA.
- Judge a stalled worker by its pushes and PR activity. Never message a worker to check on it. Retry by cause: smaller scope after a context limit, the same kickoff after a dropped connection, a fresh worker after a tool error. After two retries, drop the unit and replan.
- Check a late worker against the PR's current state; hand unique findings to a fresh worker.
- After a restart or summary, rebuild from `t3_thread_read` on this thread (in Capy, `tools.subagent.list`), each worker's latest reply, and `gh pr list`.

## What reaches the user

Only a call that's theirs, an irreversible action, a product question no experiment settles, or a dead end that survived a replan. Never mechanics, retries, flakes, review triage, or "should I keep going".

**Reply:** the done condition and the count against it, each PR's live state and verdict with its link and its worker's thread link, what was dropped and why, and the decisions waiting on the user. **Show:** units by state, and the stack bottom to top with verdicts.
