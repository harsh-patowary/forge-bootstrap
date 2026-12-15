#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
FORGE_PACKAGE_MANAGER=dnf
source "$ROOT/lib/common.sh"

tmpdir="$(mktemp -d)"
trap 'rm -rf "$tmpdir"' EXIT

cat > "$tmpdir/manifest" <<'EOF'
build-essential
software-properties-common
g++
pkg-config
golang-go
default-jdk
python3-dev
python3-venv
rustc
openssh-client
android-sdk-platform-tools
docker.io
docker-compose-plugin
gnupg
EOF

package_is_installed() {
    return 1
}

sudo() {
    printf '%s\n' "$*" >> "$INSTALL_LOG"
}

INSTALL_LOG="$tmpdir/install.log"
install_manifest "$tmpdir/manifest" >/dev/null

expected='dnf install -y gcc gcc-c++ make pkgconf-pkg-config golang java-latest-openjdk-devel python3-devel python3 rust openssh-clients android-tools moby-engine docker-compose gnupg2'
actual="$(<"$INSTALL_LOG")"

if [[ "$actual" != "$expected" ]]; then
    printf 'Expected: %s\nActual:   %s\n' "$expected" "$actual" >&2
    exit 1
fi

[[ "$(resolve_package_names apt g++)" == g++ ]]
[[ -z "$(resolve_package_names dnf software-properties-common)" ]]

printf 'Package manager tests passed.\n'
