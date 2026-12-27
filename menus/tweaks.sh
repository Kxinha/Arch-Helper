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
  menu_header "Tweaks"
  menu_item 1 "Tmpfs: use RAM as a temporary disk"
  menu_item 2 "Ventoy: create a bootable USB drive"
  menu_item 3 "WoeUSB: write a Windows ISO"
  menu_item 4 "Show folder sizes in /"
  menu_item 5 "Install a local .pacman package"
  menu_item 6 "Format an SSD/HDD as Btrfs"
  menu_item 7 "SoundWire"
  menu_item 8 "Edit the Cava config"
  menu_item 9 "kRDP: KDE via RDP"
  menu_item a "Show installed and running kernels"
  menu_item b "Samba vmshare"
  menu_back
  read_choice choice

  case "$choice" in
    1) run_and_pause "$ROOT_DIR/scripts/tweaks/tmpfs-ramdisk.sh" ;;
    2) run_and_pause "$ROOT_DIR/scripts/tweaks/ventoy.sh" ;;
    3) run_and_pause "$ROOT_DIR/scripts/tweaks/woeusb.sh" ;;
    4) run_and_pause "$ROOT_DIR/scripts/tweaks/folder-sizes.sh" ;;
    5) run_and_pause "$ROOT_DIR/scripts/tweaks/install-local-pacman.sh" ;;
    6) run_and_pause "$ROOT_DIR/scripts/tweaks/format-btrfs.sh" ;;
    7) run_and_pause "$ROOT_DIR/scripts/tweaks/soundwire.sh" ;;
    8) run_and_pause "$ROOT_DIR/scripts/tweaks/cava-config.sh" ;;
    9) run_and_pause "$ROOT_DIR/scripts/tweaks/krdp.sh" ;;
    a|A) run_and_pause "$ROOT_DIR/scripts/tweaks/kernels.sh" ;;
    b|B) run_and_pause "$ROOT_DIR/scripts/tweaks/samba-vmshare.sh" ;;
    0|q|Q) exit 0 ;;
    *) warn "Invalid option"; pause ;;
  esac
done
