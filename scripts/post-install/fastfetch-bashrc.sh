#!/usr/bin/env bash
# Copyright (C) 2026 Kxinha. This credit must be kept, see the end of LICENSE.
# SPDX-License-Identifier: GPL-3.0-or-later

set -Eeuo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
source "$ROOT_DIR/lib/ui.sh"

title "Fastfetch in bash/Konsole"

line='command -v fastfetch >/dev/null && fastfetch'
target="$HOME/.bashrc"

if grep -qxF "$line" "$target" 2>/dev/null; then
  ok "The line is already in $target"
else
  if confirm "Run fastfetch whenever bash opens?"; then
    printf '\n%s\n' "$line" >> "$target"
    ok "Line added to $target"
  fi
fi
