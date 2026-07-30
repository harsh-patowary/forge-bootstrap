#!/usr/bin/env bash

set -euo pipefail


CONFIG="$ROOT/config/forge.conf"

if [[ ! -f "$CONFIG" ]]; then
    echo "Forge configuration not found."
    exit 1
fi

source "$CONFIG"

source "$ROOT/lib/modules.sh"




BLUE="\033[1;34m"
GREEN="\033[1;32m"
YELLOW="\033[1;33m"
RED="\033[1;31m"
NC="\033[0m"

info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

success() {
    echo -e "${GREEN}[ OK ]${NC} $1"
}

warn() {
    echo -e "${YELLOW}[WARN]${NC} $1"
}

die() {
    echo -e "${RED}[FAIL]${NC} $1"
    exit 1
}

require_command() {
    command -v "$1" >/dev/null 2>&1 || die "$1 is not installed."
}

install_manifest() {
    local manifest="$1"

    if [[ ! -f "$manifest" ]]; then
        die "Manifest not found: $manifest"
    fi

    local missing=()

    while IFS= read -r package || [[ -n "$package" ]]; do
        [[ -z "$package" || "$package" =~ ^# ]] && continue

        if ! dpkg -s "$package" >/dev/null 2>&1; then
            missing+=("$package")
        fi
    done < "$manifest"

    if [[ ${#missing[@]} -eq 0 ]]; then
        success "$(basename "$manifest"): already satisfied."
        return
    fi

    info "Installing packages from $(basename "$manifest")"

    sudo apt update
    sudo apt install -y "${missing[@]}"

    success "$(basename "$manifest") installed."
}
