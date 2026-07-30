#!/usr/bin/env bash

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

source "$ROOT/modules/v0.3.sh"

module_list_v03() {
    printf '%s\n' "${FORGE_V03_MODULES[@]}"
}

module_label() {
    case "$1" in
        ssh|gpg|docker)
            printf '%s\n' "${1^^}"
            ;;
        *)
            printf '%s\n' "$1"
            ;;
    esac
}

module_manifest_path() {
    case "$1" in
        tmux|lazygit|ranger|ssh|gpg|docker)
            printf '%s/packages/%s.txt\n' "$BOOTSTRAP_DIR" "$1"
            ;;
        *)
            die "Unknown module: $1"
            ;;
    esac
}

module_version() {
    case "$1" in
        tmux)
            tmux -V
            ;;
        lazygit)
            lazygit --version | head -1
            ;;
        ranger)
            ranger --version | head -1
            ;;
        ssh)
            ssh -V 2>&1 | head -1
            ;;
        gpg)
            gpg --version | head -1
            ;;
        docker)
            docker --version
            docker compose version
            ;;
        *)
            die "Unknown module: $1"
            ;;
    esac
}

module_install() {
    local module="$1"
    install_manifest "$(module_manifest_path "$module")"
}
