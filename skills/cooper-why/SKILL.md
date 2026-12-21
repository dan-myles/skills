---
name: cooper-why
disable-model-invocation: true
description: "Find out why code is the way it is: design rationale, why an option was picked, what caused a regression, postmortems, and where a threshold came from. Answers from the commits and PR discussions behind the code, and from tickets, docs, telemetry, errors, and analytics when that trail is thin, with citations and inferences marked. For how code behaves at runtime, use `cooper-how`."
---

# Why

Answer from the record, not the code. Read the commits and PR discussions that introduced the target and each later change (`git blame -L`, `git log --follow -p`, `gh pr view <n> --json body,comments,reviews`). Most code is the sum of several older decisions, so follow it back past the newest commit. When that trail is thin, look in the other sources the session reaches: tickets, docs, telemetry, error tracking, analytics.

Cite what the authors wrote. Mark your own inferences as inferences, and say what the record doesn't answer.

In T3 or Capy, present it as a rendered HTML page per `../cooper/references/visuals.md`: a timeline of the decisions with the evidence behind each. When the question leads into changing the code, end with **Keep**, **Change**, **Avoid**, **Risk**.
