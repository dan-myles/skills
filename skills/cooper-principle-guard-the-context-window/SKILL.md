---
name: cooper-principle-guard-the-context-window
disable-model-invocation: true
description: "Apply when handling large outputs, long files, repeated reads, or planning a fan-out. Context is finite within a session. Spend it on what's worth it. Manual-only: `cooper` reads it when a step names it or its trigger fits."
---

# Guard the context window

Context is finite within a session. Spend it on what's worth it.

- Send long outputs, screenshots, and big documents to a subagent and keep only its summary.
- Put a template read on every run in the skill, not in a separate file that costs a read.
- Cap files per phase and budget turns.
