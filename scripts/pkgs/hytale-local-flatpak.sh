#!/usr/bin/env bash
set -Eeuo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
source "$ROOT_DIR/lib/ui.sh"

title "Hytale (local flatpak)"

need_cmd flatpak
printf '%bPath to the .flatpak file: %b' "$ARCH_BLUE" "$RESET"
read -r flatpak_file

if [[ ! -f "$flatpak_file" ]]; then
  fail "File not found: $flatpak_file"
  exit 1
fi

if confirm "Install $flatpak_file?"; then
  run flatpak install "$flatpak_file"
fi
