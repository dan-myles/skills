# Source: tickets

Linear, Jira, GitHub Issues, or whatever tracker the session reaches.

## Query

1. Every ticket ID from commits and PR bodies, comments included.
2. Keyword search on the feature name, key symbols, and the business term, a few phrasings each.
3. Parent issues and projects, with attached specs. The parent often holds the reason.
4. Labels and milestones (`incident-followup`, `compliance`, `perf-regression`, deadlines).

## Traps

- Tickets get reopened with new goals. Read the whole history.
- Compare ticket dates with when the code shipped.
- Follow "duplicate of" links to the original.
- No access is a gap. Record it.

## Return

Per ticket: ID and title, the motivation quoted exactly, labels, parent and project, author, created and closed dates, and a link.
