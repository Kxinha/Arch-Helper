#!/usr/bin/env bash
# Copyright (C) 2026 Kxinha. This credit must be kept, see the end of LICENSE.
# SPDX-License-Identifier: GPL-3.0-or-later

set -Eeuo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
source "$ROOT_DIR/lib/ui.sh"

title "Diagnostics: Kernel / NVIDIA"

section "Running kernel"
uname -sr
uname -a

section "Installed kernels"
if cmd_exists pacman; then
  pacman -Qq | grep -E '^(linux|linux-lts|linux-zen|linux-hardened|linux-cachyos|linux-cachyos-lts|linux-cachyos-bore|linux-cachyos-deckify|linux-cachyos-eevdf|linux-cachyos-rt|linux-cachyos-server)$' || true
else
  warn "pacman not found"
fi

section "NVIDIA packages"
if cmd_exists pacman; then
  pacman -Q | grep -Ei '(^|-)nvidia($|-)' || true
else
  warn "pacman not found"
fi

section "nvidia module"
lsmod | grep -E '^nvidia' || warn "nvidia module not loaded"

section "nvidia-smi"
if cmd_exists nvidia-smi; then
  nvidia-smi
else
  warn "nvidia-smi not found"
fi

section "PCI GPU"
if cmd_exists lspci; then
  lspci | grep -Ei 'vga|3d|display' || true
else
  warn "lspci not found"
fi
