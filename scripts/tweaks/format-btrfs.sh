#!/usr/bin/env bash
# Copyright (C) 2026 Kxinha. This credit must be kept, see the end of LICENSE.
# SPDX-License-Identifier: GPL-3.0-or-later

set -Eeuo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
source "$ROOT_DIR/lib/ui.sh"

title "Format an SSD/HDD as Btrfs"

warn "This erases all data on the chosen partition."
section "Detected disks"
lsblk -o NAME,SIZE,FSTYPE,LABEL,UUID,MOUNTPOINTS,MODEL

printf '%bPartition to format, e.g. /dev/sda3: %b' "$ARCH_BLUE" "$RESET"
read -r part
[[ -b "$part" ]] || { fail "Partition not found: $part"; exit 1; }

printf '%bFilesystem label [Files]: %b' "$ARCH_BLUE" "$RESET"
read -r label
label="${label:-Files}"

if ! confirm_phrase "FORMAT" "Type FORMAT to erase $part and create Btrfs"; then
  exit 0
fi

need_sudo
pacman -Q btrfs-progs >/dev/null 2>&1 || pacman_install btrfs-progs
run sudo umount "$part" || true
run sudo mkfs.btrfs -f -L "$label" "$part"
run sudo mount "$part" /mnt
run sudo chown -R "$USER:$USER" /mnt
run sudo umount "$part"
ok "$part formatted as Btrfs with label $label"
