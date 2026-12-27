#!/usr/bin/env bash
# Copyright (C) 2026 Kxinha. This credit must be kept, see the end of LICENSE.
# SPDX-License-Identifier: GPL-3.0-or-later

set -Eeuo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$ROOT_DIR/lib/ui.sh"
source "$ROOT_DIR/lib/summary.sh"

rm -f "$ROOT_DIR/.restart"

main_menu() {
  local choice
  while true; do
    # Set by "Update ArchHelper itself": start over with the new files.
    [[ -e "$ROOT_DIR/.restart" ]] && exec bash "$ROOT_DIR/tui-arch-helper.sh"
    clear_screen
    app_header
    printf '\n'
    print_summary
    printf '\n'
    main_menu_grid
    read_choice choice

    case "$choice" in
      1) run_task "$ROOT_DIR/menus/diagnostics.sh" ;;
      2) run_task "$ROOT_DIR/menus/post-install.sh" ;;
      3) run_task "$ROOT_DIR/menus/pkgs.sh" ;;
      4) run_task "$ROOT_DIR/menus/tweaks.sh" ;;
      5) run_task "$ROOT_DIR/menus/maintenance.sh" ;;
      6) run_task "$ROOT_DIR/menus/updates.sh" ;;
      0|q|Q) clear_screen; exit 0 ;;
      *) warn "Invalid option"; pause ;;
    esac
  done
}

main_menu
