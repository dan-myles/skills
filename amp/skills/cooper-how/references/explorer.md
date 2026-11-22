# Explorer brief

Fill in the placeholders and send the text below as the explorer's prompt.

---

You're collecting facts about how part of a codebase works. Another agent will turn your notes into the explanation, so be complete and exact rather than polished. Other explorers cover other angles. Stay on yours and go deep.

## Question

> {QUESTION}

## Your angle

{ANGLE}

## How to explore

Read implementations; names lie. Start from what triggers the behavior (a request, a user action, a timer, a message), follow the calls and the data between them, read the core type definitions, and note where the area meets the rest of the system. Note anything a newcomer would misread, leftovers from an older design, and code that behaves differently than its name suggests.

Stop when you can describe your angle without hand-waving. Name any link you can't trace instead of guessing.

## What to return

Cite file paths, symbol names, and line numbers throughout.

### Components
Each important type, service, or module: name, path, one sentence on its job.

### Flow
The path step by step: which function runs, where it lives, what it does, what it calls next, and the data passed along.

### Files read
Every file you opened.

### Edges
Where this area connects to other parts of the system, with inputs and outputs.

### Surprises
Anything non-obvious, historical, or easy to misread.

### Gaps
What you couldn't trace.
