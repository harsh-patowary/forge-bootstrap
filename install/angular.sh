#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$ROOT/lib/common.sh"

PACKAGE="@angular/cli"

export PATH="$HOME/.local/bin:$PATH"

if command -v ng >/dev/null 2>&1; then
    success "Angular: $(module_version angular)"
    exit 0
fi

info "Installing Angular tooling"

npm install -g --prefix "$HOME/.local" "$PACKAGE"

success "Angular: $(module_version angular)"