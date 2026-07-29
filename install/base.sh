#!/usr/bin/env bash

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$ROOT/lib/common.sh"

info "Checking base packages"

packages=(
    git
    curl
    wget
    unzip
    build-essential
)

missing=()

for pkg in "${packages[@]}"; do
    dpkg -s "$pkg" &>/dev/null || missing+=("$pkg")
done

if [ ${#missing[@]} -eq 0 ]; then
    success "Base packages already installed."
else
    warn "Missing: ${missing[*]}"
    sudo apt update
    sudo apt install -y "${missing[@]}"
fi
