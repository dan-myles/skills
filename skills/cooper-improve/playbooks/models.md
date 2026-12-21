# Models

Find subagents that would do better on a different model. Recommend only, as `$cooper-models <change>` commands. Never edit skill source or user settings here.

1. Find transcripts as in Reflect step 1, for the session Reflect is reading or the ones the user names.
2. List every subagent that ran: its job, its actual model and effort with the launching skill path, and its output, from `tools.subagent.list` and `tools.subagent.get`.
3. Look for a model wrong for its job:
   - **Fell short.** Its work was redone or corrected, it missed something plain that someone else caught, or it was shallow or off-brief.
   - **Added nothing.** It raised nothing the rest of its panel didn't, or the panel agreed on a change the user then contested.
   - **Overkill.** A top model at max effort where less would have done the same, or a run long enough to hold up the step.
   - **Substituted.** A declared selection couldn't run, needed a user override, or was refused at launch.
   - **Cooper itself.** The main thread struggled in a way a stronger model would fix.
4. A weak result from a vague brief, missing context, or a wrong skill step is a Reflect lesson, not a model change.
5. For each recommendation give the subagent, the evidence with transcript lines, a ready-to-run `$cooper-models <change>`, and how strong the evidence is. One session is weak evidence. For Cooper itself, recommend a model for the Cooper thread in the model picker instead, since launch declarations don't change the current thread.

**Reply:** **Models.** One line per recommendation, strongest evidence first, or "no model changes".
