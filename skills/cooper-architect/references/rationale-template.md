# Rationale template

One page, sentence-case headings.

## Problem

What we're doing, what makes the shape non-obvious, and the constraints it must honor: types, callers it can't break, repo rules.

## Usage

Written before the sketch: what a caller reads first, and two or three real call sites. When the sketch disagrees, fix the sketch.

## Shape

Data structures first, then how data moves through the signatures. The decisions that carry the weight, which rules live in types, where validation happens, what the system deliberately doesn't do, and what the public surface hides.

## Synthesis decision

After a panel only, filled in at the merge: the base and why, what came from the other sketch, what was rejected and why, and the judge's verdict.

## Tradeoffs

One bullet each, "we accept X in exchange for Y", including anything that might look like an oversight.

## Alternatives

One to three other whole shapes, each with a line on why it lost, judged on what it would expose and hide. When the constraints forced the answer, say "this was the only workable shape because...".

## Open questions and risks

What the user must decide and risks to know before building, written as questions.

## First step

One sentence: the first thing to build after approval.
