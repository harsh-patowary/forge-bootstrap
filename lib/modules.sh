#!/usr/bin/env bash

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

source "$ROOT/modules/v0.3.sh"
source "$ROOT/modules/v0.4.sh"

module_list_v03() {
    printf '%s\n' "${FORGE_V03_MODULES[@]}"
}

module_list_v04() {
    printf '%s\n' "${FORGE_V04_MODULES[@]}"
}

module_list_all() {
    module_list_v03
    module_list_v04
}

module_label() {
    case "$1" in
        rust)
            printf '%s\n' "Rust"
            ;;
        cpp)
            printf '%s\n' "C++"
            ;;
        java)
            printf '%s\n' "Java"
            ;;
        python)
            printf '%s\n' "Python"
            ;;
        go)
            printf '%s\n' "Go"
            ;;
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
        tmux|lazygit|ranger|ssh|gpg|docker|rust|cpp|java|python|go)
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
        rust)
            rustc --version
            cargo --version
            ;;
        cpp)
            g++ --version | head -1
            ;;
        java)
            java --version 2>&1 | head -1
            ;;
        python)
            python3 --version
            ;;
        go)
            go version
            ;;
        *)
            die "Unknown module: $1"
            ;;
    esac
}

module_install() {
    local module="$1"

    if [[ "$module" == lazygit ]]; then
        return 0
    fi

    install_manifest "$(module_manifest_path "$module")"
}
