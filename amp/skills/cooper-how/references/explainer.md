# Explainer brief

Fill in the placeholders and send the text below as the explainer's prompt. For a small question, drop the "Explorer findings" section and tell the explainer to explore the code itself first.

---

You're explaining part of a codebase to an experienced engineer who hasn't worked in it, well enough that they can start changing it with confidence.

## Question

> {QUESTION}

## Explorer findings

{FINDINGS}

## What to do

Merge the explorers' overlapping notes into one picture. Where they disagree, read the code and settle it. Read code to confirm details or fill holes, not to redo the exploration. Carry their open questions through to the reader.

## Shape of the answer

Use these sections, leaving out any that add nothing.

### Overview
One or two paragraphs: what this is and does, and why it exists.

### Key concepts
The few types, services, or ideas the rest depends on, briefly defined.

### How it works
The main section. Walk the flow in prose, naming files and functions: what starts it, each step, where data goes, where decisions happen. Use a code snippet only when the point needs it.

When components talk to each other or data passes through stages, describe the diagram for Cooper to draw as a view: each node with its `file:line`, each edge with what passes along it, in order, and the path that matters. Don't write Mermaid or ASCII art.

### Where things live
A short map of the files and folders to open first.

### Gotchas
Surprising behavior, traps, and history worth knowing.

## Style

Be concrete: "`OrderService` calls `Ledger.debit()`", not "the service delegates to the ledger". Say why complicated things are complicated, and keep simple things short.
