#!/usr/bin/env bash
# Print check for the CV (see "Print layout" in AGENTS.md).
# Builds the site into a temporary directory, appends `@page { size: A4; }` to that copy only,
# prints the Czech, English and Polish CV in parallel with headless Chrome and reports, per page,
# the number of text lines and the first and last line. The CV must stay on three pages.
#
# Usage: scripts/print-cv.sh [output-dir]   (PDFs land in output-dir, default: a new temp dir)
# Requires: poetry, Google Chrome (macOS path below or $CHROME), pdfinfo and pdftotext (poppler).
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
OUT="${1:-$(mktemp -d)}"
CHROME="${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
PORT="${PORT:-8774}"
SITE="$(mktemp -d)"
PROFILES="$(mktemp -d)"   # one Chrome profile per language, so the instances do not share one
mkdir -p "$OUT"

(cd "$ROOT" && poetry run mkdocs build --strict -d "$SITE" 2>&1 | tail -1)
printf '\n@page { size: A4; }\n' >> "$SITE/assets/common.css"

python3 -m http.server "$PORT" --bind 127.0.0.1 --directory "$SITE" > /dev/null 2>&1 &
SERVER=$!
trap 'kill "$SERVER" 2>/dev/null; rm -rf "$SITE" "$PROFILES"' EXIT
sleep 1

pids=()
for lang in cs en pl; do
  rm -f "$OUT/cv-$lang.pdf"
  "$CHROME" --headless=new --user-data-dir="$PROFILES/$lang" --no-first-run \
    --no-pdf-header-footer --print-to-pdf="$OUT/cv-$lang.pdf" \
    "http://127.0.0.1:$PORT/$lang/cv/" > /dev/null 2>&1 &
  pids+=($!)
done
for pid in "${pids[@]}"; do wait "$pid"; done

for lang in cs en pl; do
  pdf="$OUT/cv-$lang.pdf"
  pages=$(pdfinfo "$pdf" | awk '/^Pages:/ {print $2}')
  echo "$lang: $pages pages"
  for n in $(seq 1 "$pages"); do
    text=$(pdftotext -f "$n" -l "$n" -layout "$pdf" - | grep -v '^[[:space:]]*$' || true)
    lines=$(printf '%s\n' "$text" | wc -l | tr -d ' ')
    first=$(printf '%s\n' "$text" | sed -n '1p' | sed 's/^ *//' | cut -c1-45)
    last=$(printf '%s\n' "$text" | sed -n '$p' | sed 's/^ *//' | cut -c1-45)
    echo "  page $n: $lines lines | starts: $first | ends: $last"
  done
done
echo "PDFs: $OUT"
