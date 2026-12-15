# Forge Bootstrap

Forge Bootstrap installs the base workstation, CLI tooling, development utilities, and reproducible developer workflows.

Package installation is supported on Fedora (DNF) and Debian/Ubuntu (APT). The Forge and dotfiles repositories may be placed together in any directory; generated files and the Android SDK are stored alongside them by default.

`forge init` installs the standard workstation modules but skips the heavyweight Flutter and Android SDK modules. Install those on demand with `forge install flutter android-sdk adb`; `forge install frameworks` still installs the complete framework set.

## Entry Points

- `forge bootstrap`
- `forge install`
- `forge deploy`
- `forge doctor`
- `forge benchmark`
- `forge docs`
- `forge init`
- `forge config`
- `forge version`

## Current Milestone

v0.4 Languages
