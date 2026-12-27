#!/usr/bin/env bash
# Copyright (C) 2026 Kxinha. This credit must be kept, see the end of LICENSE.
# SPDX-License-Identifier: GPL-3.0-or-later

set -Eeuo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
source "$ROOT_DIR/lib/ui.sh"

title "AUR helper: yay"

if cmd_exists yay; then
  ok "yay is already installed: $(command -v yay)"
  yay --version | head -n 1 || true
  exit 0
fi

if [[ "$(id -u)" == "0" ]]; then
  fail "Do not run makepkg as root. Run the TUI as your normal user."
  exit 1
fi

if ! confirm "Install the dependencies and build yay from the AUR?"; then
  exit 0
fi

pacman_install base-devel git

build_dir="${YAY_BUILD_DIR:-$HOME/yay}"
if [[ -d "$build_dir/.git" ]]; then
  info "The yay repository already exists in $build_dir. Updating it."
  run git -C "$build_dir" pull --ff-only
elif [[ -e "$build_dir" ]]; then
  fail "$build_dir already exists but does not look like a Git repository."
  exit 1
else
  run git clone https://aur.archlinux.org/yay.git "$build_dir"
fi

run makepkg -Crsif --needed --noconfirm -D "$build_dir"
ok "yay installed."
