---
name: cooper-principle-make-operations-idempotent
disable-model-invocation: true
description: "Apply when designing commands, lifecycle steps, migrations, or loops that run through crashes, restarts, and retries. An operation should reach the same correct end state no matter how many times it runs or where a previous run died. Manual-only: `cooper` reads it when a step names it or its trigger fits."
---

# Make operations idempotent

Derive each step from the state that exists, not from what the last run meant to do. Read the current state, compare it to the goal, and apply only the difference.

Anything a run leaves behind (a lock, a temp file, a half-written record, a claimed job) must be recognizable as stale by the next run, wherever the last one stopped. Write to a temp path and rename it into place. Compare artifacts by content, not creation order.

**Check:** What if it runs twice in a row, or the last run crashed at any point? If the answer depends on what was left behind, add a reconcile step.
