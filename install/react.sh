#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$ROOT/lib/common.sh"

require_command node
require_command npm

if npm list -g create-vite >/dev/null 2>&1; then
    success "React tooling already installed."
    exit 0
fi

info "Installing create-vite"

sudo npm install -g create-vite

success "React tooling installed."
