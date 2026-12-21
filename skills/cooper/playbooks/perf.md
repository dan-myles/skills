# Perf

The numbers are yours. Tie every change to a measurement, never to reading code. Vet every number, the baseline included, with `references/benchmark-checklist.md` before you plan from it or report it. Behavior doesn't change. A change users can see is a Feature.

Pick one mode, say which, and put only its steps on the todo list.

- **Fix.** One slow thing to make fast enough. The default.
- **Climb.** Push one metric toward a target over many tries ("get p95 under 200 ms", "keep going").

## Fix

1. Reproduce on the surface where the user sees it. Capture and vet a profile or trace as the baseline. Show where the time or memory goes as flame-style bars.
2. Map the hot path to source with `cooper-how`. Try fixes cheapest first and stop at the first that meets the target:
   1. Don't do it. Drop work whose result nothing uses.
   2. Do it once.
   3. Do less of it.
   4. Do it later.
   5. Do it where nobody waits on it.
   6. Do it concurrently.
   7. Do it cheaper.
3. Plan from the profile. A change to the schema, infrastructure, a public interface, or another call that's the user's (see **When** in `../cooper-grill/SKILL.md`) is a **Checkpoint**: run `cooper-grill` first. Run `cooper-architect` when it crosses modules or designs a schema or an API. Commit a harness worth keeping first.
4. Build it yourself, one measured attempt at a time. Commit what moves the number. Revert what doesn't.
5. Review per **Review** in the skill.
6. Verify on the final code: same harness and case, baseline against final, plus the repo's checks. Report an inconclusive or wrong-surface result as such, not as a win. Any later code change, Babysit fixes included, reruns this check for what it touched before it's pushed.
7. Run `playbooks/open-pr.md`. Stop when it stops.

**Reply:** the verdict, baseline and after with units, run count, range, the limiter, the fix, the artifact path, and the branch. **Show:** a before-and-after chart with units, range, and the limiter, and the file map of what changed.

## Climb

One change, one measurement, keep or revert. Never stack untested changes.

1. Run `cooper-how` over the target. Name what moves the number (data size, history, concurrency, state) and pick a case that reproduces the complaint. If none does, fix the repro first. Set one metric, its better direction, and a stop rule pairing a target with a minimum number of tries ("50% faster, after at least 10 tries"). Use the user's numbers or propose them, show them, and keep going.
2. Build, prove, and freeze the harness per `build-the-lever`. The target case must separate from easier workloads. Vet it with the checklist. It prints its error count, a count of work done, and the metric as a median of enough runs to clear the noise. Record the baseline and a green run of the regression gate.
3. Keep `decision.tsv` in a scratch folder outside the repo, one row per try: id, hypothesis, change, before, after, delta, tests, verdict, note. Read it before each try.
4. Give each hypothesis a mechanism from step 1, not "try memoizing something". Order them by the list in Fix step 2.
5. Loop, one hypothesis per try:
   - Change, measure with the frozen harness, run the gate.
   - Keep it only if the metric moves past the noise and the gate stays green. Otherwise revert fully.
   - Commit each kept change alone, staging only its files. Log the row either way.
6. After several rejects in a row, switch category, combine near-misses, reread the source, or go bolder. Revert a win that breaks behavior. Keep a simplification that holds the number.
7. Stop when the rule is met or the remaining ideas aren't worth their cost. Don't loosen the rule or quit with cheap ideas untried. If stuck, say so.
8. Review per **Review** in the skill.
9. Verify on the final branch: frozen harness against baseline, the gate, and the repo's checks. Any later code change, Babysit fixes included, reruns this check for what it touched before it's pushed.
10. Keep commits in landing order and run `playbooks/open-pr.md`. Stop when it stops.

**Reply:** metric and target, baseline to final with percent change, tries kept and reverted, each kept change in one line, the `decision.tsv` path, and your next idea. **Show:** the metric across tries against the target, kept and reverted marked.

**End-of-work reply:** the [required interactive recap](../references/visuals.md#required-end-of-work-recap) (in T3, `html_preview` then `html_render`; in Capy, `show_visual`) first, then short caveats and links, including when this ends in a PR or babysit handoff.
