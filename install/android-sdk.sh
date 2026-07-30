#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$ROOT/lib/common.sh"

info "Android SDK packages"

module_install android-sdk

if command -v sdkmanager >/dev/null 2>&1; then
	success "Android SDK: $(module_version android-sdk)"
else
	success "Android SDK: android-sdk package installed"
fi