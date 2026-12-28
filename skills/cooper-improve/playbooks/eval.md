# Eval

Test whether a skill change changes what an agent does, before keeping it. Size the eval to the change: a mechanical fix (a typo, a broken path, a rename) skips it, and the rest use only the controls that could change the keep-or-drop call.

## Blinding

- No folder, file, or prompt a candidate sees says eval, test, judge, experiment, rubric, score, compare, benchmark, candidate, or variant. Names look like a user picked them.
- The prompt reads like a real request. Never ask candidates which skills or rules they followed, and never tell them other candidates exist.
- The judge sees outputs under neutral labels (A, B, C…), never model names or which side is old or new. One judge scores every output in one pass, on one scale. Judging pairs, run it twice with A and B swapped and count a flipped pick as a tie, then check whether the winners are just longer.

## Steps

1. **Frame and fix it in advance.** Before any run, write down the change as an old-against-new diff, the tasks, the checks, what gets a run thrown out, and the margin the new version must win by to be kept. Then don't move them. The old version runs as the control on the same tasks and models. Add a negative-control task, one the change shouldn't touch, when the edit could fire where it doesn't belong or bloat unrelated work. For a change with several parts, also run versions with one part removed, so a clause that does nothing doesn't ride along. Write deterministic checks first (a file exists, a command passes, a step ran); add a rubric of three to six criteria only for what a judge has to score, and show both to no candidate. Say how many agent runs this will take.
2. **Build sandboxes.** One temp folder per run, holding a small project the task fits. Candidates run in the provider CLIs, not as Capy subagents, which would load the Drive copy of the skill. Install the skill where each CLI loads project skills: `.claude/skills/<name>/` for `claude`, `.agents/skills/<name>/` for `codex`. Each gets either the old or the new version.
3. **Write the prompts** the way the user would type them, such as `/cooper <task>` for `claude` and `$cooper <task>` for `codex`. Run the old version once first: if it already aces the task, or fails it outright, the task can't show a difference, so pick another.
4. **Run the candidates** in parallel, headless, inside each sandbox, using `anthropic/claude-opus-5-6` with `reasoning_mode: "high"` and `openai/gpt-6.3-astra` with `reasoning_mode: "high"`, through the commands below. A CLI that's missing or not signed in is a gate: say so and stop. Keep these covering the models Cooper runs when upgrading them. Allow edits inside the sandbox. At least two runs per version, task, and model; report the spread, and call a gap inside it inconclusive.
5. **Grade.** Run the deterministic checks first. When they settle it, skip the judge. Otherwise one judge subagent using `openai/gpt-6.3-astra` with `reasoning_mode: "high"` gets the rubric and the labeled outputs.
6. **Check what each candidate read** in its transcript (`~/.claude/projects/<sandbox slug>/` for `claude`, `~/.codex/sessions/` for `codex`), never its own report. The new version's runs must have opened the changed skill, and no run may have read another sandbox, git history, or another run's output. A user-level copy can shadow the sandbox's; rerun any run that loaded the wrong version. When runs drop out or ignore the skill, report totals over every run started before any filtered count.
7. **Read every output yourself.** Where you disagree with the judge, say whether the rubric was unclear or the judge biased. When the output is prose or a judgment the user reads, show them blinded old-and-new pairs to judge themselves.
8. **Delete the sandboxes.**

## Candidate commands

Run each from its sandbox with the prompt in a file outside it. `<model>` is the declared `model_id` without its `anthropic/` or `openai/` prefix, and `<effort>` is its `reasoning_mode`.

- `claude -p --model <model> --effort <effort> --permission-mode acceptEdits < <prompt.md> > <out.md>`
- `codex exec -m <model> -c model_reasoning_effort=<effort> -s workspace-write -C <sandbox> -o <out.md> - < <prompt.md>`

**Reply:** the change, what was fixed in advance, the checks and rubric, notes on each candidate, the judge's verdict if one ran, the blinded pairs when prose matters, your own read, and whether to keep, trim, or drop the change. **Show:** the candidates scored against the checks and rubric, old and new side by side.
