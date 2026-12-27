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
  menu_header "Maintenance"
  menu_item 1 "PrismLauncher: fix robotic audio"
  menu_item 2 "Remove a program installed outside the package manager"
  menu_item 3 "Rebuild the KDE icon cache"
  menu_item 4 "Unlock a user locked out by failed passwords"
  menu_item 5 "NTFS dirty: ntfsfix -d"
  menu_item 6 "Restore a clean UEFI GRUB"
  menu_item 7 "Vesktop: stop it from changing the mic volume"
  menu_item 8 "Network: set a static IP or go back to DHCP"
  menu_back
  read_choice choice

  case "$choice" in
    1) run_and_pause "$ROOT_DIR/scripts/maintenance/prism-audio.sh" ;;
    2) run_and_pause "$ROOT_DIR/scripts/maintenance/remove-manual-package.sh" ;;
    3) run_and_pause "$ROOT_DIR/scripts/maintenance/kde-icons-refresh.sh" ;;
    4) run_and_pause "$ROOT_DIR/scripts/maintenance/unlock-user-faillock.sh" ;;
    5) run_and_pause "$ROOT_DIR/scripts/maintenance/ntfs-dirty-fix.sh" ;;
    6) run_and_pause "$ROOT_DIR/scripts/maintenance/grub-restore.sh" ;;
    7) run_and_pause "$ROOT_DIR/scripts/maintenance/vesktop-mic-block.sh" ;;
    8) run_and_pause "$ROOT_DIR/scripts/maintenance/network-ip-mode.sh" ;;
    0|q|Q) exit 0 ;;
    *) warn "Invalid option"; pause ;;
  esac
done
