#!/usr/bin/env bash
# Mirror every skill on dan-myles/skills main into Dan's personal Capy Drive.
# Usage: sync.sh [--apply]   (without --apply it only prints the plan)
set -euo pipefail

repo="${CAPY_SYNC_REPO:-https://github.com/dan-myles/skills.git}"
ref="${CAPY_SYNC_REF:-main}"
drive="${CAPY_SYNC_DRIVE:-$HOME/.capy/drive/user-dan-myles/skills}"
org="${CAPY_SYNC_ORG:-$HOME/.capy/drive/org-gamestock-technologies-inc/skills}"
# Skills this repo publishes to the org Drive. Other org skills are only compared.
org_publish="${CAPY_SYNC_ORG_PUBLISH:-executor}"
apply=false
case "${1:-}" in
  --apply) apply=true ;;
  "") ;;
  *) echo "usage: sync.sh [--apply]" >&2; exit 2 ;;
esac

[ -d "$(dirname "$drive")" ] || { echo "no personal Drive at $(dirname "$drive")" >&2; exit 1; }
mkdir -p "$HOME/.capy/work" "$drive"
work="$(mktemp -d "$HOME/.capy/work/capy-sync.XXXXXX")"
trap 'rm -rf "$work"' EXIT

git clone -q --depth 1 --branch "$ref" "$repo" "$work/repo"
sha="$(git -C "$work/repo" rev-parse --short HEAD)"
mkdir "$work/src"
git -C "$work/repo" archive HEAD skills | tar -x -C "$work/src"
src="$work/src/skills"

published() { case " $org_publish " in *" $1 "*) return 0 ;; esac; return 1; }

added=() changed=() same=() removed=() org_same=() org_differs=() org_added=() org_changed=() org_owned=()
for dir in "$src"/*/; do
  name="$(basename "$dir")"
  [ -f "$dir/SKILL.md" ] || continue
  if published "$name"; then
    if [ ! -d "$org/$name" ]; then org_added+=("$name")
    elif diff -rq "$dir" "$org/$name" >/dev/null; then org_same+=("$name")
    else org_changed+=("$name"); fi
    org_owned+=("$name")
    continue
  fi
  if [ -d "$org/$name" ]; then
    org_owned+=("$name")
    if diff -rq "$dir" "$org/$name" >/dev/null; then org_same+=("$name"); else org_differs+=("$name"); fi
    continue
  fi
  if [ ! -d "$drive/$name" ]; then added+=("$name")
  elif diff -rq "$dir" "$drive/$name" >/dev/null; then same+=("$name")
  else changed+=("$name"); fi
done
for dir in "$drive"/*/; do
  [ -d "$dir" ] || continue
  name="$(basename "$dir")"
  if [ ! -f "$src/$name/SKILL.md" ] || [ -d "$org/$name" ] || published "$name"; then removed+=("$name"); fi
done

list() { local label="$1"; shift; printf '%-12s %3d  %s\n' "$label" "$#" "$*"; }
echo "source       $repo @ $ref ($sha)"
echo "drive        $drive"
list added "${added[@]+"${added[@]}"}"
list changed "${changed[@]+"${changed[@]}"}"
list removed "${removed[@]+"${removed[@]}"}"
list unchanged "${same[@]+"${same[@]}"}"
list org-added "${org_added[@]+"${org_added[@]}"}"
list org-changed "${org_changed[@]+"${org_changed[@]}"}"
list org-same "${org_same[@]+"${org_same[@]}"}"
list org-differs "${org_differs[@]+"${org_differs[@]}"}"

if ! $apply; then
  echo "dry run: rerun with --apply to write"
  exit 0
fi
for name in "${removed[@]+"${removed[@]}"}"; do rm -rf "${drive:?}/$name"; done
for name in "${added[@]+"${added[@]}"}" "${changed[@]+"${changed[@]}"}"; do
  rm -rf "${drive:?}/$name"
  cp -R "$src/$name" "$drive/$name"
done
for name in "${org_added[@]+"${org_added[@]}"}" "${org_changed[@]+"${org_changed[@]}"}"; do
  rm -rf "${org:?}/$name"
  cp -R "$src/$name" "$org/$name"
done
echo "applied: ${#added[@]} added, ${#changed[@]} changed, ${#removed[@]} removed; org: ${#org_added[@]} added, ${#org_changed[@]} changed at $sha"
