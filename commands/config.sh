#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

source "$ROOT/lib/common.sh"

cat <<EOF

=========================
 Forge Configuration
=========================

Forge Root:
$FORGE_ROOT

Bootstrap:
$BOOTSTRAP_DIR

Dotfiles:
$DOTFILES_DIR

Docs:
$DOCS_DIR

Default Branch:
$DEFAULT_BRANCH

Git User:
$(git config user.name)

Git Email:
$(git config user.email)

Shell:
$SHELL

Editor:
$(git config core.editor)

tmux:
$DOTFILES_DIR/home/.tmux.conf

lazygit:
$DOTFILES_DIR/config/lazygit/config.yml

ranger:
$DOTFILES_DIR/config/ranger/rc.conf

ssh:
$DOTFILES_DIR/home/.ssh/config

gpg:
$DOTFILES_DIR/home/.gnupg/gpg.conf

EOF
