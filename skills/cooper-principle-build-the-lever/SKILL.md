---
name: cooper-principle-build-the-lever
disable-model-invocation: true
description: "Apply when doing any non-trivial edit, migration, analysis, or check, not only bulk work. For any work that isn't trivial, build the tool that does it or proves it: a codemod, a script, a generator, a check. Don't do it by hand. Manual-only: `cooper` reads it when a step names it or its trigger fits."
---

# Build the lever

For any work that isn't trivial, build the tool that does it or proves it (a codemod, script, generator, query over a dump, or rerunnable check) instead of doing it by hand. The bar is triviality, not repetition. A one-off earns a tool when the tool is what makes it checkable.

- Do the first unit by hand, then build the tool. Rerun it on that unit and diff against your hand version. Make it safe to rerun.
- One script that handles every unit beats fanning out subagents. When subagents do share the work, write the recipe, the check, and the don't-touch list as one file they all read and can't edit.
- Build the smallest script that does the job, never a framework. Commit it when the work outlives the session.

**You skipped it when** you cite this and the diff has no script, codemod, generator, or shared recipe.
