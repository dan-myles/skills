---
name: cooper-principle-boundary-discipline
disable-model-invocation: true
description: "Apply when wiring validation, error handling, or a framework adapter. Validate and handle errors at the system's edges. Inside, trust the types. Keep business logic in pure functions and the framework glue thin. Manual-only: `cooper` reads it when a step names it or its trigger fits."
---

# Boundary discipline

Validate, parse into domain types, and handle errors where data crosses an edge (CLI args, config files, network, outside APIs). Inside, trust the types, with no re-validation and no redundant nil checks. Expose domain concepts across the edge, not transport, storage, or framework types. Keep special-case policy at the edge and general mechanism inside. Business logic such as parsing, scoring, and prompt building lives in pure functions that a thin framework shell calls.

**Check:** Is this data crossing a boundary right now? If not, the validation is redundant. Could this be a pure function the shell just calls? Then pull it out.
