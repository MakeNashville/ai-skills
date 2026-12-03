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

# Shared card library: copy the sets and build the index the card maker browses.
# Fails the build if any set isn't valid card data.
mkdir -p "$out/library"
[ -d library ] && cp -R library/. "$out/library/"
python3 - "$out/library" <<'PY'
import json, pathlib, sys
root = pathlib.Path(sys.argv[1])
items = []
for p in sorted(root.rglob("*.json")):
    if p.name == "index.json":
        continue
    rel = p.relative_to(root)
    try:
        data = json.loads(p.read_text())
    except json.JSONDecodeError as e:
        sys.exit(f"library/{rel}: invalid JSON: {e}")
    cards = data.get("cards") if isinstance(data, dict) else data
    if not isinstance(cards, list) or not cards or not all(isinstance(c, dict) and c.get("type") for c in cards):
        sys.exit(f"library/{rel}: expected {{\"cards\": [...]}} with a type on every card")
    meta = data if isinstance(data, dict) else {}
    fallback = lambda s: s.replace("-", " ").title()
    items.append({
        "path": rel.as_posix(),
        "area": meta.get("area") or (fallback(rel.parts[0]) if len(rel.parts) > 1 else "Other"),
        "title": meta.get("title") or fallback(p.stem),
        "count": len(cards),
        "types": list(dict.fromkeys(c["type"] for c in cards)),
        "subjects": sorted({c.get("subject", "") for c in cards} - {""}),
    })
items.sort(key=lambda i: (i["area"].lower(), i["title"].lower()))
(root / "index.json").write_text(json.dumps(items, ensure_ascii=False))
PY
