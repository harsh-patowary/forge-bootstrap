#!/usr/bin/env bash

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$ROOT/lib/common.sh"

info "Checking Git"

require_command git

success "Git version: $(git --version)"
success "Git editor: $(git config --global core.editor)"
