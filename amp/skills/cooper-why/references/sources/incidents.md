# Angle: incidents

An extra lens for every investigator when the target looks defensive (null checks, retries, timeouts, rate limits, feature flags, resource guards). In your own source, look for:

- **Git and PRs:** "fix for incident", "add guard", or a revert followed by "re-apply with…"
- **Tickets:** labels such as `incident`, `sev-*`, `postmortem`, `reliability`, and postmortem action items
- **Docs:** postmortems naming the file, feature, or error string
- **Telemetry:** incident records, and dashboards or monitors created as follow-ups
- **Error tracking:** issues whose first-seen to last-seen window brackets the PR, with traces through the target
- **Product analytics:** user-facing error events that spike during the incident and drop after the fix

Read the full postmortem; its action items usually map to code changes. Note the incident ID so it can be matched across sources.
