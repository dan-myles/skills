#!/usr/bin/env bash
# Mirror every skill on dan-myles/skills main into Dan's personal Capy Drive.
# Usage: sync.sh [--apply]   (without --apply it only prints the plan)
set -euo pipefail

repo="${CAPY_SYNC_REPO:-https://github.com/dan-myles/skills.git}"
ref="${CAPY_SYNC_REF:-main}"
drive="${CAPY_SYNC_DRIVE:-$HOME/.capy/drive/user-dan-myles/skills}"
org="${CAPY_SYNC_ORG:-$HOME/.capy/drive/org-gamestock-technologies-inc/skills}"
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

added=() changed=() same=() removed=() org_same=() org_differs=()
for dir in "$src"/*/; do
  name="$(basename "$dir")"
  [ -f "$dir/SKILL.md" ] || continue
  if [ -d "$org/$name" ]; then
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
  if [ ! -f "$src/$name/SKILL.md" ] || [ -d "$org/$name" ]; then removed+=("$name"); fi
done

list() { local label="$1"; shift; printf '%-12s %3d  %s\n' "$label" "$#" "$*"; }
echo "source       $repo @ $ref ($sha)"
echo "drive        $drive"
list added "${added[@]+"${added[@]}"}"
list changed "${changed[@]+"${changed[@]}"}"
list removed "${removed[@]+"${removed[@]}"}"
list unchanged "${same[@]+"${same[@]}"}"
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
echo "applied: ${#added[@]} added, ${#changed[@]} changed, ${#removed[@]} removed at $sha"
