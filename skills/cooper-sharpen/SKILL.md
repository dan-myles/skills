---
name: cooper-sharpen
description: "Rewrite a prompt so it asks for a deeper version of the task, not a bigger one, before you send it to Cooper. Returns only the rewritten prompt and doesn't do the task. Manual-only: `/cooper-sharpen prompt` in Claude Code, `$cooper-sharpen prompt` in Codex and Capy."
disable-model-invocation: true
---

I want a deeper version of this task, not a bigger one. Before rewriting it:

1. Say what the best professional in this field would do here that I'm not asking for.
2. Name the rawest material they'd start from, not something already summarized for me.
3. Name the specific methods and tools they'd use.
4. Say what, other than you or me, would show the result is right.

Then rewrite my prompt to ask for exactly that, and hand back the rewrite. Don't do the task. Have the rewritten prompt ask the agent to prototype any choice an experiment can settle and recommend an option from what it observed. Leave product or taste choices no experiment can settle for me to make.
