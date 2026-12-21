# Visuals

The user is a visual learner. Show first, then say only what the picture doesn't.

## When to draw

Draw by default. Only a yes or no, one fact, or a one-line confirmation goes without. Draw for:

- **The plan.** Right after sorting, the playbook's steps as a pipeline, with each step's helpers and the checkpoints.
- **Every checkpoint.** Per **Checkpoint catch-up**.
- **Every question.** The options as cards side by side, each with its cost, your pick marked.
- **Progress on long work.** A reproduction, profile, design comparison, or review when it's done, with your place in the plan marked.
- **Explanations.** The mental model first, then the part that matters.
- **The final reply.** Per **Required end-of-work recap**, however small the change.

Several visuals in one reply are fine when they show different things, such as the result and the evidence.

## Checkpoint catch-up

One page for someone who just walked in, top to bottom:

1. **Where we are.** The goal in one line and the plan as a pipeline, finished steps checked, this stop highlighted.
2. **The problem.** The mechanism that forces the decision: the code path where options split, the failing case, the conflicting constraint, or the review comment beside its code. Real names, files, and numbers, each sourced.
3. **The options.** Cards side by side, each showing what it changes in the drawing above, its cost, and whether it can be undone. Mark your pick.

A reader of only this page should be able to answer.

## Required end-of-work recap

Every end-of-work reply has an interactive diagram and a recap of what was built. That covers finished feature, bug, perf, and refactor work, opening a PR, and babysit handoffs. Only one-line confirmations stay text-only.

Draw this job's mechanism with a shape from **What to draw**, not a stock layout: what the system does, where the change acts, and why that changes the outcome. Make changed parts clear, and let the reader explore details under the real config, symbol, and file names. Put a few lines on what was built and its scope, the file map, and the verification evidence in the visual.

Animation shows causality, movement, or transitions; interaction reveals useful detail or lets the reader test a relevant scenario. No decorative motion or generic boxes that could describe any PR. The first view explains the change without clicking. Support keyboard input and reduced motion, with pause controls for continuous animation.

Give measured numbers with units and sources, credit estimates, label illustrative data or timing, and omit metrics that don't help. Never invent statistics or imply measured performance from an animation. Keep merged, deployed, verified, and pending distinct.

If `show_visual` fails, say so and give a compact Mermaid diagram plus the recap; never claim an interactive render succeeded.

## What to draw

| Content | Shape |
|---|---|
| A flow, call path, or data flow | Flowchart, `file:line` on each node; follow a payload through the touched parts |
| Calls or events over time, cadence, batching, contention | Sequence diagram or timeline, events animated when timing matters |
| States | State diagram to step through, changed guard or recovery path marked |
| Data shapes | Boxes with fields, arrows for references |
| Structure, ownership | Module map or dependency graph, owners, moved responsibilities, and kept contracts marked |
| A change | Before and after side by side, what moved highlighted |
| A key code change | The snippet, changed lines marked, a note on each |
| A user interaction | Screens as a flow, the decision and its resulting state |
| Options | Comparison cards or table, pick marked |
| Numbers | Bar or line chart with units, run count, and range |
| Where time or memory goes | Flame-style bars or a heat map |
| Status, PR or babysit handoff | Grid of chips: checks, findings, and remaining gates as pass, fail, pending, needs you |
| Evidence | The real screenshots, traces, or output, inline |

Big picture first. Use the code's names. One idea per diagram; several on one page are fine.

## File maps: required for every change

Whenever Cooper plans, makes, or reports a code change, draw a file map. The tree is a `show_visual` fragment, starting from `file-map.html` in this folder; the connections are a ```` ```mermaid ```` fence in the reply:

- **The tree.** Files by folder, down to every touched file, with surrounding folders. Each file gets a badge (new, changed, moved from where, deleted) and what it owns; each folder gets its job.
- **The connections.** Modules as boxes (Mermaid subgraphs), files inside, arrows for imports or calls, and layers (UI, API, domain, data) when the repo has them. Mark arrows that cross a boundary they shouldn't.
- **Before and after** trees, side by side or in tabs, when files move or modules split.

Draw one when learning an area (Feature step 1, Bug step 2, Refactor step 1, no badges), at a design or plan checkpoint, for Refactor's target shape (before and after), for `cooper-architect`'s pick, for `cooper-blast-radius` (risks on the path), and in the final reply and the PR.

The PR body gets the map as a text tree, since GitHub can't run the page:

```
src/
├── billing/
│   ├── charge.ts      → moved from api/
│   ├── invoice.ts     ~ changed
│   └── money.ts       + new
└── api/
    ├── routes.ts      ~ changed
    └── price-utils.ts − deleted
```

## Proof gallery: the check, shown

When a step checks behavior on the real app (Feature's check, Bug's rerun, Refactor's proof nothing changed), show the proof:

- Before and after screenshots side by side for each touched screen and state, through the repo's `verify` skill when it has one, else Capy's browser and computer tools. Attach each with `files` on the reply and place it with `![caption](<path>)`.
- A flow as a strip of screenshots, one per step, captioned with the action.
- A recording when motion matters, attached with `files` under the strip.
- A CLI or API as the command and its output, before and after.
- A caption per image saying what it proves and the entry point used.

Failures go in too, marked.

A PR gets the same gallery per **Proof** in `../playbooks/open-pr.md`. Upload only with `tools.pr.uploadAsset`, never to a gist or image host. Its URL is public, so redact secrets, tokens, customer data, and other people's private details first.

## Activity board: what's running

When the user asks what Cooper threads are doing ("what are my coopers doing", "status"), draw a board from real state, never memory, using `tools.subagent.list`, `tools.thread.list`, and `tools.pr.getOverview` for each PR:

- a row per launched thread: title, playbook step, PR and checks, last activity
- a timeline of the last few hours, a lane per thread, with launches, reports, and PR events marked
- what's waiting on the user on top, stalled threads flagged

## Other interactive visuals

Use script to keep a page small and explorable: tabs for before and after or each option, a step-through for a flow ("next" highlights the next step and its `file:line`), details that expand on click (a node's code, a finding's evidence), and hover for a node's file and line. The first view still answers the question without interaction.

## Building it

Read the `show-visual` skill before the first visual of the session and follow its contract (frame, components, theme colors, no network).

1. Recaps, plans, checkpoint catch-ups, file trees, and status grids go inline with `show_visual`, before the reply text. It takes a body fragment, not a whole document.
2. Flowcharts, sequence, and state diagrams that need no interaction go in a ```` ```mermaid ```` fence in the reply, which Capy renders. Draw interactive ones as SVG in the fragment.
3. A page the user keeps or shares (Investigation's answer, a `cooper-how` or `cooper-why` page) is one self-contained HTML file built per the `make-a-page` skill and attached with `files` on the reply.
4. If `show_visual` rejects the fragment, fix what it names and call it again.

## The text around it

- Open with the result in one line.
- Then only what the picture doesn't carry: the decision needed, a caveat, verification still needed, the next step. Five short lines or fewer. Don't describe the picture.
- Keep clickable things in text: PR links, `file:line`, paths, and the plain thread code or `Subagent N` beside every review-ready PR or stack, per **Review handoffs** in `../SKILL.md`. A label inside a diagram doesn't replace the link.
- Ask with `request_decision` right after the picture, per **How to ask** in `../SKILL.md`.
