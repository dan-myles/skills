---
name: cooper-models
disable-model-invocation: true
description: "Show Cooper's current roles, model names, and effort settings in a table, then recommend what to keep or change. Read-only unless explicitly asked to edit. Manual-only: `$cooper-models`."
---

# Cooper models

`$cooper-models` is a read-only report. Run it immediately without asking which roles to check. Return the table, then recommendations, then stop. Don't launch agents, change files, or ask for upgrade approval on a report.

## 1. Show current assignments

Start the result with one `show_visual` using `app-table` (read `show-visual` first). If unavailable, use a Markdown table. Use exactly these columns:

| Role | Model | Effort |
| --- | --- | --- |
| Architect · Designer A | Claude Fable 5.2 | Extra high |

The row illustrates formatting only. Derive every assignment fresh. Use catalog display names throughout the reply, including recommendations. Render `high` as **High**, `xhigh` as **Extra high**, and other efforts in plain English. Keep provider IDs, option keys, paths, and line numbers internal unless requested. If the catalog lacks a name, use the known product name or “Unconfirmed” and flag the gap.

One row per explicitly assigned role. Group by workflow: Architect designers and judge, adversaries, PR verifier, Orchestrate worker and verifier, Improve Eval candidates and judge, and any other declared roles. Combine matching Capy and Amp assignments. Label platform-only roles such as the Amp lead. If they disagree, split the rows by platform. Omit inherited roles, examples, retired roles, and proposed replacements.

## 2. Give recommendations

Follow the table with **Recommendations**. Lead with the most useful action. Use short, ranked bullets. If nothing warrants a change, say **Keep current assignments** and why. Don't repeat the table, add a second recap, or end with a question.

For a change, name the role, current → proposed model and effort, evidence, and likely quality, latency, and cost tradeoffs. Say what's unmeasured. Recommend an upgrade only with official provider evidence or relevant session results, never just because a model is newer or available. When evidence is thin, name the comparison that would settle it instead. Report concrete configuration gaps even when no upgrade is warranted.

## How to build the report

1. Read the `dan-myles/skills` authoring checkout and its `AGENTS.md`. Run `rg -n 'reasoning_mode|reasoningEffort|anthropic/|openai/|claude-|gpt-' skills/ amp/ README.md PARKING_LOT.md`. Follow [launch mechanics](../cooper/references/delegation.md), callers, Amp plugin mappings, and examples. Record file, step, exact model ID and effort internally. Actual launch declarations outrank examples and historical notes. If only installed skills are accessible, report that scope and don't infer Amp settings.
2. Read `capy-docs` and its models and pricing page. Match exact IDs to display names and check efforts where documented. Distinguish unavailable from unverified. A catalog listing doesn't prove a live launch.
3. Check for drift between platforms, examples, and launch sites. Verify that the PR verifier and at least one adversary differ in model family from the author, and Orchestrate verifiers differ from workers. Check Eval coverage against models used to lead Cooper. For inherited authors, explain which family would cause a mismatch rather than assuming one. Never silently substitute a model.

## Only when asked to change settings

`$cooper-models <change>` can edit explicitly requested assignments. A recommendation, including one from `$cooper-improve models`, is not approval. If the intended change is incomplete, show the concrete options and ask with `request_decision`. A project or job override belongs only in that brief.

Edit the affected launch steps, examples, and active summaries together in the authoring checkout. Never edit Drive directly, change model YAML, add a registry, or globally replace model names. Preserve unrelated roles, inherited settings, approval rules, panel counts, order, read-only boundaries, and dated reports.

Repeat the inventory and catalog checks. Validate skill metadata, references, and diffs; test changed launch logic in an isolated fixture when warranted. Commit or push only with authorization. After a push to `main`, run `$personal-capy-sync`. Show the updated table and recommendations, then briefly report what changed, checks, limitations, and publication status.
