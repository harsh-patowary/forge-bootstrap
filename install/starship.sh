#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$ROOT/lib/common.sh"

require_command curl
require_command tar

case "$(uname -m)" in
    x86_64)
        STARSHIP_ARCH="x86_64"
        ;;
    aarch64|arm64)
        STARSHIP_ARCH="aarch64"
        ;;
    *)
        die "Starship's Linux prebuilt binaries do not support $(uname -m)."
        ;;
esac

tmpdir="$(mktemp -d)"
trap 'rm -rf "$tmpdir"' EXIT

archive="starship-${STARSHIP_ARCH}-unknown-linux-gnu.tar.gz"
url="https://github.com/starship/starship/releases/latest/download/$archive"
curl -fsSL "$url" -o "$tmpdir/$archive"
tar -xzf "$tmpdir/$archive" -C "$tmpdir"

mkdir -p "$HOME/.local/bin"
install -m 0755 "$tmpdir/starship" "$HOME/.local/bin/starship"
success "Starship installed to $HOME/.local/bin/starship"
