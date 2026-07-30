#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

source "$ROOT/lib/common.sh"

info "Starting Forge Bootstrap"

"$ROOT/install/base.sh"
"$ROOT/install/cli.sh"
"$ROOT/install/git.sh"
"$ROOT/install/shell.sh"
"$ROOT/install/terminal.sh"
"$ROOT/install/dev.sh"
"$ROOT/install/tmux.sh"
"$ROOT/install/lazygit.sh"
"$ROOT/install/ranger.sh"
"$ROOT/install/ssh.sh"
"$ROOT/install/gpg.sh"
"$ROOT/install/docker.sh"
"$ROOT/install/rust.sh"
"$ROOT/install/cpp.sh"
"$ROOT/install/java.sh"
"$ROOT/install/python.sh"
"$ROOT/install/go.sh"

success "Forge bootstrap completed successfully."
