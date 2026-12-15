#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

source "$ROOT/lib/common.sh"

mkdir -p "$DOCS_DIR/generated"

for script in "$ROOT/scripts/docs/"*.sh
do
    bash "$script"
done

"$BOOTSTRAP_DIR/bin/forge" doctor > "$DOCS_DIR/generated/doctor.md"

echo
echo "Documentation updated."
