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

EOF
