#!/usr/bin/env bash
# Copyright (C) 2026 Kxinha. This credit must be kept, see the end of LICENSE.
# SPDX-License-Identifier: GPL-3.0-or-later

set -Eeuo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$ROOT_DIR/lib/ui.sh"

run_and_pause() {
  local script="$1"
  clear_screen
  if ! run_task "$script"; then
    fail "Script finished with an error: $script"
  fi
  pause
}

while true; do
  menu_header "Updates"
  menu_item 1 "Update pacman + AUR + Flatpak"
  menu_item 2 "Update ArchHelper itself"
  menu_back
  read_choice choice

  case "$choice" in
    1) run_and_pause "$ROOT_DIR/scripts/maintenance/system-update.sh" ;;
    2)
      run_and_pause "$ROOT_DIR/scripts/maintenance/self-update.sh"
      # A new version was installed: go back so the main screen restarts with it.
      [[ -e "$ROOT_DIR/.restart" ]] && exit 0
      ;;
    0|q|Q) exit 0 ;;
    *) warn "Invalid option"; pause ;;
  esac
done
