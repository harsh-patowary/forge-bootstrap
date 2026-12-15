#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

source "$ROOT/lib/common.sh"

info "Starting Forge Bootstrap"

"$ROOT/bin/forge" install core dev languages nodejs npm pnpm bun react next vue angular

success "Forge bootstrap completed successfully."
