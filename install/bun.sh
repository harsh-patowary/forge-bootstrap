#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$ROOT/lib/common.sh"

if command -v bun >/dev/null 2>&1; then
    success "Bun: $(module_version bun)"
    exit 0
fi

require_command curl

info "Installing Bun from the official installer"

curl -fsSL https://bun.sh/install | bash

if [[ -x "$HOME/.bun/bin/bun" ]]; then
    sudo ln -sfn "$HOME/.bun/bin/bun" /usr/local/bin/bun
fi

if command -v bun >/dev/null 2>&1; then
    success "Bun: $(module_version bun)"
else
    die "Bun installation did not expose the bun command."
fi