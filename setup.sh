#!/usr/bin/env bash
# Clone the immersion-learning-tools child repos next to this file (see repos.txt), and turn on
# their pre-push hook (core.hooksPath = .githooks) where the repo has one.
# Repos that are already present are left alone apart from that; pass --pull to fast-forward them.
#
#   ./setup.sh            clone missing repos over HTTPS (uses gh/git credentials)
#   ./setup.sh --ssh      clone over SSH instead
#   ./setup.sh --pull     also `git pull --ff-only` repos that already exist
set -euo pipefail

cd "$(dirname "$0")"

protocol=https
pull=0
for arg in "$@"; do
  case "$arg" in
    --ssh) protocol=ssh ;;
    --pull) pull=1 ;;
    -h|--help) sed -n '2,8p' "$0"; exit 0 ;;
    *) echo "unknown option: $arg" >&2; exit 2 ;;
  esac
done

url_for() {
  if [[ $protocol == ssh ]]; then echo "git@github.com:$1.git"; else echo "https://github.com/$1.git"; fi
}

failed=()
while read -r dir repo branch; do
  [[ -z ${dir:-} || $dir == \#* ]] && continue
  if [[ -d $dir/.git ]]; then
    if (( pull )); then
      echo "==> $dir: pulling"
      git -C "$dir" pull --ff-only || failed+=("$dir")
    else
      echo "==> $dir: already cloned"
    fi
  elif [[ -e $dir ]]; then
    echo "==> $dir: exists but is not a git repo, skipping" >&2
    failed+=("$dir")
  else
    echo "==> $dir: cloning $repo ($branch)"
    git clone --branch "$branch" "$(url_for "$repo")" "$dir" || failed+=("$dir")
  fi
done < repos.txt

while read -r dir _; do
  [[ -z ${dir:-} || $dir == \#* ]] && continue
  if [[ -f $dir/.githooks/pre-push ]] && [[ $(git -C "$dir" config core.hooksPath || true) != .githooks ]]; then
    git -C "$dir" config core.hooksPath .githooks
    echo "==> $dir: pre-push hook enabled"
  fi
done < repos.txt

if (( ${#failed[@]} )); then
  echo
  echo "Failed: ${failed[*]}" >&2
  echo "Note: mineki is private — check you have access and are logged in (gh auth login)." >&2
  exit 1
fi
echo
echo "Done. Start agent sessions from $(pwd)."
