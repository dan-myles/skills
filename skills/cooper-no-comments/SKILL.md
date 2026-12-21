---
name: cooper-no-comments
disable-model-invocation: true
description: "Strip comments from a diff before review. Starts Comment Sicko, a fresh reviewer that wants every comment dead, then deletes what it condemns, fixes the code its flags blame, and turns claimed constraints into types, tests, or lint. Manual-only: `/cooper-no-comments [diff, PR, or files]` in Claude Code, `$cooper-no-comments ...` in Codex and Capy. `cooper` runs it at Review."
---

# No comments

Enforces Cooper's rule that comments say why. A reviewer who didn't write the comments judges them; you delete what fails and fix the code that needed them.

## Scope

The files or diff the caller names, else the current branch's diff against its base (default `main`) including uncommitted changes. Never reach outside it.

## Steps

1. **Start the Sicko.** One read-only subagent using `claude-opus-5-6` with `{effort: high}` on provider family `claudeAgent`, started per [launch mechanics](../cooper/references/delegation.md). Its task is `references/comment-sicko.md` in full, plus the repo's absolute path and the scope as a file list or diff command. Don't add rules or soften its own.
2. **Check the report.** Its verdicts stand unless they break its own rules. Reject entries outside the scope or with `file:line`s that don't match, kills of comments that clearly fit the leash (license header, public API doc, proven vendor quirk), `MUST KILL` reasons that misstate the code, and flags blaming deliberate code the user approved.

   A `MUST KILL` on a surprise in our own code stays, comment dead. A keep stands only with proof it's about something we can't change. Add in-scope suppressions it missed; one hiding a correctness or safety rule is a `MUST KILL`. Before accepting a thin keep or kill on an `IMPORTANT` or `do not remove`, run `cooper-how` or `cooper-why` (`../cooper-how/SKILL.md`, `../cooper-why/SKILL.md`) on its symbol. Still unclear, the comment goes.

   If the report is wrong in a way that matters, rerun once with the failure named. If that's wrong too, use what holds and report the rest as open.
3. **Delete** every accepted kill. Leave the keeps.
4. **Fix what the flags blame.** Trivial fixes go straight in (delete a dead path, drop a parameter, call the real API). When a fix needs a new shape, run `cooper-architect` once for all accepted flags, then build its sketch. Fix the cause and remove the workaround; never add a guard that hides the symptom (`fix-root-causes`). If the real fix is out of scope, land the smallest in-scope fix and report the rest as open.
5. **Encode constraints.** Encode each real claimed constraint the cheapest in-scope way (type, runtime check, test, lint rule), then delete the comment. Don't ask. If it needs out-of-scope work, delete the comment anyway and report the constraint as open with a sketch. Keeps about things we can't change stay.
6. **Check.** Run the repo's format, lint, type, and test commands.
7. **Report** in one short block: comments deleted, keeps with reasons, `MUST KILL` fixes, constraints encoded and how, reruns and rejected verdicts, anything open. In T3 or Capy, show it per `../cooper/references/visuals.md`: a file map with each file's kill count, and a before/after of the biggest fix.

## Without subagents

Play the Sicko yourself from `references/comment-sicko.md` before step 2, as harshly as it would, reading the diff cold.
