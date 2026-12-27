#!/usr/bin/env bash
# Copyright (C) 2026 Kxinha. This credit must be kept, see the end of LICENSE.
# SPDX-License-Identifier: GPL-3.0-or-later

set -Eeuo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
source "$ROOT_DIR/lib/ui.sh"

title "Diagnostics: Flatpak / AUR"

section "Flatpak"
if cmd_exists flatpak; then
  ok "flatpak installed"
  printf '\nRemotes:\n'
  flatpak remotes 2>/dev/null || true
  printf '\nApps:\n'
  flatpak list --app 2>/dev/null || true
else
  warn "flatpak not installed"
fi

section "AUR helpers"
if cmd_exists yay; then
  ok "yay installed: $(command -v yay)"
  yay --version | head -n 1 || true
else
  warn "yay not installed"
fi

if cmd_exists paru; then
  ok "paru installed: $(command -v paru)"
  paru --version | head -n 1 || true
else
  warn "paru not installed"
fi
