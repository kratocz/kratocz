#!/usr/bin/env bash
# Deploy check (see "Deployment" in AGENTS.md).
# Waits until the GitHub Actions run for the current HEAD finishes and, when a text is given,
# checks that every given live page contains it. Exits non-zero when HEAD is not pushed, the run did
# not succeed within five minutes, or the text is missing on any page.
#
# Usage: scripts/wait-deploy.sh [text] [page-path...]
#   text       string the live page must contain (optional)
#   page-path  one or more paths on https://krato.cz, default /cs/cv/
# Requires: gh (authenticated), curl.
set -euo pipefail

cd "$(dirname "$0")/.."
TEXT="${1:-}"
if [ "$#" -gt 1 ]; then PAGES=("${@:2}"); else PAGES=(/cs/cv/); fi
SHA="$(git rev-parse HEAD)"

if [ "$SHA" != "$(git rev-parse origin/main)" ]; then
  echo "HEAD ${SHA:0:7} is not origin/main: push first" >&2
  exit 1
fi

state=""
for _ in $(seq 1 30); do
  state="$(gh run list -L 10 --json headSha,status,conclusion \
    -q ".[] | select(.headSha==\"$SHA\") | .status+\" \"+.conclusion" | head -1)"
  case "$state" in completed*) break ;; esac
  sleep 10
done
echo "run for ${SHA:0:7}: ${state:-not found}"
[ "$state" = "completed success" ] || exit 1

if [ -n "$TEXT" ]; then
  missing=0
  for page in "${PAGES[@]}"; do
    count="$(curl -s "https://krato.cz$page" | grep -c -F -- "$TEXT" || true)"
    echo "live $page: $count line(s) contain \"$TEXT\""
    [ "$count" -gt 0 ] || missing=1
  done
  [ "$missing" -eq 0 ] || exit 1
fi
