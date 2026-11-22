---
name: cooper-principle-encode-lessons-in-structure
disable-model-invocation: true
description: "Apply when you write the same instruction a second time or see the same correction again. When a correction keeps coming back, enforce it with a mechanism (a type, a lint, a check, a script), not another instruction. Manual-only: `cooper` reads it when a step names it or its trigger fits."
---

# Encode lessons in structure

When a correction keeps coming back, enforce it with a mechanism, not another instruction.

1. If it can be a type, a lint rule, a metadata flag, a runtime check, or a script, build it and delete the instruction.
2. If it needs judgment, make the instruction more prominent and add an example of the failure.

Pick the strongest guard that fits. A state that can't compile beats a lint or banned API that fails CI, which beats a shared helper, which beats a runtime check.

Route each correction. A one-off goes nowhere, a repo fact goes to AGENTS.md, and a recurring fix goes to a mechanism or a skill. `/cooper-improve` does this. Apply it now or file a concrete task. "I'll keep that in mind" doesn't persist.
