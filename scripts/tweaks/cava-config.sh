#!/usr/bin/env bash
# Copyright (C) 2026 Kxinha. This credit must be kept, see the end of LICENSE.
# SPDX-License-Identifier: GPL-3.0-or-later

set -Eeuo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
source "$ROOT_DIR/lib/ui.sh"

title "Edit the Cava config"

mkdir -p "$HOME/.config/cava"
config="$HOME/.config/cava/config"
editor="${EDITOR:-}"
if [[ -z "$editor" ]]; then
  if cmd_exists nano; then
    editor="nano"
  elif cmd_exists vim; then
    editor="vim"
  else
    fail "No editor found. Set EDITOR or install nano/vim."
    exit 1
  fi
fi

run "$editor" "$config"
