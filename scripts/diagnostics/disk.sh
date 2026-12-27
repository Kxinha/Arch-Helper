#!/usr/bin/env bash
# Copyright (C) 2026 Kxinha. This credit must be kept, see the end of LICENSE.
# SPDX-License-Identifier: GPL-3.0-or-later

set -Eeuo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
source "$ROOT_DIR/lib/ui.sh"

title "Diagnostics: Disk"

section "lsblk"
lsblk -o NAME,SIZE,FSTYPE,LABEL,UUID,MOUNTPOINTS,MODEL,TRAN

section "df -hT"
df -hT

section "Inode usage"
df -ih

section "fstab"
if [[ -f /etc/fstab ]]; then
  sed -n '1,200p' /etc/fstab
else
  warn "/etc/fstab not found"
fi
