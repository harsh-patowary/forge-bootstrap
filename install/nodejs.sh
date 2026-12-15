#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$ROOT/lib/common.sh"

NODE_VERSION="${NODE_VERSION:-22.22.3}"
if [[ ! "$NODE_VERSION" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
    die "Invalid Node.js version: $NODE_VERSION"
fi

NODE_ARCHIVE="node-v${NODE_VERSION}-linux-x64.tar.xz"
NODE_URL="https://nodejs.org/dist/v${NODE_VERSION}/${NODE_ARCHIVE}"
NODE_PREFIX="$FORGE_ROOT/tools/node-v${NODE_VERSION}"
NODE_CURRENT="$FORGE_ROOT/tools/node-current"

if command -v node >/dev/null 2>&1 &&
   node --version | grep -q "^v${NODE_VERSION}"; then
    success "Node.js: $(module_version nodejs)"
    success "npm: $(module_version npm)"
    exit 0
fi

require_command curl
require_command tar

info "Installing Node.js ${NODE_VERSION}"

tmpdir="$(mktemp -d)"
trap 'rm -rf "$tmpdir"' EXIT

curl -fsSL -o "$tmpdir/$NODE_ARCHIVE" "$NODE_URL"

tar -xJf "$tmpdir/$NODE_ARCHIVE" -C "$tmpdir"
mkdir -p "$(dirname "$NODE_PREFIX")" "$FORGE_ROOT/tools"
rm -rf "$NODE_PREFIX"
mv "$tmpdir/node-v${NODE_VERSION}-linux-x64" "$NODE_PREFIX"

ln -sfn "$NODE_PREFIX" "$NODE_CURRENT"
sudo ln -sfn "$NODE_CURRENT/bin/node" /usr/local/bin/node
sudo ln -sfn "$NODE_CURRENT/bin/npm" /usr/local/bin/npm
sudo ln -sfn "$NODE_CURRENT/bin/npx" /usr/local/bin/npx
sudo ln -sfn "$NODE_CURRENT/bin/corepack" /usr/local/bin/corepack

success "Node.js: $(module_version nodejs)"
success "npm: $(module_version npm)"
