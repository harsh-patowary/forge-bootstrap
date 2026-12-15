#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
source "$ROOT/lib/common.sh"

mkdir -p "$DOCS_DIR/generated"
OUT="$DOCS_DIR/generated/inventory.md"
OS_DESCRIPTION="$(. /etc/os-release && printf '%s' "$PRETTY_NAME")"

cat > "$OUT" <<EOF
# Inventory

Generated: $(date)

Hostname:
$(hostname)

User:
$(whoami)

Shell:
$SHELL

Kernel:
$(uname -r)

OS:
$OS_DESCRIPTION

Architecture:
$(uname -m)

EOF
