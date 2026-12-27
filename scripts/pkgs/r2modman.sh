#!/usr/bin/env bash
# Copyright (C) 2026 Kxinha. This credit must be kept, see the end of LICENSE.
# SPDX-License-Identifier: GPL-3.0-or-later

set -Eeuo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
source "$ROOT_DIR/lib/ui.sh"

title "r2modman"

info "Download the .pacman package from the r2modmanPlus GitHub page and enter its path here."
printf '%bPath to r2modman-*.pacman: %b' "$ARCH_BLUE" "$RESET"
read -r pkg_file

if [[ ! -f "$pkg_file" ]]; then
  fail "File not found: $pkg_file"
  exit 1
fi

if ! confirm "Install the http-parser dependency and then $pkg_file?"; then
  exit 0
fi

if pacman -Si http-parser >/dev/null 2>&1; then
  pacman_install http-parser
else
  aur_install http-parser
fi
need_sudo
run sudo pacman -U "$pkg_file"
