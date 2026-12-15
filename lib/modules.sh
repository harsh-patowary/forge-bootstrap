#!/usr/bin/env bash

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

source "$ROOT/modules/v0.3.sh"
source "$ROOT/modules/v0.4.sh"
source "$ROOT/modules/v0.5.sh"

module_list_v03() {
    printf '%s\n' "${FORGE_V03_MODULES[@]}"
}

module_list_v04() {
    printf '%s\n' "${FORGE_V04_MODULES[@]}"
}

module_list_v05() {
    printf '%s\n' "${FORGE_V05_MODULES[@]}"
}

module_list_core() {
    printf '%s\n' base cli git shell terminal
}

module_list_dev() {
    module_list_v03
}

module_list_languages() {
    module_list_v04
}

module_list_frameworks() {
    module_list_v05
}

module_list_all() {
    module_list_core
    module_list_dev
    module_list_languages
    module_list_frameworks
}

module_expand_target() {
    case "$1" in
        all)
            module_list_all
            ;;
        core)
            module_list_core
            ;;
        dev)
            module_list_dev
            ;;
        language|languages)
            module_list_languages
            ;;
        framework|frameworks)
            module_list_frameworks
            ;;
        *)
            printf '%s\n' "$1"
            ;;
    esac
}

module_label() {
    case "$1" in
        base)
            printf '%s\n' "Base"
            ;;
        cli)
            printf '%s\n' "CLI"
            ;;
        git)
            printf '%s\n' "Git"
            ;;
        shell)
            printf '%s\n' "Shell"
            ;;
        terminal)
            printf '%s\n' "Terminal"
            ;;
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
        nodejs)
            printf '%s\n' "Node.js"
            ;;
        npm)
            printf '%s\n' "npm"
            ;;
        pnpm)
            printf '%s\n' "pnpm"
            ;;
        bun)
            printf '%s\n' "Bun"
            ;;
        react)
            printf '%s\n' "React"
            ;;
        next)
            printf '%s\n' "Next.js"
            ;;
        vue)
            printf '%s\n' "Vue"
            ;;
        angular)
            printf '%s\n' "Angular"
            ;;
        flutter)
            printf '%s\n' "Flutter"
            ;;
        android-sdk)
            printf '%s\n' "Android SDK"
            ;;
        adb)
            printf '%s\n' "ADB"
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
        base|cli|git|shell|terminal|dev|tmux|lazygit|ranger|ssh|gpg|docker|rust|cpp|java|python|go|nodejs|npm|pnpm|bun|react|next|vue|angular|flutter|android-sdk|adb)
            printf '%s/packages/%s.txt\n' "$BOOTSTRAP_DIR" "$1"
            ;;
        *)
            die "Unknown module: $1"
            ;;
    esac
}

module_install_script_path() {
    case "$1" in
        base|cli|git|shell|terminal|dev|tmux|lazygit|ranger|ssh|gpg|docker|rust|cpp|java|python|go|nodejs|npm|pnpm|bun|react|next|vue|angular|flutter|android-sdk|adb)
            printf '%s/install/%s.sh\n' "$BOOTSTRAP_DIR" "$1"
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
            if docker compose version >/dev/null 2>&1; then
                docker compose version
            else
                docker-compose --version
            fi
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
        nodejs)
            node --version
            ;;
        npm)
            npm --version
            ;;
        pnpm)
            pnpm --version
            ;;
        bun)
            bun --version
            ;;
        react)
            if [[ -x "$HOME/.local/bin/create-vite" ]]; then
                "$HOME/.local/bin/create-vite" --version
            else
                create-vite --version
            fi
            ;;
        next)
            create-next-app --version
            ;;
        vue)
            create-vue --version
            ;;
        angular)
            ng version | head -1
            ;;
        flutter)
            flutter --version | head -1
            ;;
        android-sdk)
            local sdkmanager="${ANDROID_SDK_ROOT:-$FORGE_ROOT/android-sdk}/cmdline-tools/latest/bin/sdkmanager"
            if [[ -x "$sdkmanager" ]]; then
                "$sdkmanager" --version
            elif command -v sdkmanager >/dev/null 2>&1; then
                sdkmanager --version
            else
                echo "Not Installed"
            fi
            ;;
        adb)
            adb version
            ;;
        *)
            die "Unknown module: $1"
            ;;
    esac
}

module_install() {
    local module="$1"

    if [[ "$module" == lazygit || "$module" == bun || "$module" == pnpm || "$module" == react || "$module" == next || "$module" == vue || "$module" == angular || "$module" == flutter ]]; then
        return 0
    fi

    install_manifest "$(module_manifest_path "$module")"
}

module_run_install() {
    local module="$1"
    local script

    script="$(module_install_script_path "$module")"

    if [[ ! -x "$script" ]]; then
        die "Install script not executable: $script"
    fi

    bash "$script"
}
