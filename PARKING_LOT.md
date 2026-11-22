# Parking lot

Where the Cooper work stands, for the next agent who picks it up. Read this before changing anything here.

## What this repo is

Dan's loadout, applied by the loadout CLI from this repository's `main` branch. `loadout.toml` is the deployment contract for every machine. `tags/development.toml` adds Cooper, Dispatch, and the coding tools on machines that locally select development: Stapler (the Mac Studio) and Paperclip. The MacBook Pro is base only. See `docs/operations.md` for setup.

All skill folders live under `skills/`, matching the Loadout starter.


Most of it is **Cooper**: Dan's agent persona and his software workflow, a set of `cooper-` skills. Cooper is a port of pstack, a Cursor plugin, rewritten in our own words and rebuilt for T3 Code.

Also here, outside Cooper:

- `personal-messaging`: automatically guides drafts and authorized messages to other people on Dan's behalf. Global, with distinct agent identity and Dan-draft modes.
- `unslop`: cuts AI tells from writing. Global and unprefixed on purpose.
- `personal-vaultwarden`: automatically discovers and uses the correct vault credential for an authorized task. Secure file input handles headless unlock; direct transfer keeps secrets out of model output. Lives with the CLI and local MCP in the development profile.
- `personal-loadout-programs`: automatically offers to declare a program in this loadout when one is installed and looks cross-machine, with the manager rules learned while declaring Tailscale, Claude Code, Codex, and T3 Code. Lives in the development profile, since the box never declares programs.
- `personal-restart-t3-thread`: restarts a T3 thread's provider session so it reloads MCP servers. It settles the thread, waits for the detach in T3's event log (read-only), unsettles it and sends the continuation. A thread restarting itself hands off to a temporary helper thread. Development profile. Requested by Dan through his agent, 2026-11-02, with automatic invocation so a thread can restart itself.
- `personal-tailscale-ssh`: automatically handles work on Dan's other machines through passwordless Tailscale SSH. Dan explicitly requested automatic invocation. Records verified stapler (the Mac Studio), Archie, and Paperclip accounts.
- `ketchup`: catches Dan up on a chat since his last message and lists every call waiting on him. Unprefixed like `unslop`, but manual-only. Ported from pstack's `ketchup` (2026-10-20).
- `personal-*`: Dan's one-off automations (GameStock PR review, Mercury receipts, Paper comment watch) and third-party skills Dan is trying out (`personal-anatomy`, from skills.wheresryan.sh/anatomy, MIT; `personal-taste`, Leon Lin's taste-skill v2 from github.com/Leonxlnx/taste-skill at f624f37, MIT; `personal-landing-page-design` and `personal-design-to-motion`, Elaya's ai-design-skills from github.com/elayadesign/ai-design-skills at a2735a3, MIT). Third-party skills are copied as is with only `name` changed (plus the manual-only flags) and keep their LICENSE. Every `personal-*` skill is manual-only except `personal-tailscale-ssh` (Dan's call, 2026-10-26), `personal-loadout-programs` (Dan's call, 2026-10-29), `personal-vaultwarden` (Dan's call, 2026-10-29), `personal-messaging` (Dan's call, 2026-10-30), and `personal-restart-t3-thread` (Dan's request, 2026-11-02).

## Status

Cooper and Dispatch run on Dan's real repos (CrabStock and GameStock each have a Dispatch). Watch real runs before adding more skills.

## Ground rules

- Port from pstack (and Matt Pocock's skills) in our own words. No Cursor-specific config and no license file. Credits live only in `README.md`, the human-facing intro, which names pstack, Matt Pocock's skills, and T3 Code at Dan's request.
- Cooper is built for T3 Code. Headless CLIs (`claude -p`, `codex exec`) are only a fallback.
- Every cooper- skill is manual-only. Cooper reads helpers and principles by path when a step names them.
- Explain to Dan with rendered visuals, and keep the text to what the visual doesn't say.
- Ask Dan with the question tool (`AskUserQuestion` in Claude Code and T3), the recommended option first. The confirm option is labeled **Send it**, and Dan types "send it" to approve. Cooper's rule is **How to ask** in `skills/cooper/SKILL.md`.
- Commit messages are short and lowercase (`add cooper-verify`, `cooper: add perf playbook`). Commit and push only when Dan asks.
- Never print or copy secrets. Credentials go through `personal-vaultwarden`.

## Cooper and Dispatch

Cooper is a software engineer and nothing else: no `cooper` or `cooper-*` skill mentions Dispatch. Dispatch is a pinned long-running T3 project thread scoped to one repo, with portable state under `.dispatch/<id>/`, and it owns everything about coordinating Coopers: the brief (`skills/dispatch/references/brief.md`), which carries the report-back instructions, and settling (`skills/dispatch/references/settling.md`). Cooper's own Orchestrate playbook can run Cooper worker threads too, but keeps no store; its kickoff carries the report-back line.

## Adding or renaming a skill

Do all of these together:

1. Create the folder under `skills/`. Its folder name and `name:` in `SKILL.md` frontmatter match.
2. `disable-model-invocation: true` in the frontmatter unless Dan explicitly requests automatic invocation, as for the automatic personal skills above.
3. `agents/openai.yaml` with the same name and `allow_implicit_invocation: false`, or `true` for an explicitly automatic skill.
4. Add `[skills.<name>] source = "skills/<name>"` to `tags/development.toml` for `cooper` and `cooper-*`, or `loadout.toml` for the requested non-coding set. Personal skills tied to coding-only tooling, such as `personal-vaultwarden`, belong in the development profile.
5. Run `loadout validate .` and `loadout plan --loadout .`, then commit and push only when Dan asks. Apply approved changes per `docs/operations.md`; do not hand-edit agent links.
6. Add it to the skills list in `skills/cooper-improve/SKILL.md`, and to `skills/cooper/SKILL.md` if Cooper uses it.
7. Run `unslop` on new prose.

## Cooper and Dispatch's home

Cooper saves grills to `~/.cooper/grills/`. Orchestrate keeps no store. Launch settings live directly at each launching step; scoped explicit user instructions may override a job. `cooper-models` upgrades those skill source declarations.

Dispatch owns `.dispatch/<id>/` inside one repository, never a global instance lookup. The store ID derives from the initial thread's exact ID; metadata separates that immutable identity from the current owner and generation. Markdown board, journal, decisions, briefs, reports and explicit Wayfinder maps are Git-shareable. Read `skills/dispatch/references/project-state.md` for the format, save/share and explicit takeover protocol, privacy exclusions, and inaccessible-worker recovery. Git is not a distributed lock. No silent adoption or concurrent writing to another owner's store is allowed.

## Map

**`cooper`**, the front door: `/cooper <goal>`. It sorts the task into one playbook in `skills/cooper/playbooks/`:

| Playbook | For | Ends at |
|---|---|---|
| Investigation | Explain mode: how or why something works. Diagnose mode: the cause of a leak, spin, hang, or glitch from a real capture. | An answer. No changes. |
| Bug | Wrong behavior made right. | A ready-for-review PR, babysat through CI and one AI review round; merged only if the repo's normal flow merges bug fixes. |
| Feature | New or different behavior. Design checkpoint before code. | A ready-for-review PR, babysat through CI and one AI review round, unmerged. |
| Refactor | Same behavior, better structure. Pins behavior first. | A ready-for-review PR, babysat through CI and one AI review round, unmerged. |
| Perf | Fix mode for one slowdown, Climb mode to push a metric over many kept-or-reverted tries. | A ready-for-review PR, babysat through CI and one AI review round, unmerged. |
| Prototype | Throwaway sketches to settle a design call. | A pick. No PR. |
| Open PR (sub-playbook) | The ending of Feature, Bug, Refactor, and Perf: check, commit, open ready for review, babysit. Also runs alone on request. | A ready-for-review PR. |
| Babysit (sub-playbook) | Getting a PR merge-ready: conflicts, review threads, CI, one AI review round. Waits with T3's `watch_pull_request`. Also runs alone on request. | Merge-ready. Never merges unless told. |
| Orchestrate | Work too big for one thread. The coordinating Cooper thread never writes code: it launches Cooper workers in their own worktrees with kickoffs that name their done evidence, runs a verifier per PR on the other model family, and keeps no store; state is what T3 and GitHub show. pstack's agentic Orchestrate, ported 2026-11-03. | Merge-ready PRs. |

Cooper babysits every PR he opens unless told not to, and replies to human reviewers without asking. Bot threads get a fix or a dismissal and are resolved without a reply (2026-11-03).

`skills/cooper/references/benchmark-checklist.md` vets every performance number. `skills/cooper/references/visuals.md` makes replies visual-first: in T3 Cooper draws most replies and every checkpoint as an HTML page (`html_preview`, then `html_render`) and keeps the text to what the picture doesn't say. Every playbook's Reply names what to **Show**.

**Helpers** Cooper runs from playbook steps:

- `cooper-how`: how code works.
- `cooper-why`: why it was built that way, from every evidence source.
- `cooper-architect`: two designers on different model families, a judge, a merged sketch.
- `cooper-blast-radius`: what a change breaks outside its diff, with its safety fact proven by running code.
- `cooper-grill`: settles the user's open calls before a schema, infrastructure, or other reserved change, or a one-way door; Cooper decides everything smaller (narrowed 2026-11-03). It maps the decisions as a tree, asks each round's ready questions with recommendations through the question tool, looks facts up instead of asking, and saves the result to `~/.cooper/grills/<slug>.md`. Cooper runs it as a Checkpoint in Feature, Bug, Refactor, Perf, and Orchestrate. Adapted from Matt Pocock's grilling skill.
- `cooper-no-comments`: Comment Sicko, a read-only subagent on the other family, lists every comment to kill; Cooper deletes them, fixes the code each `MUST KILL` flag blames, and encodes claimed constraints as types, tests, or lint without asking. Runs first at Review whenever a diff touches comments or suppressions. Ported from pstack's `no-comments` and its Comment Sicko agent, with the Sicko read-only so a child never edits Cooper's worktree.
- `cooper-sharpen`: rewrites a prompt so it asks for a deeper version of the task, not a bigger one, and hands back only the rewrite. Ported from pstack's `sharpen` as of 0.15.29, where it stopped doing the task itself.
- `cooper-verify`: writes and maintains a repo's own `verify` skill (committed in that repo at `.agents/skills/verify/`, symlinked from `.claude/skills/`). Cooper uses it when driving an app and only offers to create one.

**Principles**: 24 `cooper-principle-*` skills, one folder each so only the needed one loads. `skills/cooper/SKILL.md` lists them with triggers; standing rules and playbook steps cite them by short name.

**`cooper-models`** inventories hardcoded model/options/provider-family declarations in the actual launching skills, checks enabled T3 instances, and upgrades approved source sites and examples together. There is no runtime model registry or YAML override layer. `skills/cooper/references/delegation.md` owns transport and live provider-instance resolution. Preserve existing model choices until the user approves an upgrade; a disabled generic provider instance is not evidence its whole family is unavailable. See `docs/hardcoded-models-validation.md`.

**`cooper-improve`**, its own front door because it changes skills or repos, not product code:

- Reflect: Cooper reads a session itself and proposes skill edits (no subagents since 2026-11-22, like pstack's reflect).
- Eval: tests a skill change blind.
- Models: recommends source-declaration upgrades from session evidence. It does not apply them; cooper-models handles approved edits.
- Correct: makes a repo's repeated agent mistakes impossible (architecture, then types, then lint, then tests), proven against a real past mistake.

**`dispatch`** is the long-running project coordinator. Its existing `dispatch-*` setup/decompose/chase/digest structure and local event/report/explicit Wayfinder playbooks remain. The canonical board and running journal live in `.dispatch/<id>/`; the optional inline T3 board derives from Markdown, with Now, Backlog, What landed, Watch and links. New Wayfinder maps and decision resolutions live in the store, with optional tracker mirrors. Cooper workers notify the current exact Dispatch owner via T3 and never edit its store. See `docs/dispatch-t3-validation.md` for checks and limitations.

## Decisions and why

- **Historical, superseded 2026-10-29: every role had a model line since 2026-10-12.** Dan first kept lines to panels and judges, then asked to set every model up for success after comparing with pstack-t3, which resolves every role from a roles file. Still no named-model indirection and no single effort knob.
- **Superseded 2026-10-29: `models.yaml` was data, not Markdown.** Dan approved hardcoding each role's model/effort in its launching skill and retaining cooper-models to upgrade those source declarations. Existing user files stay untouched.
- **Principles are separate skills,** like pstack, so Cooper loads only the one a step needs. A single combined file was rejected.
- **Verify skills live in each repo.** Only the generator is global.
- **Auto-babysit, with review replies.** Dan wants PRs handed back merge-ready. Merging still needs his say-so.
- **Beads dropped (2026-11-02).** Dan rolled Dispatch and Cooper back from the shared Beads graph to the `.dispatch/<id>/` Git store, and dropped the `beads` program. The worker-merge policy that shipped with Beads went with it, so workers stop at merge-ready again. Later non-Beads work stays: the pstack updates, Coopers in worktrees, open Coopers in Now, and the final-list running count (now a `Live list:` line on `board.md`).
- **Running count from the final project-wide list (2026-11-02).** Dan, from GameStock's Dispatch, after a status missed a Cooper that resumed mid-pass: status and chase read the project's full live thread list at entry and again just before rendering, and the board states that final list's time. A partial or missing list makes the count a lower bound. Status stays read-only.
- **Coopers always in worktrees; open Coopers always in Now (2026-11-02).** Dan, from CrabStock's Dispatch: every Cooper launch gets its own T3 worktree, read-only investigations included, never the project root. Every unsettled Cooper, idle or waiting on him, shows in Now; the board counts open Coopers separately from those running.
- **Decided stays decided (2026-10-19).** In the CrabStock payment stack (#84–#94), workers redesigned around blockers without asking: Kafka swapped for Postgres polling when librdkafka wouldn't build, a provider fallback Dan had dropped, a split ledger, production's outflow cap set to 0, another service's infra edited during a restack. `skills/cooper/SKILL.md` now names the calls that stay Dan's (stored data shape, transport, providers, money values, other teams' infra, shared contracts, anything he already decided). Briefs carry DECIDED, Review runs a decision check on every diff, PRs list **Decisions made here**, and Orchestrate holds a departure as `needs-decision` with a gate. Everything outside that list stays Cooper's to decide, per the 2026-10-13 complaint that Cooper asked too much.
- **Adversarial review dropped (2026-11-03).** Lauren Tan posted that adversarial reviews are mostly a waste of tokens and that pstack would use `interrogate` less: reviewers lack the author's goal and nitpick, authors accept nearly everything, and rounds overcook PRs. Dan agreed. `cooper-adversarial-review` is deleted, and Review keeps the decision check, `cooper-no-comments`, and `cooper-blast-radius`, with each playbook's proof step running the change. Building through subagents stays: the lead holds the goal and reads their diff cold.
- **Verify per piece, review, then verify on the final code (2026-11-03).** Dan's Feature order: each subagent piece is checked before it's committed, Review runs next because its fixes change code, then one check of everything together on the final code feeds the Proof gallery. Any later fix, including a bot-review fix in Babysit, reruns that final check before it's pushed. Bug, Refactor, and Perf follow the same shape around their own baselines: Bug writes the regression test and watches it fail before the fix, Refactor checks every step against its pin and decides it's worth keeping before Review, and Perf measures every attempt. The aim is hand-off work: give Cooper a task and get back a ready PR. Only `cooper-grill` stops for Dan, so Bug's architect sketch, Refactor's multi-module Checkpoint, and Climb's stop-rule Checkpoint no longer wait for him.
- **Main playbooks ship their own PR (2026-11-03).** Dan wants to come back to a full PR. Feature, Bug, Refactor, and Perf now end in Open PR without being asked: a ready-for-review PR, never a draft, babysat through CI and exactly one AI review round. Babysit doesn't wait for bots to re-review fix pushes. Open PR and Babysit became sub-playbooks that also run alone.
- **Cleanup playbook dropped (2026-11-03).** Dan didn't use it.
- **Grill only for real changes (2026-11-03).** Dan doesn't want to be asked about small things. `cooper-grill` runs when work changes the schema, infrastructure, how services talk, providers, money, or a shared contract and the request leaves it open, or is a one-way door; size doesn't matter. Infrastructure joined the calls reserved for Dan. A Bug whose right behavior is unclear no longer grills; Cooper picks what the code, tests, and docs point to and names it in the PR.
- **One word for stopping: Checkpoint (2026-11-03).** Dan: "grill is also a checkpoint." A Checkpoint is any stop for him, and there are three kinds: a grill, Prototype's pick, and Babysit's high-stakes question. Feature's design stop for a product or taste call is now a grill too, and `cooper-architect` no longer waits on its own.
- **Grok Bots dropped (2026-11-03).** Dan stopped using them. Gone: `grokbot-fleet-control`, `grokbot-gs-crisp-support`, the `grokbot` machine layer and `grok-bot` agent, `tools/t3-grokbot-bridge`, and the second report path through Executor in Cooper's brief and settling rules.
- **Cooper knows nothing about Dispatch (2026-11-03).** Dan: "cooper is just a SWE." The brief and settling references moved from `skills/cooper/references/` to `skills/dispatch/references/`, and Dispatch's brief tells each worker how to report back. Cooper's skills, `cooper-improve` and `cooper-models` included, no longer name Dispatch.
- **Orchestrate keeps no state (2026-11-03).** Dan wants Cooper able to orchestrate threads without a store. Ported pstack's agentic Orchestrate: no `~/.bob-n-frank/orchestrate/` tables, heartbeat, or drain/resume commands. The picture is rebuilt from T3 threads and GitHub.
- **Bob leftovers and migration history removed (2026-11-03).** Grills moved to `~/.cooper/grills/`; the `bob-verify-*` fallback, rename notes, `.skills-manager/`, and the one-time validation and migration docs are gone. `docs/check-skills.py` replaced the two link checkers and checks every declared skill.
- **Proof goes on every PR (2026-11-03).** Dan wants the evidence on the PR. Open PR's Proof section posts the final check's proof: output as text, and for frontend changes only, screenshots and recordings with `gh --attach` (native since gh 2.99, tested on CrabStock #230), which stores them as GitHub attachments that need repo access on private repos. A Babysit fix posts its new proof as a comment. Rejected: secret gists, which GameStock agents had been improvising; anyone with the link can open them, and they live on a personal account. Per-repo verify skills stay offered, not auto-created.
- **PRs read visually first (2026-11-03).** Dan: a reviewer should open the PR and understand the change quickly and visually. The body now runs Why, Architecture diagram, Proof, then the text sections.
- **Every PR carries an architecture diagram (2026-11-03).** Dan's call. Open PR adds a Mermaid diagram (GitHub renders it natively) of what the PR modifies: services, stores, and queues for backend; routes, screens, components, and state for frontend; both, joined at the API, for full stack. Changed parts highlighted; checked with mermaid-cli before posting.
- **Investigation verifies (2026-11-03).** Explain mode runs something for each claim the answer rests on and shows the output, so every playbook has a verification step.
- **Worker threads are named for the work (2026-11-05).** Orchestrate and Dispatch title each worker thread like a good PR title, in plain words with no `cooper:` prefix. Orchestrate finds its workers again from its own thread history, not a title prefix.
- **Checkpoints catch the user up first (2026-11-05).** Every checkpoint opens with a catch-up the user can answer from alone: where the work is in the plan, the problem drawn with the real code and evidence, why it's their call, and what each option changes.
- **Worker threads run at high effort (2026-11-05).** Dispatch's workers and its Orchestrate coordinator moved from Opus 5.5 medium to high, matching Orchestrate's own workers.
- **Cooper ships to Amp as a workspace plugin (2026-11-07).** `amp/cooper-plugin/` holds the plugin (Cooper mode, model-pinned subagents, checkpoint dialogs, guardrails) and `amp/skills/` the Amp copy of Cooper's skills. The two copies stay in step by hand per `AGENTS.md`; loadout doesn't sync Amp. Auto-continue, status labels and quick actions, and the Ship prompt are deferred.

## Where we stopped

Ported: pstack's main skill and its Feature, Bug, Investigation, Refactor, Perf (with hillclimb and benchmark checklist), Prototype, Babysit, runtime and trace forensics (as Diagnose); `how`, `why`, `architect` (with `arena` folded in), `interrogate` (dropped 2026-11-03), `blast-radius`, `reflect`, eval, `correct`, `setup-pstack` (as `cooper-models`), `create-verification-skill` and `maintain-verification-skill` (as `cooper-verify`), all 24 principles, `no-comments` with Comment Sicko (as `cooper-no-comments`), `sharpen` (as `cooper-sharpen`), `ketchup`, and `unslop`.

**Next:** watch real runs of the hand-off playbooks (ready PR, one bot round, Checkpoints only through grill) and fix what they turn up through `/cooper-improve`.

**Parked, Dan unsure:**

- `figure-it-out` (a playbook for jobs no other playbook fits) and `show-me-your-work` (an auditable decision log). Refactor and Perf currently stop and propose a split when a job is too big.
- Run (pstack's Autonomous run), Shipping, Autopilot-stack, and Autopilot-full. Run and Shipping were ported, then removed on 2026-10-12 until needed; Orchestrate keeps its own Land step. Hold until Cooper has earned trust on watched runs. Autopilot-full merges on its own, which clashes with Cooper's never-merge rule.
- Pause safely and Session pickup. T3 threads already hold much of that context.
- Formal verification (pstack's `create-formal-verification-skill` and `maintain-formal-verification-skill`, added in 0.15.26 to 0.15.28). They prove one property of a risky piece of code (races, retries, leases, state machines) in every case within a bound, TLA+ by default, and leave a skill in the repo with a sync commit for upkeep. If ported, they'd become two more `cooper-verify` playbooks. Parked 2026-10-19: not needed yet.

**Skipped on purpose:** `automate-me` (one-time use), `swarm` (T3 delegation covers it), `tdd` (the Bug playbook and `cooper-principle-test-behavior-not-implementation` cover it), `teach` and `recall` (`cooper-how`, `cooper-why`, and T3 history cover them), `bro` (its one line is inlined in `ketchup`), `poteto-help`, `technical-writing`, `typescript-best-practices`, `make-bot-ui`, Visual parity, Worktree cleanup, and Multi-phase plan.

## PostHog's lessons, parked (2026-10-14)

PostHog posted 38 lessons from building their AI products ([thread](https://x.com/posthog/status/2109706421919248499)). The full comparison with Cooper is in [this doc](https://claude.ai/code/artifact/0b8b1ab0-eb10-4142-a150-053caffbd604). Ranked takeaways, none built yet:

1. **Freeze features and run Cooper on real work.** Watch a few real runs end to end before adding more skills. (Habit; matches **Next** above.)
2. **Turn failures into evals.** `cooper-improve reflect` saves each bad session as a case, and `cooper-improve eval` replays the cases before a skill change ships.
3. **Count lookups as missing skills.** Add a line to REPORT in `skills/dispatch/references/brief.md` for what the thread had to look up or wished it had.
4. **Cut subagents back to where they pay.** PostHog keeps readers on the parent model to share its cache. Dan doesn't mind either way, so the read-only roles keep Sonnet in their launch declarations.
5. **Cost per thread.** Report tokens and dollars per thread so Dispatch can show spend.
6. **Keep the harness thin.** Fewer rules in prompts, more of the model's own judgment. (Habit.)
7. **Drift check after merges.** Flag skills that name files, flags, or tools that no longer exist. `docs/check-skills.py` already catches broken relative links.
8. **Worked examples.** Add one short real run to each playbook.

#3 and #5 are the cheapest to build, as two new REPORT lines plus a Dispatch roll-up.

## Known gaps

- The model picks came from research on 2026-10-12 (benchmarks, speed, pstack-t3's defaults). Recheck the hardcoded choices with `/cooper-models` as T3 capabilities and session evidence change; no model upgrade follows from catalog availability alone.
- T3 issues tracked by the launch guidance; failures remain visible gates rather than reasons to switch transport:
  - #16808: `delegate_task` fails with `parent_not_active` from a background subagent.
  - #17548: a child's settle hook runs in the parent's worktree.
  - #17809: background subagents stay "Running".
  - PR #16595: an options override replaces the inherited options instead of merging with them.
- Babysit outside T3 falls back to `gh pr checks --watch`, which blocks the session.

## Porting source

pstack lives in `github.com/cursor/plugins` under `pstack/`. A clone was at `/tmp/cursor-plugins` and may be gone; clone it again to keep porting. Ported from `d73344b` (2026-10-09); updates to the skills we ported were brought over through `99743e9` on 2026-10-15 (four principles restated as reasoning, `correct`'s test step, `cooper-verify` readiness, Cleanup's base branch, Orchestrate's one-stacker rule). Reviewed through `88d4751` (0.15.29) on 2026-10-20, which brought `sharpen` and `ketchup` over. Reviewed through `ae5650f` (0.15.36) on 2026-11-02 and brought over: the goal restated in Cooper's first message, briefs, PR Why and final reply (pstack's `in-your-own-words`, inlined); Explain the Number's decision before measuring; interrogate's run-proven findings into `cooper-adversarial-review`; Orchestrate's drift, stall and late-worker rules; updating from the base on a known concurrent change; wording-only heads keep their verdict. Skipped `statechart` (TLA+ charts, parked with formal verification), `ketchup-video`, model-fallback chains, and Cursor-only fixes. Checked again on 2026-11-03: `main` was still at `ae5650f`. To catch up again, diff from `ae5650f` and take only changes to skills we already have. Its main skill is `skills/poteto-mode/` and its playbooks are under `skills/poteto-mode/playbooks/`. Prior art for running pstack inside T3: `github.com/uzairansaruzi/p3-stack`.
