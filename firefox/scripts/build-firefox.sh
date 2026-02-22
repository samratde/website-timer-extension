#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/../.." && pwd)"
FIREFOX_DIR="$(cd "$(dirname "$0")/.." && pwd)"
OUT_DIR="$FIREFOX_DIR/build"

COMMON_FILES=(
  "background.js"
  "contentScript.js"
  "contentStyles.css"
  "options.html"
  "options.css"
  "options.js"
  "timeout.html"
  "timeout.css"
  "timeout.js"
)

rm -rf "$OUT_DIR"
mkdir -p "$OUT_DIR"
cp "$FIREFOX_DIR/manifest.json" "$OUT_DIR/manifest.json"

for file in "${COMMON_FILES[@]}"; do
  cp "$ROOT_DIR/$file" "$OUT_DIR/$file"
done

echo "Firefox build prepared at: $OUT_DIR"
echo "Load this manifest in Firefox: $OUT_DIR/manifest.json"
