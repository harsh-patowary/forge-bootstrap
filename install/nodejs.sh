#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$ROOT/lib/common.sh"

NODE_VERSION="${NODE_VERSION:-22.22.3}"
NODE_ARCHIVE="node-v${NODE_VERSION}-linux-x64.tar.xz"
NODE_URL="https://nodejs.org/dist/v${NODE_VERSION}/${NODE_ARCHIVE}"
NODE_PREFIX="/opt/forge/node-v${NODE_VERSION}"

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

sudo rm -rf "$NODE_PREFIX"

sudo tar -xJf "$tmpdir/$NODE_ARCHIVE" -C /opt/forge

sudo mv "/opt/forge/node-v${NODE_VERSION}-linux-x64" "$NODE_PREFIX"

sudo ln -sfn "$NODE_PREFIX" /opt/forge/node-current
sudo ln -sfn /opt/forge/node-current/bin/node /usr/local/bin/node
sudo ln -sfn /opt/forge/node-current/bin/npm /usr/local/bin/npm
sudo ln -sfn /opt/forge/node-current/bin/npx /usr/local/bin/npx
sudo ln -sfn /opt/forge/node-current/bin/corepack /usr/local/bin/corepack

success "Node.js: $(module_version nodejs)"
success "npm: $(module_version npm)"
