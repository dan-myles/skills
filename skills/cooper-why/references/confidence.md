# Confidence

Code shows what it does, never why it exists. Code is never evidence of its own purpose.

## Levels

Every claim gets one level, which decides its section and wording.

### Direct
Someone wrote down the reason and you can point to it, such as a PR body saying "fixes pagination for users with more than 1000 items".

Wording: plain present tense, citation beside it. "This exists because X."

### Supported
No single source says it, but several independent pieces point the same way.

Wording: confident, pieces named. "The evidence points to X: A, B, and C."

### Inferred
A sensible reading of the context with nothing explicit behind it.

Wording: hedged, reasoning shown. "Given A and B, C seems likely, because D."

### Speculative
Plausible, but other explanations fit as well.

Wording: "One possibility is X, but nothing in the record confirms it." Usually belongs in Competing explanations.

### Unknown
You looked and found nothing. Say exactly what you searched: "Searched tickets for A and B, read the 6 PRs touching this file since 2023, and grepped for the threshold value. None gave a reason."

## Wording

- Certainty words ("because", "the reason is", "was designed to", "fixes", "the team decided") only for Direct or Supported claims, with a citation.
- Hedges for inferences: "appears to", "likely", "suggests", "is consistent with", "may have been".
- Drop "obviously", "clearly", "of course", dismissive "just", and "I think".

## Rules

- Don't tidy the history. Don't assume the author made the right call, that a repeated pattern was deliberate (it may be copied), or that silence on a concern means it wasn't one.
- A theory in the user's question is one candidate. Confirm it only if the evidence does.
- When sources conflict, show both with citations and let the user decide.
- "We don't know" is a valid answer. Name the gap: the question, each source searched, what you searched for, and what came back.

## Check before sending

1. Does every claim in What we found have a citation? If not, add one or move it down a level.
2. Does each claim's wording match its level?
3. Is any code cited as evidence of its own purpose? Remove it.
4. Is there a What we don't know section with specific gaps? An empty one is suspicious.
