#!/usr/bin/env bash
# Copyright (C) 2026 Kxinha. This credit must be kept, see the end of LICENSE.
# SPDX-License-Identifier: GPL-3.0-or-later

set -Eeuo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
source "$ROOT_DIR/lib/ui.sh"

title "Restore a clean UEFI GRUB"

warn "This script reinstalls GRUB in UEFI mode using /boot/efi, and removes /boot/grub before recreating it."
warn "Do not run it if your system does not use UEFI GRUB on /boot/efi."

section "Current state"
findmnt /boot /boot/efi 2>/dev/null || true
[[ -d /sys/firmware/efi ]] && ok "UEFI detected" || warn "UEFI not detected"

if ! confirm_phrase "REINSTALL GRUB" "Type REINSTALL GRUB to continue"; then
  exit 0
fi

need_sudo

run sudo mkdir -p /root/grub-backup
run sudo cp -a /etc/default/grub /etc/grub.d /boot/grub /root/grub-backup/ 2>/dev/null || true
run sudo cp -a /boot/efi/EFI /root/grub-backup/EFI-backup 2>/dev/null || true

run sudo sed -i -E 's/^([[:space:]]*GRUB_THEME=)/#\1/' /etc/default/grub
run sudo sed -i -E 's/^([[:space:]]*GRUB_BACKGROUND=)/#\1/' /etc/default/grub

run sudo pacman -S grub efibootmgr

run sudo rm -rf /boot/grub
run sudo mkdir -p /boot/grub

run sudo grub-install --target=x86_64-efi --efi-directory=/boot/efi --bootloader-id=GRUB --recheck
run sudo grub-mkconfig -o /boot/grub/grub.cfg

section "Theme/background check"
sudo grep -Ei "theme|background|minecraft" /etc/default/grub /boot/grub/grub.cfg || true

ok "Backup kept in /root/grub-backup"
warn "Reboot when you are ready to check GRUB."
