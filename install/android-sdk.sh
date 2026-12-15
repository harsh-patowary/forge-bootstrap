#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$ROOT/lib/common.sh"

info "Android SDK packages"

module_install android-sdk

ANDROID_SDK_ROOT="${ANDROID_SDK_ROOT:-$FORGE_ROOT/android-sdk}"
SDKMANAGER="$ANDROID_SDK_ROOT/cmdline-tools/latest/bin/sdkmanager"

if [[ ! -x "$SDKMANAGER" ]]; then
    require_command curl
    require_command python3
    require_command unzip

    info "Resolving the latest Android command-line tools"
    tools_url="$(
        curl -fsSL https://dl.google.com/android/repository/repository2-1.xml |
            python3 -c '
import sys
import xml.etree.ElementTree as ET

root = ET.parse(sys.stdin).getroot()

def children(element, name):
    return [child for child in element if child.tag.rsplit("}", 1)[-1] == name]

for package in root.iter():
    if package.tag.rsplit("}", 1)[-1] != "remotePackage":
        continue
    if package.get("path") != "cmdline-tools;latest":
        continue
    for archives in children(package, "archives"):
        for archive in children(archives, "archive"):
            host_os = children(archive, "host-os")
            complete = children(archive, "complete")
            if host_os and host_os[0].text == "linux" and complete:
                urls = children(complete[0], "url")
                if urls and urls[0].text:
                    print("https://dl.google.com/android/repository/" + urls[0].text)
                    raise SystemExit(0)
raise SystemExit("No Linux Android command-line tools archive found.")
'
    )"

    tmpdir="$(mktemp -d)"
    trap 'rm -rf "$tmpdir"' EXIT
    curl -fsSL "$tools_url" -o "$tmpdir/commandlinetools.zip"
    unzip -q "$tmpdir/commandlinetools.zip" -d "$tmpdir"

    mkdir -p "$ANDROID_SDK_ROOT/cmdline-tools/latest"
    cp -a "$tmpdir/cmdline-tools/." "$ANDROID_SDK_ROOT/cmdline-tools/latest/"
fi

mkdir -p "$FORGE_ROOT/env"
quote_for_shell() {
    local value="$1"
    value=${value//\'/\'\\\'\'}
    printf "'%s'" "$value"
}

printf 'FORGE_ROOT=%s\n' "$(quote_for_shell "$FORGE_ROOT")" > "$FORGE_ROOT/env/android-sdk.sh"
if [[ "$ANDROID_SDK_ROOT" == "$FORGE_ROOT/android-sdk" ]]; then
    printf '%s\n' 'FORGE_ANDROID_SDK_ROOT="$FORGE_ROOT/android-sdk"' >> "$FORGE_ROOT/env/android-sdk.sh"
else
    printf 'FORGE_ANDROID_SDK_ROOT=%s\n' "$(quote_for_shell "$ANDROID_SDK_ROOT")" >> "$FORGE_ROOT/env/android-sdk.sh"
fi
cat >> "$FORGE_ROOT/env/android-sdk.sh" <<'EOF'
export ANDROID_HOME="${ANDROID_HOME:-$FORGE_ANDROID_SDK_ROOT}"
export ANDROID_SDK_ROOT="${ANDROID_SDK_ROOT:-$ANDROID_HOME}"
export PATH="$ANDROID_HOME/cmdline-tools/latest/bin:$ANDROID_HOME/platform-tools:$PATH"
EOF

export ANDROID_HOME="$ANDROID_SDK_ROOT"
export ANDROID_SDK_ROOT
export PATH="$ANDROID_SDK_ROOT/cmdline-tools/latest/bin:$ANDROID_SDK_ROOT/platform-tools:$PATH"
success "Android command-line tools installed at $ANDROID_SDK_ROOT"
info "Source $FORGE_ROOT/env/android-sdk.sh to add the SDK tools to your shell environment."