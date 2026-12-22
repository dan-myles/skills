---
name: cooper-principle-sequence-verifiable-units
disable-model-invocation: true
description: "Apply when doing multi-step work (sweeps, migrations, runs of similar edits) and when ordering commits and PRs. Do work as small units that each end in a state you can check. Don't start the next until the current one passes. Deliver them in an order that proves itself. Manual-only: `cooper` reads it when a step names it or its trigger fits."
---

# Sequence verifiable units

- **Doing it.** Rebase onto a clean base first. Then each unit is known-good state, one change, the check, move on. Run the check even when a script did the edits.
- **Delivering it.** Order the commits in a PR as an argument. The failing test, then the fix. Deletions, then the reshape. A baseline, then the change. Scaffold, then the feature. Each commit stands on its own. A feature is one PR; only a separate feature that depends on it gets stacked, and each PR in a stack has to pass CI.
