#!/usr/bin/env bash
set -Eeuo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
source "$ROOT_DIR/lib/ui.sh"

title "Install a local .pacman package"

printf '%bPath to the local package: %b' "$ARCH_BLUE" "$RESET"
read -r pkg_file
[[ -f "$pkg_file" ]] || { fail "File not found: $pkg_file"; exit 1; }

if confirm "Install $pkg_file with pacman -U?"; then
  need_sudo
  run sudo pacman -U "$pkg_file"
fi
