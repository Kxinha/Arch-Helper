#!/usr/bin/env bash
# Copyright (C) 2026 Kxinha. This credit must be kept, see the end of LICENSE.
# SPDX-License-Identifier: GPL-3.0-or-later

set -Eeuo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
source "$ROOT_DIR/lib/ui.sh"

title "WoeUSB"

if confirm "Install woeusb-ng with the AUR helper?"; then
  aur_install woeusb-ng
fi

section "Detected disks"
lsblk -o NAME,SIZE,MODEL,TRAN,MOUNTPOINTS

printf '%bPath to the Windows ISO: %b' "$ARCH_BLUE" "$RESET"
read -r iso
[[ -f "$iso" ]] || { fail "ISO not found: $iso"; exit 1; }

printf '%bTarget device, e.g. /dev/sdb: %b' "$ARCH_BLUE" "$RESET"
read -r device
[[ -b "$device" ]] || { fail "Device not found: $device"; exit 1; }

if ! confirm_phrase "WOEUSB" "Type WOEUSB to erase $device and write the ISO"; then
  exit 0
fi

need_sudo
run sudo woeusb --device "$iso" "$device" --target-filesystem NTFS
