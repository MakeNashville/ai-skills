#!/bin/sh
# Assemble the GitHub Pages site: card maker at the root, voice guide under /voice/.
# Usage: scripts/build-site.sh [output-dir]   (default: _site)
set -eu
cd "$(dirname "$0")/.."
out="${1:-_site}"
rm -rf "$out"
mkdir -p "$out"
out="$(cd "$out" && pwd)"

cp -R cards/. "$out/"
cp -R voice "$out/voice"

# Plain-text guide for any AI: SKILL.md without its Claude-only frontmatter.
awk 'NR == 1 && /^---$/ { fm = 1; next } fm && /^---$/ { fm = 0; skip = 1; next } fm { next } skip && /^$/ { skip = 0; next } { skip = 0; print }' \
  skills/voice-of-make-nashville/SKILL.md > "$out/voice.txt"

# Card-writing prompt for any AI, pasted output goes straight into the card maker.
cp skills/makerspace-signage-cards/references/card-data-format.md "$out/card-prompt.txt"

# Skill bundle for uploading to Claude.ai.
(cd skills && zip -qrX "$out/voice-of-make-nashville.zip" voice-of-make-nashville -x '*.DS_Store')
