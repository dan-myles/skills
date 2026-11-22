---
name: cooper-principle-fix-root-causes
disable-model-invocation: true
description: "Apply when debugging. Trace every symptom back to the first place the system went wrong and fix it there. A guard is a fix only when the state it handles is legitimate. Manual-only: `cooper` reads it when a step names it or its trigger fits."
---

# Fix root causes

Fix the fault, not the place it showed up. The root cause is the first place the system did something it shouldn't, or failed to handle a state it should.

- Reproduce first. Ask why until the answer is a wrong decision in the code. When stuck, add logging and read the actual error and state.
- **Is the state legitimate?** If the system may be in it, handle it where the code broke. If it should never exist, a check there hides the bug, so find what produced it. Guards, retries, swallowed errors, clamped values, and dropped state are the usual hiding places.
- A workaround that needs a paragraph of comment means the code is wrong.
- Fix the pattern, not the instance. Search for the same mistake elsewhere.
- If it breaks after a restart, suspect stale config, caches, lock files, and saved state first. If clearing it fixes things, validate that state.
- After a deep dig, propose the cheap, always-on signal that would have shown the deciding fact at first look.

When several fixes on the same assumption have failed, see `cooper-principle-attack-the-premise`.
