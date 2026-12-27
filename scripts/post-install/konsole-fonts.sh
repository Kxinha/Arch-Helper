#!/usr/bin/env bash
# Copyright (C) 2026 Kxinha. This credit must be kept, see the end of LICENSE.
# SPDX-License-Identifier: GPL-3.0-or-later

set -Eeuo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
source "$ROOT_DIR/lib/ui.sh"

title "Konsole fonts"

if confirm "Install JetBrains Mono Nerd and Noto Emoji?"; then
  pacman_install ttf-jetbrains-mono-nerd noto-fonts-emoji
  run fc-cache -fv
fi
