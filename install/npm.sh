#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$ROOT/lib/common.sh"

info "npm packages"

if command -v npm >/dev/null 2>&1; then
	success "npm: $(module_version npm)"
	exit 0
fi

module_install npm

success "npm: $(module_version npm)"