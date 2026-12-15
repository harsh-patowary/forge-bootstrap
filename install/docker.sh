#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$ROOT/lib/common.sh"

info "Docker packages"

if command -v docker >/dev/null 2>&1 &&
   { docker compose version >/dev/null 2>&1 || docker-compose --version >/dev/null 2>&1; }; then
    success "Docker: $(module_version docker | sed -n '1p')"
    success "Docker Compose: $(module_version docker | sed -n '2p')"
else
    module_install docker

    success "Docker: $(module_version docker | sed -n '1p')"
    success "Docker Compose: $(module_version docker | sed -n '2p')"
fi

if ! getent group docker >/dev/null 2>&1; then
    sudo groupadd docker
fi

if [[ " $(id -nG "$USER") " != *" docker "* ]]; then
    sudo usermod -aG docker "$USER"
    warn "Added $USER to the docker group. Log out and back in to use Docker without sudo."
fi

if command -v systemctl >/dev/null 2>&1; then
    sudo systemctl enable --now docker >/dev/null 2>&1 || true
fi