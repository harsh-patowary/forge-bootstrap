#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$ROOT/lib/common.sh"

info "Docker packages"

module_install docker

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

docker_versions="$(module_version docker)"
success "Docker: $(printf '%s\n' "$docker_versions" | sed -n '1p')"
success "Docker Compose: $(printf '%s\n' "$docker_versions" | sed -n '2p')"