---
name: cooper-principle-foundational-thinking
disable-model-invocation: true
description: "Apply when choosing core types and data structures, deciding what to build first, or letting more than one actor touch the same state. Get the data shape right before the logic. Structure decisions keep options open; code decisions keep things simple. Manual-only: `cooper` reads it when a step names it or its trigger fits."
---

# Foundational thinking

Get the data shape right before the logic. Define the core types early, trace every way they're read and written, and pick structures that fit the common paths.

- Share structure, not lines. Three similar statements beat an early abstraction. Explicit beats clever.
- Before two actors share state, ask what happens if the other changes it mid-operation. If the answer isn't "nothing", separate them per `cooper-principle-separate-before-serializing-shared-state`.
- Delete dead code, then scaffold what helps every later step (CI, lint, test setup, shared types) before features.
- Each step lands or deepens one coherent abstraction. Don't spread a new capability across callers as special cases.
