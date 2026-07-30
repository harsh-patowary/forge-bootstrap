#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
source "$ROOT/lib/common.sh"

mkdir -p "$DOCS_DIR/generated"
OUT="$DOCS_DIR/generated/hardware.md"

cat > "$OUT" <<EOF
# Hardware

$(lscpu)

---

$(free -h)

---

$(lsblk)

EOF
