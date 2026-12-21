# Reflect

Turn one session into approved edits. Do it yourself, with no subagents.

1. Find the transcript: the current session unless the user names another.
   - **Claude Code.** `~/.claude/projects/<slug>/<session-id>.jsonl`, where the slug is the working directory's absolute path with every `/` and `.` turned into `-`. Subagent transcripts sit in `<session-id>/subagents/`.
   - **Codex.** `~/.codex/sessions/<yyyy>/<mm>/<dd>/rollout-*.jsonl`. The first line's `payload.cwd` names the working directory.
   - **Capy.** `tools.thread.get` with `transcript` on the thread code; its subagents via `tools.subagent.list` and `tools.subagent.get`.
   - Confirm the first user message is the session's opening request.
   - If the current session has no work yet, take the newest earlier transcript for this directory and name it at the top of the reply.
   - If nothing matches, write a digest: the task, what was done, every user correction, and what went wrong.
2. If the session was trivial or ran without friction, say so and stop.
3. Read the whole transcript. Look for corrections the user gave, commands and quirks the agent had to discover, context the user supplied that the agent could have fetched, checks skipped or never run on the real thing, and skills that should have fired. List the skills the session used: `Skill` calls, slash commands, reads of `SKILL.md` or `playbooks/*.md`, and `$cooper` mentions.
4. Keep a finding only if it will still hold in six months, would change what a future agent does, and routes to a skill the session used or to a repo's AGENTS.md. Read the target first and drop what it already says clearly. Drop one-offs and details that drift, such as SHAs, versions, and counts. A skill that should have fired gets its description tuned. What a lint, script, or check could enforce goes to Backlog, not into prose.
5. **Checkpoint:** show Accepted (problem, proposal, target), Rejected (reason), and Backlog, and wait for the user's picks.
6. Apply the picked rows per **Editing a skill**, committing and pushing each in the skills repo. Leave AGENTS.md edits in that repo's working tree unless the user asks for a PR. Offer Eval before committing a behavior change you can't judge by reading.
7. Run `playbooks/models.md` on this session.

**Reply:** no preamble, per `../cooper/references/visuals.md`, one line per item:

- **Applied.** Skill path, what changed, and the commit.
- **Repo notes.** AGENTS.md edits left in the working tree.
- **Backlog.** A mechanism in a repo is written as a ready-to-run `/cooper-improve correct <class>`.
- **Dropped.** With the reason.
- **Models.** From step 7, or "no model changes".
