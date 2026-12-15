#!/usr/bin/env bash

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$ROOT/lib/common.sh"

for terminal in ghostty konsole gnome-terminal kitty alacritty; do
    if command -v "$terminal" >/dev/null 2>&1; then
        success "Terminal emulator: $terminal"
        exit 0
    fi
done

die "No supported terminal emulator found (Ghostty, Konsole, GNOME Terminal, Kitty, or Alacritty)."
