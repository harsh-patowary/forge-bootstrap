#!/usr/bin/env bash

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$ROOT/lib/common.sh"

info "Checking CLI tools"

tools=(
    eza
    batcat
    fdfind
    rg
    zoxide
    btop
)

for tool in "${tools[@]}"; do
    if command -v "$tool" >/dev/null 2>&1; then
        success "$tool"
    else
        warn "$tool is missing"
    fi
done
