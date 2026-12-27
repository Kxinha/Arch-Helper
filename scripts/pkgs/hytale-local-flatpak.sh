#!/usr/bin/env bash
# Copyright (C) 2026 Kxinha. This credit must be kept, see the end of LICENSE.
# SPDX-License-Identifier: GPL-3.0-or-later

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
