---
name: personal-capy-sync
disable-model-invocation: true
description: "Sync Dan's skills repo (dan-myles/skills, main) into his personal Capy Drive, so Capy threads run the same skills as Claude Code and Codex. Mirrors every skill under skills/: adds new ones, updates changed ones, and removes ones the repo dropped. Never touches the org Drive. Manual-only: `$personal-capy-sync` in Capy, after pushing skill changes to main."
---

# Capy sync

The repo's `main` is the source. Dan's personal Capy Drive (`~/.capy/drive/user-dan-myles/skills/`) is a mirror of its `skills/` folder, and only this skill writes to it. Push first; uncommitted or unpushed edits don't sync.

1. Plan: `bash scripts/sync.sh` from this skill's folder (`~/.capy/drive/user-dan-myles/skills/personal-capy-sync/`). It clones `main` into `~/.capy/work`, then lists what's added, changed, removed, and unchanged.
2. Apply: `bash scripts/sync.sh --apply`. Asking for the sync is the go-ahead, removals included, since the mirror follows the repo. Drive history keeps the old versions if one was wrong.
3. Check: run the plan again. It must show 0 added, 0 changed, 0 removed. If the Drive holds deletions because many files went missing at once, list them and publish them with `tools.drive.confirmDeletes`.
4. Every skill in this repo is personal. Org-wide skills (such as `executor`) live only in the GameStock org Drive, edited there; this skill never reads or writes it.

A changed skill applies to threads started after the sync. This skill syncs itself, so an edit to it runs from the next sync on.

**Reply:** the commit synced, each added, changed, and removed skill by name, and the clean recheck.
