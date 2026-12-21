---
name: cooper-grill
disable-model-invocation: true
description: "Settle every open decision in a schema, infrastructure, or other change that's the user's call before anyone designs or builds it. Maps the decisions as a tree, asks the user each round's ready questions with a recommended answer, looks facts up instead of asking, and saves the agreed decisions. Use when work changes stored data, infrastructure, how services talk, providers, money values, or a shared contract, is a one-way door, leaves a feature's product or taste call open, or the user says 'grill me'. Manual-only: `/cooper-grill plan` in Claude Code, `$cooper-grill ...` in Codex and Capy. `cooper` runs it at a Checkpoint."
---

# Grill

Ask until you and the user understand the plan the same way. A grill is a Cooper **Checkpoint**.

## When

Before designing or building, when the user says "grill me" or the request leaves one of these open, whatever the change's size:

- a call that belongs to the user, per **Decided stays decided** in `../cooper/SKILL.md`: the shape of stored data, infrastructure, how services talk, external providers, money values, contracts other code calls
- a one-way door: a data migration, deleting data, breaking a public API
- in a feature, a product or taste call the request, code, and docs don't settle

Names, file layout, internal structure, which existing library to use, and anything easy to change later are Cooper's to decide.

## Map the tree

List every decision the plan needs and what each waits on. The **frontier** is every open decision whose prerequisites are settled.

## Facts are yours

Never ask what the code, repo, tracker, or a quick run can answer. Use `cooper-how` explorers with the explicit selection in [How](../cooper-how/SKILL.md) for code, plain commands for the rest, and a prototype per `../cooper/playbooks/prototype.md` when a quick sketch would settle it. Only questions that depend on a lookup wait for it.

## Rounds

1. Draw the tree per `../cooper/references/visuals.md`: settled decisions with answers, this round's frontier highlighted, later ones dashed. Open the first round with the catch-up per **Catch the user up first** in `../cooper/SKILL.md`, including why these calls are the user's. Each question says what it decides and where it lands.
2. Ask the whole frontier per **How to ask** in `../cooper/SKILL.md`: one question per decision, your pick first as "(Recommended)", each option one line on what it means and costs, worded so "Send it" accepts your pick. The question tool takes four per call (one in Capy), so send more in several calls, most fundamental first.
3. A question that depends on another in the same round waits.
4. Record answers, recompute the frontier, and repeat.

When an answer conflicts with something settled or with the code, say so and ask again.

If the user said not to ask, take your recommended answers, mark each a default in the tree and the saved file, and list them in the reply. Irreversible calls, like a deploy, deleting data, or a public API change, still wait for the user, and so does every schema or API design.

## Finish

When the frontier is empty, show the whole tree and ask the user to confirm it. Nothing is designed or built before they do.

Save it to `~/.cooper/grills/<slug>.md` (in Capy, `grills/<slug>.md` in the user's personal Drive, which outlives the machine): the goal, each decision with its answer and reason, the facts found and their sources, and what's out of scope. The next step reads it in full: the Feature design draft, or `cooper-architect`'s grounding.

**Reply:** the decisions, what's out of scope, and the file path. **Show:** the final tree.
