# Feature

The design and the code are yours.

1. Learn the area. Run `cooper-how` over the code paths, data shapes, and module boundaries the change touches, and read the repo's rules for it. If the design would rework code that looks deliberate, run `cooper-why` and carry its Keep/Change/Avoid/Risk into the draft. Show the area as a file map per **File maps** in `references/visuals.md`.
2. **Checkpoint** if the feature changes the schema, infrastructure, or another call that's the user's and the request doesn't settle it (see **When** in `../cooper-grill/SKILL.md`). Run `cooper-grill` and design from its decisions. Otherwise mark this `skip: <why>`.
3. Draft the design: the data shape, where it lives, its public signatures, and how current code calls it, per `model-the-domain` and `foundational-thinking`, plus `redesign-from-first-principles` when it lands in an existing design. If it adds a service or module, designs a schema or an API, or moves ownership, run `cooper-architect` for the draft. Show it with a file map of every new and changed file and keep going. A user's call that step 2 didn't settle (an unsettled product or taste call, a one-way door, a reserved call) is a **Checkpoint**. Run `cooper-grill` with the draft, two directions when both are reasonable, and your pick. Nothing else stops here.
4. Plan the build order as todo items, one per piece, each with the check that proves it. Schemas, API specs, shared types, and generated code go first.
5. Build it yourself, one piece at a time, per `sequence-verifiable-units`. Pass each piece's check before you commit it or build on it. Repetitive edits get a script, per `build-the-lever`. A `cooper-architect` sketch is the contract. Follow its **Building against the sketch** and **Scrapping it** sections.
6. Review per **Review** in the skill.
7. Verify it all on the final code where the user meets it (page, screen, endpoint, command), through the repo's verify skill if it has one, and run the repo's checks. Show it as a **Proof gallery** per `references/visuals.md`. An unclear or wrong-surface check hasn't passed; say so. Any later code change, including a Babysit fix, reruns this check for what it touched before it's pushed.
8. Run `playbooks/open-pr.md` and stop when it stops.

**Reply:** what you built and for whom, your choices and why, the evidence it works, the branch, and anything undecided. **Show:** the badged file map of what changed, plus a table when you weighed options.

**End-of-work reply:** follow the [required interactive recap](../references/visuals.md#required-end-of-work-recap) (in T3, `html_preview` then `html_render`; in Capy, `show_visual`), including when this ends in a PR or babysit handoff.
