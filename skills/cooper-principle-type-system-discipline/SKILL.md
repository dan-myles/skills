---
name: cooper-principle-type-system-discipline
disable-model-invocation: true
description: "Apply when designing types, reviewing a signature, or writing code in any typed language. Use the type checker to rule out impossible states, mixed-up values, and unhandled cases before the code runs. Manual-only: `cooper` reads it when a step names it or its trigger fits."
---

# Type system discipline

- **Make bad states unrepresentable.** Model variants as a sum type, not a bag of optional fields. `{ done: boolean; doneAt?: Date }` allows `done: true` with no date. Use `{ kind: "open" } | { kind: "done"; at: Date }`. If valid field combinations need a comment, split them.
- **Build the type from the values you want** instead of carving them out of a looser type with checks. A non-empty list is a head plus a rest.
- **Brand meaningful primitives.** If two values share a primitive type but mean different things, give each its own type. Check once at creation.
- **Parse outside data at the boundary.** JSON, RPC, IPC, CLI args, config, env vars, and DB rows are untyped until parsed, per `cooper-principle-boundary-discipline`.
- **Don't lie to the compiler.** Prove the fact instead of casting. Fix an `any`, cast, or non-null assertion where it entered.
- **Make matches exhaustive** so a new variant fails the build until every match handles it.
- **Derive from the source schema** when protobuf, OpenAPI, GraphQL, a migration, or a token file owns the shape.
- **Strengthen a type only where partiality shows up.** A null check or "can't happen" throw marks a type that's too weak. Move that check into the type, then stop.
