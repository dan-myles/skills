---
name: cooper-principle-laziness-protocol
disable-model-invocation: true
description: "Apply when sizing a diff, refactoring, or tempted to add an abstraction, a layer, or a new value threaded through several layers. Get the most result from the least code and complexity. Manual-only: `cooper` reads it when a step names it or its trigger fits."
---

# Laziness protocol

Get the most result from the least code and complexity.

- Asked to improve something, look for what to remove before what to add.
- If answering one question means tracing more than three files or layers, flatten it. A rich interface that hides real work isn't a deep chain.
- Make each choice once, behind one source of truth, and pass the result.
- Write the smallest diff that solves it.
- When a task wants a new value threaded through types, schemas, and pipelines, look for a more direct path first.
- Fix small pass-throughs, leaked representations, and duplicated choices before they spread.

**Check:** Would an engineer find this code tiring to maintain? Then it's the wrong solution.
