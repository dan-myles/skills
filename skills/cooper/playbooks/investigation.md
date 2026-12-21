# Investigation

The answer is yours. Change nothing: no edits, commits, or PRs. If the code needs to change, say so and stop. The user picks Bug, Perf, or Feature next.

**The answer is a page.** In T3, lead with a rendered HTML page per `references/visuals.md` (`html_preview`, then `html_render`), then a few lines of text. In Capy, attach the page per **Building it in Capy** in `references/visuals.md`, with the flow inline through `show_visual`. Elsewhere, use Mermaid and tables in the reply. A text-only answer fails. Pick from:

- the flow as a Mermaid diagram, `file:line` on every node, with a step-through the user clicks one step at a time
- a file map of the area
- the key ideas as small cards, each with the code that shows it
- for "why", a timeline of decisions with evidence and confidence
- for a choice, comparison cards with your pick marked
- real evidence inline: code, command output, screenshots

Pick one mode, say which, and put only its steps on the todo list.

- **Explain.** The default: how it works, why it's built that way, which option is better.
- **Diagnose.** A running app leaks, spins, hangs, glitches, or runs slow, or the user hands you a capture (CPU profile, trace, heap snapshot, spindump), and they want the cause.

## Explain

1. Run `cooper-how` on the area, and `cooper-why` on the target for a "why" question.
2. Lay out the answer in `cooper-how`'s sections with `cooper-why`'s cited findings, inferences marked. For a choice, recommend one. Apply `explain-the-number` to any measured number it rests on.
3. Run something for each claim the conclusion depends on (a request, test, script, log line, or the app) and put the output on the page beside it. Mark what you couldn't run as read from code.
4. Build the page, check it with `html_preview`, and publish it with `html_render` (in Capy, attach it and show the flow with `show_visual`). Write the few lines it doesn't say, and run `unslop` on them.

**Reply:** the answer, each claim tied to code, history, or a run, or flagged as a guess. On "are we sure?", give your honest call and challenge a wrong premise. **Show:** the page: the flow with a step-through, file map, and key ideas, plus the timeline or comparison when asked.

## Diagnose

Work from a real capture, never a theory from source.

1. **Get the capture.** Live: record it where it happens (CPU profile for a spin, heap snapshot for a leak, trace for a glitch or slow path). Handed over: identify the format and treat it as fixed. Don't rerun it.
2. **Make it queryable.** In a subagent using `claude-opus-5-5` with `{effort: high}` on provider family `claudeAgent`, per `guard-the-context-window`, load it and dump it into something like sqlite, one row per sample, frame, or node. Bring back only the reduced finding.
3. **Narrow to the cause.**
   - Slow or spinning: the frames holding the most time, down the call tree to the hot path.
   - Leak: the retainer chain to a GC root.
   - Hang: the blocked thread and what it waits on.
   - Glitch: work that fires without input, and what schedules it.
4. **Prove the mechanism.** Live: instrument the running process (a debugger, CDP eval). From a capture: diff against a paired before-and-after capture. With neither, call it the strongest hypothesis, not a cause.
5. **Map it to source:** the file, symbol, and line that allocates, schedules, or blocks. Resolve unmapped frames or say the capture lacks symbols.
6. **Build the page:** the finding drawn, its source lines, and the proof.

**Reply:** the capture and format, the finding, how you proved it (or "hypothesis"), the source location, artifact paths, and which playbook should fix it. **Show:** the page: flame-style bars of where time or memory goes, the hot path, retainer chain, or blocked thread as a graph down to the source line, and the proof.
