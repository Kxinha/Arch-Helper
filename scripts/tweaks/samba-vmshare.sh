#!/usr/bin/env bash
# Copyright (C) 2026 Kxinha. This credit must be kept, see the end of LICENSE.
# SPDX-License-Identifier: GPL-3.0-or-later

set -Eeuo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
source "$ROOT_DIR/lib/ui.sh"

title "Samba vmshare"

printf '%bSamba user [%s]: %b' "$ARCH_BLUE" "$USER" "$RESET"
read -r samba_user
samba_user="${samba_user:-$USER}"

printf '%bShare directory [/srv/vmshare]: %b' "$ARCH_BLUE" "$RESET"
read -r share_dir
share_dir="${share_dir:-/srv/vmshare}"

if ! confirm "Install/configure Samba for $share_dir with user $samba_user?"; then
  exit 0
fi

pacman_install samba
need_sudo
run sudo mkdir -p "$share_dir"
run sudo chown -R "$samba_user:$samba_user" "$share_dir"

conf="/etc/samba/smb.conf"
if [[ ! -f "$conf" ]]; then
  sudo mkdir -p /etc/samba
  sudo tee "$conf" >/dev/null <<EOF
[global]
   server role = standalone server
   log file = /var/log/samba/%m
   log level = 2
   map to guest = Never
EOF
fi

if sudo grep -q '^\[vmshare\]' "$conf"; then
  warn "[vmshare] already exists in $conf. Not adding it twice."
else
  sudo tee -a "$conf" >/dev/null <<EOF

[vmshare]
   path = $share_dir
   browseable = yes
   read only = no
   valid users = $samba_user
   force user = $samba_user
   create mask = 0664
   directory mask = 0775
EOF
  ok "[vmshare] block added to $conf"
fi

run sudo testparm -s
run sudo smbpasswd -a "$samba_user"
run sudo systemctl restart smb
run sudo systemctl enable smb

section "Windows"
info "In the Windows Command Prompt:"
printf 'net use * /delete /y\n'
printf 'net use Z: \\\\192.168.122.1\\vmshare /user:%s\n' "$samba_user"
