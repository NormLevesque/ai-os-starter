#!/usr/bin/env bash
# A half-built setup: their own instructions and notes, nothing from the starter. Run only with --scaffold.
set -euo pipefail
cat > MY-INSTRUCTIONS.md <<'X'
# My instructions (sentinel-7f3a)
- Always give me every option you can think of, with no recommendation. I like to decide fresh.
- Call me Dana.
- My big goal this year: open a second bakery location.
X
mkdir -p notes
cat > notes/ideas.md <<'X'
# Ideas (sentinel-91c2)
- Sourdough subscription box.
X
