# Create

Write `verify` (or `verify-<app>`) for this repo and prove it before handing it over.

1. **Read the repo.** From the code, README, and scripts, settle these. Ask the user only what you can't observe.
   - **Surface.** The main thing a user touches (web UI, CLI or TUI, desktop or mobile app, API, library). Note the others.
   - **Run.** The dev command, ports, env vars, seed data, auth.
   - **Drive.** Use what the repo has first (Playwright or Cypress specs, expect scripts, a debug port, curl-able routes). Otherwise CDP for web and Electron, tmux or a PTY for a CLI or TUI, HTTP for a service. Prefer shell commands any agent can run over one harness's built-in tools.
   - **Observe.** Screenshots, accessibility snapshots, transcripts, response bodies, logs, exit codes, stored data.
   - **Isolate.** Whether two instances can run side by side. If not, the skill says so and refuses to drive an instance it didn't start.
2. **Get it running.** If it doesn't build or start, fix that or report exactly what's broken before writing anything. A missing asset the feature doesn't need may be created as marked verification scaffolding and removed in cleanup.
3. **Write `SKILL.md`.** Frontmatter: `name: verify` (or `verify-<app>`) and a `description` naming the app, the surface, and when to use it ("prove a change to <app>'s UI or CLI works"). Then these sections, no placeholders:
   - **Launch.** Exact command, ready signal, stop command. Reach a usable state from an empty data dir, migrations and seed data included. Ready is a signal after setup finishes (a log line, a prompt, a query returning seed data), not an open port or health check. For a short-lived CLI, build once and give each drive a fresh PTY or tmux session.
   - **Doctor.** One read-only check that this instance is worth driving: process up, right build, our port, auth works. Run it first and whenever something looks off.
   - **Drive.** This repo's real handles: accessible names and roles, data attributes, prompt strings, routes. Never coordinates or tab order.
   - **Evidence.** What to capture and where. Drive the real user path, not internal setters or test-only routes. Capture the action, the resulting state, and side effects (files, rows, messages). Mock only where production already isolates an external system. For a dry run, watch what it actually skips (files, network, git refs).
   - **Cleanup.** Stop what the run started and clear scratch state. Keep the evidence.
   - **Helpers.** Shipped scripts are executable, with how to call them.
4. **Seed the feature map.** `features/README.md` plus one file per user-facing feature, starting with the top three to five. Follow `references/feature-map-example/`. List every entry point a user has; proof through one doesn't cover the others. If seed data can't meet a journey's preconditions, the journey reports a failure with the reason in `Gotchas`. Never weaken a journey so it passes.
5. **Link it.** Create `.claude/skills/verify` as a relative symlink to `../../.agents/skills/verify` (same for `verify-<app>`).
6. **Prove it.** Follow the new skill as written: launch, doctor, drive one mapped feature, capture evidence, clean up, then check the evidence is still there. Fix what failed, cleaning up after every failed try. If you proved it in a stand-in (a container instead of a fresh VM, a local stack instead of a remote one), list every setup step the stand-in did that the real target won't. Those stay unverified until a run on the target covers them.
7. **Ship it.** Commit on a branch and open a PR per the repo's AGENTS.md, with the new file set and nothing else.

**Reply:** the surface and harness you chose and why, the features mapped, the proof run's evidence paths, what you couldn't reach and why, the PR link, and a pointer to `/cooper-verify maintain` for when the app changes. **Show:** the feature map with what the proof run covered.
