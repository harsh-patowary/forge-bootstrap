#!/usr/bin/env bash

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$ROOT/lib/common.sh"

info "Checking shell"

module_install shell
if ! command -v starship >/dev/null 2>&1; then
    bash "$ROOT/install/starship.sh"
fi

require_command zsh
require_command starship

success "Shell: $(zsh --version)"
success "Starship: $(starship --version)"
