---
name: cooper-principle-prove-it-works
disable-model-invocation: true
description: "Apply when finishing any task, before saying it's done. Check the real thing before calling work done. Not a proxy, not a self-report, not \"it compiles\". Manual-only: `cooper` reads it when a step names it or its trigger fits."
---

# Prove it works

Check the real thing directly. Check the live process and read the actual value, not a timestamp, an agent's summary, a cache, or a derived copy. When a check fails, suspect how you looked before suspecting the system.

Script the check when you can, and keep its output where a reviewer can see and rerun it. On a repo with a `verify` skill, that's the check.
