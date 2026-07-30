#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$ROOT/lib/common.sh"

LAZYGIT_VERSION="${LAZYGIT_VERSION:-0.50.0}"

if command -v lazygit >/dev/null 2>&1; then
	success "lazygit: $(module_version lazygit)"
	exit 0
fi

require_command curl

info "Installing lazygit ${LAZYGIT_VERSION} from upstream release"

tmpdir="$(mktemp -d)"
trap 'rm -rf "$tmpdir"' EXIT

archive="$tmpdir/lazygit.tar.gz"

curl -fsSL \
	-o "$archive" \
	"https://github.com/jesseduffield/lazygit/releases/download/v${LAZYGIT_VERSION}/lazygit_${LAZYGIT_VERSION}_Linux_x86_64.tar.gz"

tar -xzf "$archive" -C "$tmpdir"

sudo install -m 0755 "$tmpdir/lazygit" /usr/local/bin/lazygit

success "lazygit: $(module_version lazygit)"