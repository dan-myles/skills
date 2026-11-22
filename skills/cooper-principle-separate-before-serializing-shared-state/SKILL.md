---
name: cooper-principle-separate-before-serializing-shared-state
disable-model-invocation: true
description: "Apply when parallel workers, processes, or agents might write the same file, branch, key, or state object. When several actors might write the same thing, first remove the sharing. Lock only when one shared writer is truly required. Manual-only: `cooper` reads it when a step names it or its trigger fits."
---

# Separate before serializing shared state

1. Find the files, branches, keys, and APIs that two actors both write.
2. By default, give each actor its own file, key, branch, or folder, and merge only when reading. Two workers each writing their own field into one `state.json` still share it.
3. When one shared target is a real requirement, serialize in structure with a lockfile, sequential phases, a single writer, or compare-and-swap. An instruction like "don't both write" isn't concurrency control.

Treat reaching for a lock as a smell to check.
