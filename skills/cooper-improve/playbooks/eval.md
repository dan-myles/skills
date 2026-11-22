# Eval

Test whether a skill change changes what an agent does, before keeping it.

## Blinding

- No folder, file, or prompt a candidate sees says eval, test, judge, experiment, rubric, score, compare, benchmark, candidate, or variant. Names look like a user picked them.
- The prompt reads like a real request. Never ask candidates which skills or rules they followed, and never tell them other candidates exist.
- The judge sees outputs under neutral labels (A, B, C…), never model names or which side is old or new. One judge scores every output in one pass, on one scale.

## Steps

1. **Frame.** Name the change as an old-against-new diff, what success looks like, and a rubric of three to six concrete criteria for the judge only. Say how many agent runs this will take.
2. **Build sandboxes.** One temp folder per candidate, holding a small project the task fits. Install the skill where the harness loads project skills: `.claude/skills/<name>/` for Claude Code, `.agents/skills/<name>/` for Codex. Half get the old version, half the new.
3. **Write one prompt** the way the user would type it, such as `/cooper <task>`.
4. **Run the candidates** in parallel, headless, inside each sandbox, using `claude-opus-5-5` with `{effort: high}` on provider family `claudeAgent` and `gpt-6.1-sol` with `{reasoningEffort: high}` on provider family `codex`, per the headless commands in [launch mechanics](../../cooper/references/delegation.md). Keep these covering the models Cooper runs when upgrading them. Allow edits inside the sandbox. At least two per side.
5. **Judge.** One judge using `gpt-6.1-sol` with `{reasoningEffort: high}` on provider family `codex` gets the rubric and the labeled outputs.
6. **Check what each candidate read** in its transcript (for Claude Code, `~/.claude/projects/<sandbox slug>/`). A user-level copy can shadow the sandbox's. Rerun any run that loaded the wrong version.
7. **Read every output yourself.** Where you disagree with the judge, say whether the rubric was unclear or the judge biased.
8. **Delete the sandboxes.**

**Reply:** the change, the rubric, notes on each candidate, the judge's verdict, your own read, and whether to keep the change. **Show:** the candidates scored against the rubric, old and new side by side.
