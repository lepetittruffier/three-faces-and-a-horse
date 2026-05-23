#!/usr/bin/env bash
# SHIP.sh — one-line redeploy of the art piece to GitHub Pages.
#
# Usage (from anywhere):
#   bash work/projects/three-faces-and-a-horse/deploy/SHIP.sh
#
# What it does:
#   1. Pulls the latest source from deliverables/triple-portrait.html
#   2. Copies it to index.html in this deploy folder
#   3. Commits + pushes to the GitHub Pages repo
#   4. GH Pages rebuilds automatically (~30-60s)
#
# Live URL (after first deploy + Pages enable):
#   https://lepetittruffier.github.io/three-faces-and-a-horse/

set -euo pipefail

# Resolve script location regardless of cwd
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_FILE="$SCRIPT_DIR/../deliverables/triple-portrait.html"
TARGET_FILE="$SCRIPT_DIR/index.html"

if [ ! -f "$SOURCE_FILE" ]; then
  echo "✗ Source not found: $SOURCE_FILE"
  exit 1
fi

# Hash check — bail early if nothing changed
if [ -f "$TARGET_FILE" ] && cmp -s "$SOURCE_FILE" "$TARGET_FILE"; then
  echo "✓ No changes since last deploy. Source matches index.html."
  exit 0
fi

echo "→ Copying source to deploy folder…"
cp "$SOURCE_FILE" "$TARGET_FILE"

cd "$SCRIPT_DIR"

if [ ! -d ".git" ]; then
  echo "✗ No .git in deploy folder. Run initial setup first (see README.md)."
  exit 1
fi

echo "→ Committing + pushing…"
git add index.html
git commit -m "ship: update triple-portrait — $(date +%Y-%m-%d_%H:%M)"
git push origin main

echo ""
echo "✓ Shipped. GitHub Pages rebuilds in ~30-60s."
echo "  Live: https://lepetittruffier.github.io/three-faces-and-a-horse/"
