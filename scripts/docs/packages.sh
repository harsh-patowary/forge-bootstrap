#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
source "$ROOT/lib/common.sh"

mkdir -p "$DOCS_DIR/generated"

OUT="$DOCS_DIR/generated/packages.md"

cat > "$OUT" <<EOF
# Package Manifests

## Base

$(cat "$BOOTSTRAP_DIR/packages/base.txt")

## CLI

$(cat "$BOOTSTRAP_DIR/packages/cli.txt")

EOF
