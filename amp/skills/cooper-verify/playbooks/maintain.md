# Maintain

Keep the repo's verify skill (`verify`, `verify-<app>`, or an older `cooper-verify-<app>`) true to the app, keeping its name and paths. Cover every feature from source and drive each live at least once. Edit only the skill's folder: `SKILL.md`, `features/`, and its scripts.

1. **Check the index.** Read `features/README.md` and list the folder. Fix missing, extra, duplicate, or dead entries.
2. **Read the source.** Start one read-only subagent per feature file, all at once, using `claude-opus-5-5` with `{effort: high}` on provider family `claudeAgent`, per [launch mechanics](../../cooper/references/delegation.md). Each returns a summary, source entry points, drift from the map with `file:line` (or "none"), and one recipe to drive it. They never drive the app or edit files.
3. **Reconcile.** Every feature file got a summary. Merge recipes that share an app state. Spot-check cited drift; don't re-prove clean results. Add surfaces from recent commits that the map lacks, only with a concrete source path.
4. **Drive it live,** even when the source looked clean. Follow the skill's Launch: one long-lived instance driven in order for a server or UI, a fresh session per drive for a short-lived CLI.
   - Run doctor before the first drive, on every fresh session, and after any failed drive. When doctor can't see the problem (a stuck UI on a healthy process), reset or relaunch.
   - Check evidence after every cleanup. Clean up after every failed try; on a shared instance, clean what the drive left, not the instance.
   - When doctor fails because the skill drifted, fix it and retry once, restarting only what the fix touched. A second failure means blocked.
   - A feature is unreachable only with the missing prerequisite (auth, entitlement, OS, outside state) and the route tried. A prerequisite the map doesn't mention is drift.
   - Re-drive every harness fix before it ships. Tear down after the last drive.
5. **Sort what you found.**
   - **Drift:** the map gets the user's view wrong or leaves something out. Fix the map.
   - **Harness gap:** the app works but the harness can't drive it. Fix the harness; helpers stay executable and documented.
   - **Product bug:** report it to the user, outside this PR.
6. **Finish with one outcome.**
   - **Clean.** Full coverage, nothing to fix. No branch, no PR.
   - **Changed.** One PR of proven fixes to the skill folder. Reread every changed file before opening it.
   - **Blocked.** Coverage couldn't finish or a fix couldn't ship safely. Say exactly what blocked it.

Keep run notes in a scratch folder, uncommitted.

**Reply:** the outcome, coverage per feature (source and live), drift fixed, harness gaps fixed, product bugs found, unreachable features with their prerequisites, and the PR link if any. **Show:** a grid of features against source and live coverage, drift and gaps marked.
