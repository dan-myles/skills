# Refactor

The structure is yours to change. The behavior isn't.

If the cleanup turns up a bug or missing feature, note it, finish the refactor against the pin, and offer the other as its own task. A redesign that changes what users see is a Feature. If the work spans many modules or needs phases, say it's too big and propose a split.

1. Pin the behavior. Run `cooper-how` over the area, then capture what it does today with a characterization test, a snapshot, or a script that diffs old and new outputs. With no coverage, the pin comes first. Types and lint aren't a pin. Commit the pin on its own. Show the area as a file map per **File maps** in `references/visuals.md`.
2. Name what the code is missing, per `model-the-domain`: the state machine, typed model, or lookup table its branches stand in for. Leave code alone when its shape is already clear and local. The reshape must remove branches, duplicated rules, or bad states, not add layers.
3. Name the target shape. If it changes the schema, infrastructure, a public interface, or another call that's the user's (see **When** in `../cooper-grill/SKILL.md`), that's a **Checkpoint**. Run `cooper-grill` first. Then draw the module layout, types, and call graph you'd build today, per `redesign-from-first-principles`. If it crosses modules or designs a schema or an API, run `cooper-architect` and build against its sketch. Show the pin and target as before-and-after file maps and keep going.
4. Delete first, per `subtract-before-you-add`: dead code, one-caller wrappers, redundant checks, stale references. Rerun the pin and commit the deletions before the reshape.
5. Reshape in small steps yourself, per `sequence-verifiable-units`. Run the pin after each step before you commit it or start the next.
   - Replacing an API: move every caller and delete the old one in the same change, per `migrate-callers-then-delete-legacy-apis`. No shims.
   - Mechanical edits get a codemod or script, per `build-the-lever`.
   - Check renames by hand. Strings, docs, and config hide usages a symbol search misses.
6. Keep it only if it lowers reader load somewhere (fewer layers to trace or less state to hold), per `minimize-reader-load`. Otherwise revert it and say so.
7. Review per **Review** in the skill. `cooper-blast-radius` usually applies.
8. Verify on the final code that nothing changed, shown as a **Proof gallery** per `references/visuals.md`. Rerun the pin and the repo's checks, and drive every entry point the change touches on the real app. For a larger move, run the old-against-new diff. Any later code change, including a Babysit fix, reruns this check for what it touched before it's pushed.
9. Order the commits as pin, deletions, reshape, follow-on cleanup. Run `playbooks/open-pr.md` and stop when it stops.

**Reply:** the structure that changed, the pin and proof behavior held, the layers or state removed, what you reverted, anything split out, and the branch. **Show:** before-and-after file maps badging what was deleted, moved, and added.

**End-of-work reply:** follow the [required interactive recap](../references/visuals.md#required-end-of-work-recap) (in T3, `html_preview` then `html_render`; in Capy, `show_visual`), including when this ends in a PR or babysit handoff.
