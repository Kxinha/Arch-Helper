#!/usr/bin/env bash
# Copyright (C) 2026 Kxinha. This credit must be kept, see the end of LICENSE.
# SPDX-License-Identifier: GPL-3.0-or-later

set -Eeuo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
source "$ROOT_DIR/lib/ui.sh"

title "Intel iGPU: Vulkan"

if confirm "Install vulkan-intel and lib32-vulkan-intel?"; then
  pacman_install vulkan-intel lib32-vulkan-intel
fi
