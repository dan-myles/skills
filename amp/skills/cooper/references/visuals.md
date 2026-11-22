# Visuals

The user is a visual learner. Show first, then say only what the picture doesn't.

Amp shows Mermaid as code, so never put a ```` ```mermaid ```` block in a reply, an artifact, or a checkpoint. Draw every diagram and chart as a view with Amp's `creating-views` skill. Publish it with the `artifact` tool (`kind: "visual"`, folder `visuals`), embed it on its own line as `![<the takeaway>](<url>)`, and republish the same artifact to update it. Tables carry comparisons and status, and text trees carry files. When the answer outgrows a reply, embed the views in a document artifact and link it.

The one exception is a PR body. GitHub renders Mermaid, so `../playbooks/open-pr.md` keeps its ```` ```mermaid ```` architecture diagram there.

## When to draw

Draw by default. Only a yes or no, one fact, or a one-line confirmation goes without. Draw for:

- **The plan.** Right after sorting, the playbook's steps as a pipeline, with each step's helpers and the checkpoints.
- **Every checkpoint.** Per **Checkpoint catch-up**.
- **Every question.** The options in a table, each with its cost, your pick marked.
- **Progress on long work.** A reproduction, profile, design comparison, or review when it's done, with your place in the plan marked.
- **Explanations.** The mental model first, then the part that matters.
- **The final reply.** Per **Required end-of-work recap**, however small the change.

## Checkpoint catch-up

For someone who just walked in, top to bottom:

1. **Where we are.** The goal in one line and the plan as a pipeline, finished steps checked, this stop highlighted.
2. **The problem.** The mechanism that forces the decision: the code path where options split, the failing case, the conflicting constraint, or the review comment beside its code. Real names, files, and numbers, each sourced.
3. **The options.** A table, one row per option: what it changes in the drawing above, its cost, and whether it can be undone. Mark your pick.

A reader of only this should be able to answer. The same catch-up goes into `cooper_checkpoint`'s `catchUp`, as tables and text plus a link to the view, since the dialog doesn't render views.

## Required end-of-work recap

Every end-of-work reply has a diagram and a recap of what was built. That covers finished feature, bug, perf, and refactor work, opening a PR, and babysit handoffs. Only one-line confirmations stay text-only.

Draw this job's mechanism with a shape from **What to draw**: what the system does, where the change acts, and why that changes the outcome. Mark changed parts + new, ~ changed, − removed, never by color alone, with a legend line. Use real config, symbol, and file names. Then a few bullets on what was built and its scope, the file map, and the verification evidence.

Give measured numbers with units and sources, label illustrative data, never invent statistics, and keep merged, deployed, verified, and pending distinct.

## What to draw

| Content | Shape |
|---|---|
| A flow or call path | Flowchart, `file:line` on each node |
| Calls or events over time, batching, contention | Sequence diagram, timeline, or Gantt |
| States | State diagram, changed guard or recovery path marked |
| Data shapes | Class or ER diagram |
| Structure, ownership | Module graph with subgraphs, owners marked |
| A change | Before and after, what moved highlighted |
| A key code change | The snippet, a note per changed line |
| A user interaction | Screens as a flow |
| Options | Table, pick marked |
| Numbers | Table with units, run count, and range, or a chart |
| Status, PR or babysit handoff | Table of checks, findings, and remaining gates |
| Evidence | The real output, inline |

Big picture first. Use the code's names. One idea per diagram.

## File maps: required for every change

Whenever Cooper plans, makes, or reports a code change, draw a file map:

- **The tree.** A text tree by folder, down to every touched file, with surrounding folders. Each file gets a mark and what it owns:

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

- **The connections.** A view with modules as groups, files inside, arrows for imports or calls, and layers (UI, API, domain, data) when the repo has them. Mark arrows that cross a boundary they shouldn't.
- **Before and after** trees when files move or modules split.

Draw one when learning an area (Feature step 1, Bug step 2, Refactor step 1, unmarked), at a design or plan checkpoint, for Refactor's target shape (before and after), for `cooper-architect`'s pick, for `cooper-blast-radius` (risks on the path), and in the final reply and the PR.

## Proof gallery: the check, shown

When a step checks behavior on the real app (Feature's check, Bug's rerun, Refactor's proof nothing changed), show the proof:

- Before and after screenshots of each touched screen and state, through the repo's `verify` skill when it has one, else the harness's browser tools.
- A flow as one screenshot per step, captioned with the action.
- A CLI or API as the command and its output, before and after.
- A caption per image saying what it proves and the entry point used.

Failures go in too, marked.

A PR gets the same gallery per **Proof** in `../playbooks/open-pr.md`. Upload only with `gh --attach`, never to a gist, image host, or anywhere a bare link opens it. Redact secrets, tokens, customer data, and other people's private details first.

## The text around it

- Open with the result in one line.
- Then only what the picture doesn't carry: the decision needed, a caveat, the next step. Five short lines or fewer. Don't describe the picture.
- Keep clickable things in text: PR links, `file:line`, paths, and this thread's URL beside every review-ready PR, per **Review handoffs** in `../SKILL.md`.
- Ask with `cooper_checkpoint` right after the picture, per **How to ask** in `../SKILL.md`.
