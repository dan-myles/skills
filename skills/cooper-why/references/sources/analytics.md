# Source: product analytics

PostHog, Amplitude, a data warehouse, or whatever holds product events, feature flags, and experiments.

## Query

List or describe events, tables, and flags before querying; names vary. Bound every query to about 30 days either side of the merge.

1. Daily counts of the relevant event around the merge. A jump from zero suggests launch; a fall to zero suggests removal.
2. For a threshold, the distribution (median, p99, max) of the relevant property in the two weeks before the PR. A p99 matching the constant suggests the number came from data.
3. Flag and experiment exposure by variant around the PR date, and any recorded decision.
4. Query history for expensive queries behind a migration or rewrite.

## Traps

- An event existing shows someone cared, not that the code exists because of it. Pair it with a commit or PR.
- A volume jump may just be new instrumentation. Check for instrumentation PRs.
- A property may not have existed when the code was written.
- Data past retention is a gap, and derived tables lag.
- Never report from a table you haven't confirmed exists.

## Return

Per finding: type (event, flag or experiment, usage, query history), the exact table or insight and the query, the time window, a short numeric summary (counts, percentiles, first and last seen; no raw rows), how its timing lines up with the target, and how strong the link is.
