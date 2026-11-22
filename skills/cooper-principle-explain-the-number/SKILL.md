---
name: cooper-principle-explain-the-number
disable-model-invocation: true
description: "Apply before you measure, and when you have a speedup, a regression, a throughput, a latency, or an eval result. Before you trust, report, or act on a measured number, find what limits it and rule out that it measured something else. Manual-only: `cooper` reads it when a step names it or its trigger fits."
---

# Explain the number

Before you trust, report, or act on a measured number, find what limits it and rule out that it measured something else.

- **Write the decision down before you run.** Name the result that would change it, and the noise floor. Stop when the run-to-run spread is bigger than the effect.
- **Ask why it isn't twice as good.** Name what bounds it (a core, a lock, the disk, the network, the load generator) from a profile or counters taken during the run. A guess from reading code isn't a limiter.
- **List what else it could be measuring** (errors, skipped or cached work, code that never ran, an untuned side, noise, a piece too small to matter end to end) and rule out each with evidence. A saving bigger than the time the changed piece took is measuring something else.
- **Keep the run count, spread, and limiter with the number.**

For a performance number, run the full procedure in `../cooper/references/benchmark-checklist.md`. For an eval, ask whether every run did the task, whether the gap holds across trials and models, and whether the scenario matters.
