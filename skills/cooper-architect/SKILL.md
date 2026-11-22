---
name: cooper-architect
disable-model-invocation: true
description: "Design a change before writing it. Two designers from different model families each sketch the types, signatures, and module map, a judge scores them, and Cooper merges the stronger sketch with the best of the weaker one into a rationale and a type sketch with empty bodies. Use when a change adds a service, module, or public interface, or moves ownership. Manual-only: `/cooper-architect change` in Claude Code, `$cooper-architect ...` in Codex. `cooper` runs it from Feature step 3."
---

# Architect

Sketch types, signatures, and module boundaries with empty bodies, twice on two model families, then merge and build against the result. Open a todo per step.

## 1. Ground

When `cooper` called this, use its step 1 `cooper-how` and `cooper-why` findings. Alone, follow `../cooper-how/SKILL.md` over the area, plus `../cooper-why/SKILL.md` when the design moves ownership or layering. Skip only for true greenfield work.

Write `/tmp/cooper-architect-<slug>/grounding.md` so it stands alone: the problem, the constraints, the repo rules that apply, and absolute paths to the code that matters.

## 2. Frame

Write a rubric of three to six criteria for a good design on this task, shown only to the judge. Give each designer a folder, `/tmp/cooper-architect-<slug>/a/` and `/b/`.

## 3. Sketch

Two designers at the same time. Designer A uses `claude-fable-5-2` with `{effort: xhigh}` on provider family `claudeAgent`. Designer B uses `gpt-6.1-sol` with `{reasoningEffort: xhigh}` on provider family `codex`. Start them per [launch mechanics](../cooper/references/delegation.md) with the task, the grounding path, their folder, and `references/designer-prompt.md`. Each writes a sketch and a `rationale.md` per `references/rationale-template.md`. The two must be different whole shapes.

If a designer fails, keep the other sketch and report the gap. A sketch you draft yourself doesn't replace it. Retry the declared model or get the user's explicit override before calling it done.

## 4. Judge and pick

Start one read-only judge using `claude-fable-5-2` with `{effort: high}` on provider family `claudeAgent`. Brief it with the task, the grounding path, the rubric, `references/design-red-flags.md`, and the two folders labeled X and Y, never by model. It returns a table of 1–5 scores per criterion for each with one line of why, the red flags in each, the base it would build on and why, and one or two things worth taking from the other.

Meanwhile, score both yourself, one criterion at a time, and check them against the red flags. Assume the next contributor is an agent that sees only the files it opened, copies the nearest example, and takes the shortest path that compiles. If you and the judge disagree, reread both rationales. Pick the base a future maintainer could extend most easily without breaking its rules, where a change that looks right from one file is right for the whole repo and a small public surface hides the most. On a tie, pick the smaller interface or cleaner boundary.

## 5. Merge

Fold in the one or two things worth taking from the other sketch by hand, so it reads as one design. If the sketches diverged wildly, tighten step 2 and sketch again instead of averaging.

Fill the rationale's **Synthesis decision**: the base and why, what came from the other sketch, what was rejected and why, the judge's verdict, and any dropout.

## 6. Hand back

Show the merged `rationale.md` and sketch per `../cooper/references/visuals.md`: a file map of the chosen shape (every file, where it lives, how they connect), its types, and both designs side by side with the judge's scores. Under `cooper`, it builds against the sketch, and a call that's the user's goes through `cooper-grill` as a **Checkpoint**. Alone, stop there.

Keep the rationale where the repo's rules say, else in the PR body. After approval, the sketch is the branch's first commit. Delete the working folder once the PR is open.

## Building against the sketch

The approved sketch is the contract. Fill the bodies and turn pseudocode into logic. Surface every deviation. If a function needs a parameter the sketch lacked, tell the user whether the sketch was wrong, a requirement was missed, or the code reaches too far.

## Scrapping it

When the build keeps fighting the sketch, throw it out instead of bolting on fixes. The sign is a pattern, not one case:

- the same kind of workaround in unrelated places
- several unrelated edge cases that each need a special branch
- types that only compile with `any`, casts, or always-set optional fields
- reaching for a lock when the sketch said the state wasn't shared
- callers needing the abstraction's internal rules
- two or more separate deviations of the same shape

When you scrap it:

1. Run `cooper-how` over what's built.
2. Redesign as if the new constraints were known on day one, starting smaller than the old sketch.
3. Go back to step 2, and tell the user the approved design changed.
