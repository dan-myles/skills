---
name: cooper-how
disable-model-invocation: true
description: "Explain how part of a codebase works: subsystem architecture, runtime flow, and where something belongs (which package owns it, which layer it sits in). Use before changing unfamiliar code, for walkthroughs, and for onboarding. For why code is shaped the way it is, use `cooper-why`."
---

# How

Give an experienced engineer new to the area a mental model to start working from, not a line-by-line tour.

## 1. Size the question

If the scope is unclear, state your reading and go. One module, utility, or function is small: go to step 3. A subsystem across files or services, a cross-cutting feature, or a whole-system overview is large: go to step 2. When unsure, treat it as small.

## 2. Explore in parallel (large questions)

Split the question into two to four non-overlapping angles, such as entry points, data model, outbound integrations, and failure handling. Start one read-only explorer subagent per angle, all at once, using `claude-opus-5-5` with `{effort: high}` on provider family `claudeAgent`, briefed with `references/explorer.md` and its angle, per [launch mechanics](../cooper/references/delegation.md).

## 3. Explain

Start one read-only explainer subagent using `claude-opus-5-5` with `{effort: high}` on provider family `claudeAgent`, briefed with `references/explainer.md` plus every explorer's findings for a large question.

Without subagents, do both roles yourself: gather facts, then write.

## 4. Present

Hand the user the explainer's answer, tightened or with conversation context added, substance kept. Sections, dropping any that don't apply: Overview, Key concepts, How it works, Where things live, Gotchas. In T3 or Capy, present it as a rendered HTML page per `../cooper/references/visuals.md`, never as text alone: How it works as a flow with `file:line` on each step, and Where things live as a map. Keep the rest short.
