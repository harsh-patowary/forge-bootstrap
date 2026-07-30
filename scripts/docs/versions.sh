#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
source "$ROOT/lib/common.sh"
mkdir -p "$DOCS_DIR/generated"

OUT="$DOCS_DIR/generated/versions.md" 
cat > "$OUT" <<EOF
# Tool Versions

Git:
$(git --version)

Rust:
$(rustc --version 2>/dev/null || echo Not Installed)

Cargo:
$(cargo --version 2>/dev/null || echo Not Installed)

GCC:
$(gcc --version | head -1)

CMake:
$(cmake --version | head -1)

Python:
$(python3 --version)

Java:
$(java --version 2>/dev/null | head -1 || echo Not Installed)

Ghostty:
$(ghostty +version | head -1)

EOF

for module in $(module_list_v03); do
	printf '%s:\n' "$(module_label "$module")" >> "$OUT"
	if [[ "$module" == docker ]]; then
		if module_version "$module" 2>/dev/null; then
			module_version "$module" 2>/dev/null | sed -n '1,2p' >> "$OUT"
		else
			echo Not Installed >> "$OUT"
		fi
	else
		if module_version "$module" 2>/dev/null; then
			module_version "$module" 2>/dev/null >> "$OUT"
		else
			echo Not Installed >> "$OUT"
		fi
	fi
	printf '\n' >> "$OUT"
done
