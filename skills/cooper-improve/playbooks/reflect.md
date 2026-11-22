# Reflect

Turn one session into approved edits.

1. Find the transcript: the current session unless the user names another.
   - **Claude Code.** `~/.claude/projects/<slug>/<session-id>.jsonl`, where the slug is the working directory's absolute path with every `/` and `.` turned into `-`. Subagent transcripts sit in `<session-id>/subagents/`.
   - **Codex.** `~/.codex/sessions/<yyyy>/<mm>/<dd>/rollout-*.jsonl`. The first line's `payload.cwd` names the working directory.
   - Confirm the first user message is the session's opening request.
   - If the current session has no work yet, take the newest earlier transcript for this directory and name it at the top of the reply.
   - If nothing matches, write a digest: the task, what was done, every user correction, and what went wrong.
2. If the session was trivial or ran without friction, say so and stop.
3. List the skills it used: `Skill` calls, slash commands, reads of `SKILL.md` or `playbooks/*.md`, and `$cooper` mentions.
4. Run three reviewers in parallel per [launch mechanics](../../cooper/references/delegation.md), each given its prompt verbatim with the transcript path (or digest) and skills list filled in:

   | Lens | Model | Prompt |
   |---|---|---|
   | Judgment | `claude-opus-5-5` with `{effort: high}` on provider family `claudeAgent` | `references/judgment-reviewer.md` |
   | Tooling | `claude-sonnet-5-5` with `{effort: medium}` on provider family `claudeAgent` | `references/tooling-reviewer.md` |
   | Divergent | `gpt-6.1-sol` with `{reasoningEffort: high}` on provider family `codex`, deliberately the other family | `references/divergent-reviewer.md` |

5. Synthesize. One subagent using `claude-opus-5-5` with `{effort: high}` on provider family `claudeAgent` gets `references/synthesizer.md` with all three outputs in full.
6. Read each Accepted row's target before keeping it. Move rows a mechanism would enforce better to Backlog, and rows about one codebase to its AGENTS.md.
7. **Checkpoint:** show the full Accepted, Rejected, and Backlog lists and wait for the user's picks.
8. Apply the picked rows per **Editing a skill**, committing and pushing each in the skills repo. Leave AGENTS.md edits in that repo's working tree unless the user asks for a PR. Offer Eval before committing a behavior change you can't judge by reading.
9. Run `playbooks/models.md` on this session.

**Reply:** no preamble, per `../cooper/references/visuals.md`, one line per item:

- **Applied.** Skill path, what changed, and the commit.
- **Repo notes.** AGENTS.md edits left in the working tree.
- **Backlog.** A mechanism in a repo is written as a ready-to-run `/cooper-improve correct <class>`.
- **Dropped.** With the reason.
- **Models.** From step 9, or "no model changes".
