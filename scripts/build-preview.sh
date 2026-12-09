#!/bin/sh
# Renders scripts/preview.svg to preview.png (1280x800) with macOS Quick Look and sips.
set -e
cd "$(dirname "$0")/.."
out=$(mktemp -d)
qlmanage -t -s 1280 -o "$out" scripts/preview.svg >/dev/null 2>&1
sips --cropToHeightWidth 800 1280 "$out/preview.svg.png" --out preview.png >/dev/null
rm -rf "$out"
echo "wrote preview.png"
