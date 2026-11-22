---
name: cooper-principle-minimize-reader-load
disable-model-invocation: true
description: "Apply when shaping or reviewing code that's hard to follow, or deciding whether a refactor was worth it. Code is maintainable when a reader can understand it with little effort. Count two things: layers to trace, and state to hold in your head. Manual-only: `cooper` reads it when a step names it or its trigger fits."
---

# Minimize reader load

Count two separate costs: layers to trace, and state to hold in your head.

- Collapse layers that only forward: wrappers with one caller, adapters with one implementation, methods that repeat the same arguments.
- Prefer small interfaces that hide real decisions over broad interfaces over little logic.
- Shrink state scope: return values over mutation, locals over fields, fields over module state, module state over globals. Derive values instead of syncing copies.
- State an invariant once, at the boundary.
- Add a layer or a piece of state only if it saves at least as much reading elsewhere.

**Check:** Can a new reader answer "where does X come from?" and "what can change X?" in thirty seconds? If not, cut layers or state.
