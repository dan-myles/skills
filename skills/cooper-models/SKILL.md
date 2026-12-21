---
name: cooper-models
disable-model-invocation: true
description: "Review and upgrade models and effort settings hardcoded in this loadout's skill source. Inventory actual launch sites, check live T3 availability, propose scoped upgrades, and edit approved declarations and examples together. Manual-only: /cooper-models or $cooper-models."
---

# Models

Maintain the model choices written in the skills. This is an authoring tool, not a runtime resolver. Leave home/repo model YAML files untouched, and never add a model registry, YAML file, or override layer. Launch mechanics live in [Cooper](../cooper/references/delegation.md).

## Use

- `/cooper-models`: inventory, validate availability, and recommend without editing.
- `/cooper-models <change>`: make an explicit source change, such as "put the per-PR verifier on <model> high".
- Recommendations from `/cooper-improve models` are evidence, not approval.

Set the scope before editing. A request limited to one project or job is a brief override, not a shared-default change: record it in the current job brief and honor it without asking again. Model edits don't change running threads, install skills, or sync a machine.

## Inventory

Work in the authoring checkout, found from its instructions. Never edit installed copies or redirect skill links.

Run `rg -n 'modelSelection|reasoningEffort|effort:|provider family|claude-|gpt-' skills/ README.md PARKING_LOT.md` and follow every caller, launch example, and active doc summary for an affected role. Read each match in context so historical notes, models cited as evidence, and unrelated roles stay put. Dated validation reports never change.

Tabulate every launch site: role, file and step, provider family, exact model and options, transport, and authoritative or example. Include architect designers and judge, adversarial review, the per-PR verifier, comment review, Improve eval, and Orchestrate workers and verifiers. Steps that run on the thread's own model (the `cooper-how` explainer, wide searches, Diagnose's capture, verify's source readers) have no declaration; leave them without one.

## Check and recommend

Use the thread's capability result, calling `orchestrator_capabilities` before the first `delegate_task` or `t3_thread_launch` if not yet read, and again only after an error or a user-named provider change. Resolve instances per [live provider resolution](../cooper/references/delegation.md). A disabled instance isn't an unavailable family or model. Check exact options and launch capability. Instance IDs are account-specific observations, never shared defaults. In Capy, check each model's `anthropic/` or `openai/` id against the `capy-docs` models page instead. Don't start test workers to inventory.

Flag unavailable models or settings, declaration/example drift, lost Claude/GPT diversity, and verifiers on their workers' family. The per-PR verifier and one adversary must differ from Cooper's family, and eval candidates must cover the models Cooper runs. A same-family override doesn't satisfy a second-family gate. Keep job scope, approval rules, panel counts, ordering, and read-only restrictions unless the user changes them.

Each recommendation gives role and file, before and after, evidence, the quality, latency, and cost tradeoff, and uncertainty. Back upgrades with official provider docs or session evidence, not availability or a version number. Keep current choices without that evidence. No silent fallback.

## Apply a scoped change

A fully specified user change is approved. Otherwise show the concrete edits and ask through the question tool per [Cooper](../cooper/SKILL.md), recommended choice first. Never apply a model, provider, or effort the user hasn't picked.

Edit every use of the affected role together: launch steps, examples, and active doc summaries. Use scoped edits, never a global model-name replace, and keep other roles' deliberate settings.

After editing, re-inventory, validate exact selections against live capabilities, check relative references and skill/UI metadata, run the repo's validation and diff checks, and exercise launch-selection or upgrade flows in an isolated fixture when warranted. A structural check doesn't prove a live launch; report unavailable validation. Commit or push only under the repo's workflow and the user's authorization. Never sync installed skills.

**Reply:** affected roles and source paths, old and new model and options, evidence and checks, remaining unavailable choices, and commit or branch when authorized. Show the source map and before/after table per [visuals](../cooper/references/visuals.md).
