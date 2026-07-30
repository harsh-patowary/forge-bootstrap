#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$ROOT/lib/common.sh"

mkdir -p "$DOCS_DIR/generated"

doc_init() {
    OUT="$DOCS_DIR/generated/$1.md"
}
