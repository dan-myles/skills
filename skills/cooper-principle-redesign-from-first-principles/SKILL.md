---
name: cooper-principle-redesign-from-first-principles
disable-model-invocation: true
description: "Apply when a new requirement lands in an existing design, or a refactor needs a target shape. Don't bolt a new requirement onto the old design. Design as if it had been there from day one, then get there in steps. Manual-only: `cooper` reads it when a step names it or its trigger fits."
---

# Redesign from first principles

Ask what you'd build from scratch knowing the new requirement, and design that.

- Carry the change through every reference: types, docs, examples, comments that explain the design.
- Think through the whole redesign first, then deliver it in small verified steps per `cooper-principle-sequence-verifiable-units`.
