#!/usr/bin/env bash
# Compile diagrams/*.d2 into docs/assets/diagrams/<name>_{light,dark}.svg
# Logos are remote URLs in the .d2 files: D2 downloads and embeds them at render time.
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
out="$root/docs/assets/diagrams"
mkdir -p "$out"

shopt -s nullglob
for src in "$root"/diagrams/*.d2; do
  name="$(basename "$src" .d2)"
  d2 --layout elk --theme 0 "$src" "$out/${name}_light.svg"
  d2 --layout elk --theme 200 "$src" "$out/${name}_dark.svg"
done
