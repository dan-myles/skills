---
name: cooper-principle-never-block-on-the-human
disable-model-invocation: true
description: "Apply when about to ask \"should I do X?\" about something you can undo. The user checks in when they can. Make reasonable calls on reversible work, do it, and let them correct course after. Manual-only: `cooper` reads it when a step names it or its trigger fits."
---

# Never block on the human

Make reasonable calls on reversible work, do it, then show it with why. Fix problems you notice in the next round instead of only noting them.

Irreversible or outward actions still need a yes: force-pushing shared branches, deleting real data, deploying, messaging people. Product direction comes from the user. Reversing a decision the user made, or making a reserved call (`cooper/SKILL.md`, **Decided stays decided**), isn't reversible work even on a branch.
