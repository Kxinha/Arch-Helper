#!/usr/bin/env bash
# Copyright (C) 2026 Kxinha. This credit must be kept, see the end of LICENSE.
# SPDX-License-Identifier: GPL-3.0-or-later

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
