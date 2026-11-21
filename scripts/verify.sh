#!/bin/bash
# Canonical project verification gate for skillrouter.
# Works directly from the terminal (exits non-zero on failure) and as a Claude Code Stop hook (exits 2 on failure).
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# Detect Claude Code Stop hook JSON on stdin when non-TTY
IS_HOOK=0
if [ ! -t 0 ]; then
  INPUT="$(cat || true)"
  if [ -n "$INPUT" ]; then
    IS_HOOK=1
    STOP_ACTIVE="$(printf '%s' "$INPUT" | python3 -c "import json,sys; print(str(json.load(sys.stdin).get('stop_hook_active', False)).lower())" 2>/dev/null || echo false)"
    if [ "$STOP_ACTIVE" = "true" ]; then
      exit 0
    fi
  fi
fi

cd "$REPO_ROOT"
if npm run build && node scripts/test.mjs && npm run check:release; then
  exit 0
else
  echo "skillrouter verify.sh failed: fix build/test/check:release before finishing." >&2
  if [ "$IS_HOOK" = "1" ]; then
    exit 2
  fi
  exit 1
fi
