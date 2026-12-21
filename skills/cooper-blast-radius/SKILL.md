---
name: cooper-blast-radius
disable-model-invocation: true
description: "Find what a change could break outside its own diff, name the one fact it's safe because of, and prove that fact by running the real code. Use for 'what could this break', 'blast radius of X', or a small diff that reaches far: shared code, a data shape, a dependency bump, a deletion. Manual-only: `/cooper-blast-radius [diff, PR, or files]` in Claude Code, `$cooper-blast-radius ...` in Codex and Capy. `cooper` runs it at Review and before a bug fix that touches shared code."
---

# Blast radius

Find what a change breaks outside its diff, the breakage grep can't show. Listing callers isn't the job. (`cooper-how` says what code does, `cooper-why` why it's shaped that way.)

## Prove, don't argue

Name the one or two facts the change's safety rests on and prove them by running code. Take each as far down this ladder as is cheap, and say where it stopped:

1. **Said so.** Worth nothing alone.
2. **Pointed at it.** A real `file:line`, here or in the library's source.
3. **Walked it.** Followed the failure step by step and showed it can't get there.
4. **Ran it.** A script or test calling the real code that fails loudly if the fact is false. The usual target.
5. **Reproduced it.** In the running app, through the repo's verify skill when it has one.

## Steps

1. **Read the change,** including behavior the diff doesn't spell out. When the risk depends on why the old code was shaped that way, read its commits and PRs per `../cooper-why/SKILL.md`.
2. **Name the one fact** most risks clear on, like "this call only drops cache entries nothing holds anymore". Spend the time here, not on a list of maybes.
3. **Look where grep stops.**
   - The library's source at the pinned version, plus any local patch.
   - When things run: microtasks, effects, teardown and unmount, retries, startup order.
   - What a symbol search misses: JSON an API returns, a DB column, a wire format, another language reading the same bytes, config keys, a feature flag, code three hops downstream.
4. **Weigh each risk** with real odds and cost and a real `file:line`. Keep the ones that hold; list cleared ones separately. A search that found nothing is an answer; say what you searched. Never invent a caller or an API.
5. **Prove the fact** with a script or test in `/tmp/cooper-blast-radius-<slug>/`. Run it and paste the output. If the fact is false, that's the headline.

**Reply:** no preamble. Show it per `../cooper/references/visuals.md`: a file map with the change at the center, every file it reaches, each risk on its path, and the safety fact with its rung.

- **What it does.** Including the part that isn't obvious.
- **Safe because.** The fact, its rung, and the proof output, or "unproven".
- **Risks.** How each breaks, `file:line`, odds and cost, how to check. Paste proof for the ones that matter.
- **Cleared.** What you checked, and why it's fine.
- **Before merging.** The cheapest test or repro that would catch the real bug, with your script. Suggest keeping it as a regression test when it would be one.

Run `unslop` on the reply, and keep anything private out of a PR.
