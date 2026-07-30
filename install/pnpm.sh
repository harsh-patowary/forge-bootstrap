#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$ROOT/lib/common.sh"

if command -v pnpm >/dev/null 2>&1; then
    success "pnpm: $(module_version pnpm)"
    exit 0
fi

require_command npm

info "Installing pnpm 9 globally via npm"

npm install -g --prefix "$HOME/.local" pnpm@9

success "pnpm: $(module_version pnpm)"