---
name: cooper-how
disable-model-invocation: true
description: "Explain how part of a codebase works: subsystem architecture, runtime flow, and where something belongs (which package owns it, which layer it sits in). Use before changing unfamiliar code, for walkthroughs, and for onboarding. For why code is shaped the way it is, use `cooper-why`."
---

# How

Give an experienced engineer new to the area a mental model to start working from, not a line-by-line tour.

## 1. Explain

If the scope is unclear, state your reading and go; the user can redirect. Start one read-only subagent that explores the code and writes the explanation in one pass, using `claude-opus-5-5` with `{effort: high}` on provider family `claudeAgent`, per [launch mechanics](../cooper/references/delegation.md), briefed with `references/explainer.md`.

Without subagents, do it yourself from the same brief.

## 2. Present

Hand the user the explainer's answer. Light edits for clarity or conversation context are fine; don't rewrite its substance. Sections, dropping any that don't apply: Overview, Key concepts, How it works, Where things live, Gotchas. In T3 or Capy, present it as a rendered HTML page per `../cooper/references/visuals.md`, never as text alone: How it works as a flow with `file:line` on each step, and Where things live as a map. Keep the rest short.
