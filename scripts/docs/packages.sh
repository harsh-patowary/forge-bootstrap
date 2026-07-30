#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
source "$ROOT/lib/common.sh"

mkdir -p "$DOCS_DIR/generated"

OUT="$DOCS_DIR/generated/packages.md"

append_manifest() {
	local title="$1"
	local manifest="$2"

	{
		printf '## %s\n\n' "$title"
		cat "$manifest"
		printf '\n\n'
	} >> "$OUT"
}

cat > "$OUT" <<EOF
# Package Manifests

EOF

append_manifest "Base" "$BOOTSTRAP_DIR/packages/base.txt"
append_manifest "CLI" "$BOOTSTRAP_DIR/packages/cli.txt"
append_manifest "Development" "$BOOTSTRAP_DIR/packages/dev.txt"

for module in $(module_list_all); do
	append_manifest "$(module_label "$module")" "$(module_manifest_path "$module")"
done
