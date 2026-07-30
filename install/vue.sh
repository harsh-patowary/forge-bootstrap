#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$ROOT/lib/common.sh"

PACKAGE="create-vue"

export PATH="$HOME/.local/bin:$PATH"

if command -v create-vue >/dev/null 2>&1; then
    success "Vue: $(module_version vue)"
    exit 0
fi

info "Installing Vue tooling"

npm install -g --prefix "$HOME/.local" "$PACKAGE"

success "Vue: $(module_version vue)"