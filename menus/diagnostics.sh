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
  menu_header "Detailed diagnostics"
  menu_item 1 "System: hostname, kernel, uptime, graphical session, KDE/Plasma"
  menu_item 2 "Boot / EFI: mounts, bootloader, UEFI boot order, cmdline"
  menu_item 3 "Disk: lsblk, df, inodes, fstab"
  menu_item 4 "Packages: pacman, explicit, dependencies, orphans, foreign"
  menu_item 5 "Flatpak / AUR: remotes, apps, yay, paru"
  menu_item 6 "Kernel / NVIDIA: kernels, module, nvidia-smi, PCI GPU"
  menu_item 7 "Critical services"
  menu_item 8 "Network"
  menu_item 9 "Boot performance"
  menu_back
  read_choice choice

  case "$choice" in
    1) run_and_pause "$ROOT_DIR/scripts/diagnostics/system.sh" ;;
    2) run_and_pause "$ROOT_DIR/scripts/diagnostics/boot-efi.sh" ;;
    3) run_and_pause "$ROOT_DIR/scripts/diagnostics/disk.sh" ;;
    4) run_and_pause "$ROOT_DIR/scripts/diagnostics/packages.sh" ;;
    5) run_and_pause "$ROOT_DIR/scripts/diagnostics/flatpak-aur.sh" ;;
    6) run_and_pause "$ROOT_DIR/scripts/diagnostics/kernel-nvidia.sh" ;;
    7) run_and_pause "$ROOT_DIR/scripts/diagnostics/services.sh" ;;
    8) run_and_pause "$ROOT_DIR/scripts/diagnostics/network.sh" ;;
    9) run_and_pause "$ROOT_DIR/scripts/diagnostics/boot-performance.sh" ;;
    0|q|Q) exit 0 ;;
    *) warn "Invalid option"; pause ;;
  esac
done
