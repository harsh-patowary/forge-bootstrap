#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$ROOT/lib/common.sh"

info "Rust packages"

module_install rust

rust_versions="$(module_version rust)"
success "Rust: $(printf '%s\n' "$rust_versions" | sed -n '1p')"
success "Cargo: $(printf '%s\n' "$rust_versions" | sed -n '2p')"