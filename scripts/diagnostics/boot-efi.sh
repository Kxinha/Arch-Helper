#!/usr/bin/env bash
# Copyright (C) 2026 Kxinha. This credit must be kept, see the end of LICENSE.
# SPDX-License-Identifier: GPL-3.0-or-later

set -Eeuo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
source "$ROOT_DIR/lib/ui.sh"

title "Diagnostics: Boot / EFI"

section "Boot mounts"
for target in /boot /efi /boot/efi; do
  printf '%s\n' "$target"
  findmnt "$target" 2>/dev/null || warn "$target not mounted"
  printf '\n'
done

section "Firmware"
if [[ -d /sys/firmware/efi ]]; then
  ok "System booted in UEFI mode"
else
  warn "System seems to be in Legacy/BIOS mode, or /sys/firmware/efi is unavailable"
fi

section "Detected bootloader"
[[ -d /boot/grub ]] && printf 'GRUB: /boot/grub found\n'
[[ -d /boot/loader ]] && printf 'systemd-boot/loader entries: /boot/loader found\n'
for efi_dir in /boot/efi/EFI /efi/EFI; do
  if [[ -d "$efi_dir" ]]; then
    printf '%s:\n' "$efi_dir"
    find "$efi_dir" -maxdepth 1 -mindepth 1 -type d -printf '  %f\n' 2>/dev/null | sort || true
  fi
done
if cmd_exists bootctl; then
  bootctl status --no-pager 2>/dev/null || true
fi

section "UEFI boot order"
if cmd_exists efibootmgr; then
  efibootmgr 2>/dev/null || warn "efibootmgr could not read the NVRAM"
else
  warn "efibootmgr not installed"
fi

section "Kernel cmdline"
cat /proc/cmdline 2>/dev/null || warn "/proc/cmdline unavailable"
