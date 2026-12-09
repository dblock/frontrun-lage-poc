#!/usr/bin/env bash
# Records coverage with a full run, changes one line in core, then shows what each package selects.
set -euo pipefail
cd "$(dirname "$0")"
[ -z "$(git status --porcelain)" ] || { echo "The working tree must be clean."; exit 1; }

echo "== Full run, records coverage in packages/*/.frontrun"
npx lage test --no-cache >/dev/null

change() { sed -i '' "$1" packages/core/src/index.js; }
selected() {
  for p in core app ui; do
    printf '%-5s ' "$p"
    (cd "packages/$p" && FRONTRUN_ONLY=likely npm test 2>&1 | grep -E "frontrun: running" | head -1) || true
  done
}

echo "== Change add() in core"
change 's/return a + b;/return a + b + 1;/'
selected
git checkout -q packages/core/src/index.js

echo "== Change clamp() in core"
change 's/Math.min(Math.max(n, min), max)/Math.max(Math.min(n, max), min)/'
selected
git checkout -q packages/core/src/index.js
