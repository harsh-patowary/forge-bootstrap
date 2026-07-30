#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$ROOT/lib/common.sh"

if [[ $# -eq 0 ]]; then
    cat <<EOF
Usage: forge install <module|all|core|dev|languages|framework|frameworks> [targets...]

Available modules:
$(module_list_all)
EOF
    exit 1
fi

modules=()

for requested in "$@"; do
    while IFS= read -r module; do
        [[ -n "$module" ]] && modules+=("$module")
    done < <(module_expand_target "$requested")
done

for module in "${modules[@]}"; do
    info "Installing $module"
    module_run_install "$module"
done