---
name: personal-capy-sync
disable-model-invocation: true
description: "Sync Dan's skills repo (dan-myles/skills, main) into his personal Capy Drive, so Capy threads run the same skills as Claude Code and Codex. Mirrors every skill under skills/: adds new ones, updates changed ones, removes ones the repo dropped, publishes the org-wide ones (executor) to the GameStock org Drive, and leaves other org-owned skills alone. Manual-only: `$personal-capy-sync` in Capy, after pushing skill changes to main."
---

# Capy sync

The repo's `main` is the source. Dan's personal Capy Drive (`~/.capy/drive/user-dan-myles/skills/`) is a mirror of its `skills/` folder, and only this skill writes to it. Push first; uncommitted or unpushed edits don't sync.

1. Plan: `bash scripts/sync.sh` from this skill's folder (`~/.capy/drive/user-dan-myles/skills/personal-capy-sync/`). It clones `main` into `~/.capy/work`, then lists what's added, changed, removed, unchanged, and owned by the org Drive.
2. Apply: `bash scripts/sync.sh --apply`. Asking for the sync is the go-ahead, removals included, since the mirror follows the repo. Drive history keeps the old versions if one was wrong.
3. Check: run the plan again. It must show 0 added, 0 changed, 0 removed. If the Drive holds deletions because many files went missing at once, list them and publish them with `tools.drive.confirmDeletes`.
4. Org-wide skills: the ones in `org_publish` at the top of `scripts/sync.sh` (`executor`) go to `~/.capy/drive/org-gamestock-technologies-inc/skills/` on every apply, listed under `org-added` and `org-changed`, and never in the personal Drive. Other org skills (`ketchup`, `unslop`) are only compared. When one shows under `org-differs`, say so; copy it over, or add it to `org_publish`, only when Dan asks, since it changes the skill for everyone in the org.

A changed skill applies to threads started after the sync. This skill syncs itself, so an edit to it runs from the next sync on.

**Reply:** the commit synced, each added, changed, and removed skill by name, each org skill published, any `org-differs`, and the clean recheck.
