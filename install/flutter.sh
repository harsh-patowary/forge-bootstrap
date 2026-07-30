#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$ROOT/lib/common.sh"

FLUTTER_DIR="${FLUTTER_DIR:-/opt/flutter}"
FLUTTER_BIN="/usr/local/bin/flutter"
FLUTTER_REPO="https://github.com/flutter/flutter.git"

if command -v flutter >/dev/null 2>&1; then
    success "Flutter: $(module_version flutter)"
    exit 0
fi

require_command git

info "Installing Flutter stable channel"

if [[ ! -d "$FLUTTER_DIR/.git" ]]; then
    sudo mkdir -p "$FLUTTER_DIR"
    sudo chown "$USER":"$USER" "$FLUTTER_DIR"
    git clone --depth 1 -b stable "$FLUTTER_REPO" "$FLUTTER_DIR"
else
    git -C "$FLUTTER_DIR" pull --ff-only
fi

sudo ln -sfn "$FLUTTER_DIR/bin/flutter" "$FLUTTER_BIN"

success "Flutter: $(module_version flutter)"