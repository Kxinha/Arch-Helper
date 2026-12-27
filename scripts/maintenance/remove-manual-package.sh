#!/usr/bin/env bash
# Copyright (C) 2026 Kxinha. This credit must be kept, see the end of LICENSE.
# SPDX-License-Identifier: GPL-3.0-or-later

set -Eeuo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
source "$ROOT_DIR/lib/ui.sh"

title "Remove a program installed outside the package manager"

printf '%bProgram/executable name: %b' "$ARCH_BLUE" "$RESET"
read -r program
if [[ -z "$program" || "$program" == */* ]]; then
  fail "Enter just the executable name, without slashes."
  exit 1
fi

exe="$(command -v "$program" 2>/dev/null || true)"
if [[ -n "$exe" ]]; then
  info "Executable found: $exe"
  if confirm "Remove $exe with sudo rm?"; then
    need_sudo
    run sudo rm "$exe"
  fi
else
  warn "Executable not found in PATH."
fi

config_dir="$HOME/.config/$program"
if [[ -d "$config_dir" ]] && confirm "Remove the config $config_dir?"; then
  run rm -rf "$config_dir"
fi

section "Leftovers found"
warn "Review the list before deleting anything by hand."
run sudo find / -name "*$program*" 2>/dev/null || true
