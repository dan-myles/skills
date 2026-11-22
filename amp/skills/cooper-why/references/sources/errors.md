# Source: error tracking

Sentry, Rollbar, Bugsnag, or whatever records exceptions.

## Query

1. Find the organization and project.
2. Search issues by the exception types the target handles, its function or file name, and the error messages it checks for.
3. Per candidate: first seen, last seen, affected releases, and count over time. Match releases to the PR's merge date.
4. Open an event. Does the stack trace pass through the target, and do tags and breadcrumbs match what it guards against?
5. Check issue comments and links from the PR or commit.

## Traps

- AI root-cause summaries are hypotheses. Events and traces are the evidence.
- A rename can regroup an error into a new issue. If one ends abruptly, look for one starting.
- A release bundles many changes, and errors can stop for upstream reasons. Neither proves the target fixed it.
- "Resolved" can be clicked without any code change.
- Low counts may be sampling. Record the sample rate when unsure.

## Return

Per issue: ID and title, project, first and last seen, event count (and sample rate if known), affected releases, a short exact stack-trace excerpt showing the link, how its timing lines up with the target, a link, and any author notes.
