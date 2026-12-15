#!/usr/bin/env bash

set -euo pipefail


CONFIG="$ROOT/config/forge.conf"

if [[ ! -f "$CONFIG" ]]; then
    echo "Forge configuration not found."
    exit 1
fi

source "$CONFIG"

source "$ROOT/lib/modules.sh"

export PATH="$HOME/.local/bin:$PATH"


BLUE="\033[1;34m"
GREEN="\033[1;32m"
YELLOW="\033[1;33m"
RED="\033[1;31m"
NC="\033[0m"

info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

success() {
    echo -e "${GREEN}[ OK ]${NC} $1"
}

warn() {
    echo -e "${YELLOW}[WARN]${NC} $1"
}

die() {
    echo -e "${RED}[FAIL]${NC} $1"
    exit 1
}

require_command() {
    command -v "$1" >/dev/null 2>&1 || die "$1 is not installed."
}

install_manifest() {
    local manifest="$1"

    if [[ ! -f "$manifest" ]]; then
        die "Manifest not found: $manifest"
    fi

    local manager
    manager="$(package_manager)"
    local missing=()
    local -A seen_packages=()

    while IFS= read -r package || [[ -n "$package" ]]; do
        [[ -z "$package" || "$package" =~ ^# ]] && continue

        while IFS= read -r resolved_package; do
            [[ -z "$resolved_package" ]] && continue
            if ! package_is_installed "$manager" "$resolved_package" &&
               [[ -z "${seen_packages[$resolved_package]:-}" ]]; then
                missing+=("$resolved_package")
                seen_packages["$resolved_package"]=1
            fi
        done < <(resolve_package_names "$manager" "$package")
    done < "$manifest"

    if [[ ${#missing[@]} -eq 0 ]]; then
        success "$(basename "$manifest"): already satisfied."
        return
    fi

    info "Installing packages from $(basename "$manifest")"

    case "$manager" in
        apt)
            sudo apt-get update
            sudo apt-get install -y "${missing[@]}"
            ;;
        dnf|dnf5)
            sudo "$manager" install -y "${missing[@]}"
            ;;
    esac

    success "$(basename "$manifest") installed."
}

package_manager() {
    if [[ -n "${FORGE_PACKAGE_MANAGER:-}" ]]; then
        case "$FORGE_PACKAGE_MANAGER" in
            apt|dnf|dnf5)
                printf '%s\n' "$FORGE_PACKAGE_MANAGER"
                return
                ;;
            *)
                die "Unsupported package manager override: $FORGE_PACKAGE_MANAGER"
                ;;
        esac
    fi

    local os_family=""
    if [[ -r /etc/os-release ]]; then
        os_family="$(. /etc/os-release; printf '%s %s' "${ID:-}" "${ID_LIKE:-}")"
    fi

    if [[ " $os_family " == *" fedora "* ]] && command -v dnf5 >/dev/null 2>&1; then
        printf '%s\n' dnf5
    elif [[ " $os_family " == *" fedora "* ]] && command -v dnf >/dev/null 2>&1; then
        printf '%s\n' dnf
    elif command -v apt-get >/dev/null 2>&1 && command -v dpkg >/dev/null 2>&1; then
        printf '%s\n' apt
    elif command -v dnf5 >/dev/null 2>&1; then
        printf '%s\n' dnf5
    elif command -v dnf >/dev/null 2>&1; then
        printf '%s\n' dnf
    else
        die "Unsupported package manager. Forge supports Fedora (dnf) and Debian/Ubuntu (apt)."
    fi
}

package_is_installed() {
    local manager="$1"
    local package="$2"

    case "$manager" in
        apt)
            dpkg -s "$package" >/dev/null 2>&1
            ;;
        dnf|dnf5)
            rpm -q "$package" >/dev/null 2>&1
            ;;
    esac
}

resolve_package_names() {
    local manager="$1"
    local package="$2"

    if [[ "$manager" != dnf && "$manager" != dnf5 ]]; then
        printf '%s\n' "$package"
        return
    fi

    case "$package" in
        build-essential)
            printf '%s\n' gcc gcc-c++ make
            ;;
        software-properties-common)
            ;;
        g++)
            printf '%s\n' gcc-c++
            ;;
        pkg-config)
            printf '%s\n' pkgconf-pkg-config
            ;;
        golang-go)
            printf '%s\n' golang
            ;;
        default-jdk)
            printf '%s\n' java-latest-openjdk-devel
            ;;
        rustc)
            printf '%s\n' rust
            ;;
        python3-dev)
            printf '%s\n' python3-devel
            ;;
        python3-venv)
            printf '%s\n' python3
            ;;
        openssh-client)
            printf '%s\n' openssh-clients
            ;;
        android-sdk-platform-tools)
            printf '%s\n' android-tools
            ;;
        docker.io)
            printf '%s\n' moby-engine
            ;;
        docker-compose-plugin)
            printf '%s\n' docker-compose
            ;;
        gnupg)
            printf '%s\n' gnupg2
            ;;
        *)
            printf '%s\n' "$package"
            ;;
    esac
}
