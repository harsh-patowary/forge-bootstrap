#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$ROOT/lib/common.sh"

PACKAGE="create-next-app"

export PATH="$HOME/.local/bin:$PATH"

if command -v create-next-app >/dev/null 2>&1; then
    success "Next.js: $(module_version next)"
    exit 0
fi

info "Installing Next.js tooling"

npm install -g --prefix "$HOME/.local" "$PACKAGE"

success "Next.js: $(module_version next)"