#!/usr/bin/env bash
# Copyright (C) 2026 Kxinha. This credit must be kept, see the end of LICENSE.
# SPDX-License-Identifier: GPL-3.0-or-later

set -Eeuo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
source "$ROOT_DIR/lib/ui.sh"

title "Ventoy"

warn "This erases the selected USB drive."
section "Detected disks"
lsblk -o NAME,SIZE,MODEL,TRAN,MOUNTPOINTS

printf '%bUSB drive device, e.g. /dev/sdb: %b' "$ARCH_BLUE" "$RESET"
read -r device
if [[ ! "$device" =~ ^/dev/[a-zA-Z0-9]+$ ]]; then
  fail "Invalid device. Use the whole disk, e.g. /dev/sdb, not /dev/sdb1."
  exit 1
fi
if [[ ! -b "$device" ]]; then
  fail "Device not found: $device"
  exit 1
fi

printf '%bVentoy version [1.1.11]: %b' "$ARCH_BLUE" "$RESET"
read -r version
version="${version:-1.1.11}"

printf '%bUse GPT? [y/N]: %b' "$ARCH_BLUE" "$RESET"
read -r use_gpt
printf '%bEnable Secure Boot? [y/N]: %b' "$ARCH_BLUE" "$RESET"
read -r use_secure

flags=(-i)
[[ "$use_gpt" == "y" || "$use_gpt" == "Y" ]] && flags+=(-g)
[[ "$use_secure" == "y" || "$use_secure" == "Y" ]] && flags+=(-s)

if ! confirm_phrase "VENTOY" "Type VENTOY to install it on $device and erase its contents"; then
  exit 0
fi

need_sudo
need_cmd tar
if ! cmd_exists wget && ! cmd_exists curl; then
  fail "Install wget or curl to download Ventoy."
  exit 1
fi

workdir="$HOME/Downloads"
archive="$workdir/ventoy-$version-linux.tar.gz"
url="https://github.com/ventoy/Ventoy/releases/download/v$version/ventoy-$version-linux.tar.gz"
mkdir -p "$workdir"

if [[ ! -f "$archive" ]]; then
  if cmd_exists wget; then
    run wget -O "$archive" "$url"
  else
    run curl -L -o "$archive" "$url"
  fi
else
  ok "File already exists: $archive"
fi

run tar -xzf "$archive" -C "$workdir"
ventoy_dir="$workdir/ventoy-$version"
if [[ ! -x "$ventoy_dir/Ventoy2Disk.sh" && ! -f "$ventoy_dir/Ventoy2Disk.sh" ]]; then
  fail "Ventoy2Disk.sh not found in $ventoy_dir"
  exit 1
fi

for part in "${device}"?*; do
  [[ -b "$part" ]] && sudo umount "$part" 2>/dev/null || true
done

run sudo sh "$ventoy_dir/Ventoy2Disk.sh" "${flags[@]}" "$device"
