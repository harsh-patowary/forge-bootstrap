#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$ROOT/lib/common.sh"

info "Forge Initialization"
echo

steps=(
    bootstrap
    deploy
    doctor
    benchmark
    docs
)

for step in "${steps[@]}"; do
    info "Running forge $step"
    "$ROOT/bin/forge" "$step"
    echo
done

success "Forge initialization completed successfully."
