---
name: cooper-principle-migrate-callers-then-delete-legacy-apis
disable-model-invocation: true
description: "Apply when adding an internal API while callers of the old one still exist. When a new internal API replaces an old one, move every caller and delete the old one in the same change. No compatibility layer. Manual-only: `cooper` reads it when a step names it or its trigger fits."
---

# Migrate callers, then delete the old API

When a new internal API replaces an old one, move every caller and delete the old one in the same change. No compatibility layer.

- A temporary adapter is the exception, with an end date.
- Update tests to assert the new contract. Delete tests that only protected the old internals.
- Search strings, docs, and config for renamed usages a symbol search misses.

This holds when nobody outside depends on the old API and the project can take a coordinated break.
