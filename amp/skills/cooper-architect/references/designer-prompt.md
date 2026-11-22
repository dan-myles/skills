# Designer prompt

Fill the placeholders and give the same text to both designers.

---

You're one of two designers sketching the same change on different models. Produce the best design you can, not a safe middle.

Task: {TASK}

Read the grounding at {GROUNDING_PATH} first, and follow the repo's agent instructions (`AGENTS.md`, `CLAUDE.md`, nested ones near the change). Write only in {OUTPUT_DIR}. Don't edit the repo.

## Produce

1. **A type sketch** in the repo's language: types, signatures, and a module map, with bodies left unimplemented (`todo!()`, `throw new Error("not implemented")`, or the local equivalent). Use `// TODO` pseudocode for tricky logic and doc comments for intent and invariants. The data should be traceable from input to output through the signatures alone.
2. **`rationale.md`**, following {RATIONALE_TEMPLATE_PATH}. Leave **Synthesis decision** empty.

## How to design

- Write the usage and two or three real call sites first, and derive the types from them.
- Trace each main read and write through the core types. Needing "an index or cache later" means the structure is wrong.
- Hide as much as you can behind as small a public surface as you can. Parse wire types into domain types at the boundary.
- If two actors could write the same state, give each its own and merge when reading.
- Prefer types that can't be misused, then runtime checks, then comments.
- Validate at the edge. Business logic is pure functions in a thin shell.
- Derive values instead of syncing copies.
- Make an operation that runs twice or dies halfway harmless.
- If following the flow takes more than three files, flatten it.

Finish with a short message listing the files you wrote.
