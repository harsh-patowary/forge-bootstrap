#!/usr/bin/env bash

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$ROOT/lib/common.sh"

info "Checking terminal"

require_command ghostty

success "Ghostty: $(ghostty +version)"
