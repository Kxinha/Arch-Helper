#!/usr/bin/env bash
# Copyright (C) 2026 Kxinha. This credit must be kept, see the end of LICENSE.
# SPDX-License-Identifier: GPL-3.0-or-later

set -Eeuo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
source "$ROOT_DIR/lib/ui.sh"

title "NTFS dirty: ntfsfix -d"

section "Disks"
lsblk -f

printf '%bNTFS partition, e.g. /dev/sda3: %b' "$ARCH_BLUE" "$RESET"
read -r part
[[ -b "$part" ]] || { fail "Partition not found: $part"; exit 1; }

section "Recent logs"
dmesg | tail -n 20 || true

if ! confirm "Install ntfs-3g and run ntfsfix -d on $part?"; then
  exit 0
fi

pacman_install ntfs-3g
need_sudo
run sudo ntfsfix -d "$part"
ok "ntfsfix finished. Try mounting it again in Dolphin."
