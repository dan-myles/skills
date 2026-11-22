---
name: cooper-principle-attack-the-premise
disable-model-invocation: true
description: "Apply when two or more fixes sharing one premise have failed the same gate. Write the premise down and test it directly before writing another fix that assumes it. Manual-only: `cooper` reads it when a step names it or its trigger fits."
---

# Attack the premise

When two or more fixes built on the same assumption fail the same check, suspect the assumption, not the fixes.

- Write down the premise, the one sentence every failed fix assumed.
- Test it before the next fix. Find an observation that would come out differently if the premise were false, and make it with a rerunnable script. Look at how the failures are spread out, not only how big they are.
- If the evidence contradicts the premise, look for what the failures share that it didn't predict. If it confirms the premise, ask the next "why" per `cooper-principle-fix-root-causes`.
- If one part always lands on the losing side, change what puts it there instead of cleaning up after it.

Don't start another fix until the premise is written down and tested.
