#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

source "$ROOT/lib/common.sh"

exec "$DOTFILES_DIR/scripts/deploy.sh"
