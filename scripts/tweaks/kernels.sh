#!/usr/bin/env bash
# Copyright (C) 2026 Kxinha. This credit must be kept, see the end of LICENSE.
# SPDX-License-Identifier: GPL-3.0-or-later

set -Eeuo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
source "$ROOT_DIR/lib/ui.sh"

title "Kernels"

section "Running kernel"
uname -sr

section "Packages related to linux"
if cmd_exists pacman; then
  pacman -Q | grep linux || true
else
  warn "pacman not found"
fi
