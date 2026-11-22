# Source: telemetry

Datadog, Honeycomb, Grafana, an OpenTelemetry backend, or whatever holds metrics, traces, and logs.

## Query

1. The owning service and its dependencies.
2. Dashboards and monitors. A monitor threshold matching the code's limit often answers "why N?"
3. Metrics near the target: a spike before the merge, stable after.
4. Logs by symbol, error string, or feature, within about 30 days either side of the change. Count matches; don't dump them.
5. Traces for timeouts, retries, slow paths, and cross-service behavior.
6. Incidents shortly before defensive code was added.

## Traps

- Timing isn't cause. Check other PRs in the same window, and pair telemetry with a commit or PR date before claiming cause.
- Missing data past retention is a gap, not "nothing happened".

## Return

Per item: type (dashboard, monitor, metric, log pattern, trace, incident), name, link or ID, owner and dates, the exact condition, query, or quote, and how strongly it connects to the target.
