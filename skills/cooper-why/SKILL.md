---
name: cooper-why
disable-model-invocation: true
description: "Find out why code is the way it is: design rationale, why an option was picked, what caused a regression, postmortems, and where a threshold came from. Searches every evidence source the session can reach (git and PRs, tickets, docs, telemetry, error tracking, analytics) in parallel and returns a cited answer that separates fact from inference. For how code behaves at runtime, use `cooper-how`."
---

# Why

Keep what the record says apart from what you infer, per `references/confidence.md`.

## 1. Pin down the target and the question

If the target is vague, infer it from the conversation, say in one line what you picked, and continue.

## 2. Anchor it in the code

Collect file paths and line ranges, key symbols, recent commits on the target, PR numbers, and ticket IDs from commits and PR bodies.

```bash
git blame -L <start>,<end> <file>
git log --oneline -20 -- <file>
git log --follow -p -- <file>
git log -1 --format=%B <commit>
gh pr view <n> --json title,body,author,mergedAt,labels,closingIssuesReferences,comments,reviews
```

## 3. Investigate in parallel

Sort the tools and MCP servers this session can reach into sources:

| Source | Tends to explain | Guide |
|---|---|---|
| Git and PRs (always available) | Rationale written at review time | `references/sources/git.md` |
| Tickets | The product or business reason | `references/sources/tickets.md` |
| Docs | Design reasoning written before the code | `references/sources/docs.md` |
| Telemetry | Production conditions the code reacts to | `references/sources/telemetry.md` |
| Error tracking | Exceptions behind defensive code | `references/sources/errors.md` |
| Product analytics | Usage, experiments, where a number came from | `references/sources/analytics.md` |

Start one investigator subagent per reachable source using `claude-opus-5-5` with `{effort: high}` on provider family `claudeAgent`, all at once, per [launch mechanics](../cooper/references/delegation.md). Give each `references/investigator.md`, its source's guide, the anchor, and the question. Add `references/sources/incidents.md` when the target looks defensive (null checks, retries, timeouts, rate limits, feature flags, resource guards). Investigators get your tool access, including MCP servers, and must not write or change anything.

Skip a source only when no tool reaches it (a coverage gap) or it's provably irrelevant, such as telemetry for a build script. "Probably irrelevant" is not enough. List each skip and its reason in the answer.

Rarely, when the target is one small commit whose PR fully answers the question, answer directly and say why the other sources wouldn't add anything.

Without subagents, work through the sources yourself one at a time with the same guides.

## 4. Synthesize

Start one synthesizer subagent using `claude-opus-5-5` with `{effort: high}` on provider family `claudeAgent`, with the same tool access so it can spot-check citations. Give it every investigator's findings (empty and skipped included), the anchor, the question, `references/confidence.md`, and `references/synthesizer.md`.

## 5. Present

Give the user the synthesizer's answer in its structure. You may tighten it or add conversation context, but don't change its confidence wording.

In T3, present it as a rendered HTML page per `../cooper/references/visuals.md`, never as text alone: a timeline of the decisions and the evidence behind each, with its confidence marked.

When the question leads into changing the code, end with a short plan input under **Keep**, **Change**, **Avoid**, **Risk**.

Most code is the sum of several older decisions, not just the newest commit. Follow it back.
