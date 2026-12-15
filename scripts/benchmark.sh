#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$ROOT/lib/common.sh"

mkdir -p "$DOCS_DIR/benchmarks"

require_command hyperfine

commands=()
for terminal in ghostty konsole gnome-terminal kitty alacritty; do
    if ! command -v "$terminal" >/dev/null 2>&1; then
        continue
    fi

    case "$terminal" in
        ghostty) command="ghostty -e true" ;;
        konsole) command="konsole -e true" ;;
        gnome-terminal) command="gnome-terminal -- true" ;;
        kitty) command="kitty -- true" ;;
        alacritty) command="alacritty -e true" ;;
    esac
    commands+=(-n "$terminal" "$command")
done

if [[ ${#commands[@]} -eq 0 ]]; then
    die "No supported terminal emulator found to benchmark."
fi

hyperfine --warmup 1 --runs 5 \
    --export-markdown "$DOCS_DIR/benchmarks/terminal.md" \
    "${commands[@]}"

echo "Benchmark complete."
