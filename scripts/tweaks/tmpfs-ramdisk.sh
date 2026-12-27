#!/usr/bin/env bash
# Copyright (C) 2026 Kxinha. This credit must be kept, see the end of LICENSE.
# SPDX-License-Identifier: GPL-3.0-or-later

set -Eeuo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
source "$ROOT_DIR/lib/ui.sh"

title "Tmpfs: RAM as a disk"

warn "Everything saved to the tmpfs is lost on shutdown/unmount."
printf '%bMount point [/mnt/ramdisk]: %b' "$ARCH_BLUE" "$RESET"
read -r mount_point
mount_point="${mount_point:-/mnt/ramdisk}"

printf '%bSize [16G]: %b' "$ARCH_BLUE" "$RESET"
read -r size
size="${size:-16G}"

if ! confirm "Mount a tmpfs on $mount_point with size=$size?"; then
  exit 0
fi

need_sudo
run sudo mkdir -p "$mount_point"
run sudo mount -t tmpfs -o "size=$size" tmpfs "$mount_point"
ok "Tmpfs mounted on $mount_point"
