---
name: cooper-principle-subtract-before-you-add
disable-model-invocation: true
description: "Apply when ordering an addition, a refactor, or a rewrite. Remove complexity first, then build on what's left. Manual-only: `cooper` reads it when a step names it or its trigger fits."
---

# Subtract before you add

- Remove dead code, redundant validators, and stale references before you build.
- Get to the minimum before polishing. Design for how it's used today, not for imagined edge cases.
- Add no validators, parsers, or guards beyond what the spec needs.
- Cut redundant instructions from prompts and templates. Delete a reference with nothing new in it instead of leaving a stub.

Leave the design a little simpler than you found it, with the same or a smaller interface.
