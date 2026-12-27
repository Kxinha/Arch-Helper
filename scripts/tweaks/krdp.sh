#!/usr/bin/env bash
# Copyright (C) 2026 Kxinha. This credit must be kept, see the end of LICENSE.
# SPDX-License-Identifier: GPL-3.0-or-later

set -Eeuo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
source "$ROOT_DIR/lib/ui.sh"

title "kRDP"

if confirm "Install krdp?"; then
  pacman_install krdp
fi

if cmd_exists firewall-cmd && confirm "Open RDP 3389/tcp in firewalld?"; then
  need_sudo
  for zone in $(sudo firewall-cmd --get-zones); do
    run sudo firewall-cmd --permanent --zone="$zone" --add-port=3389/tcp
  done
  run sudo firewall-cmd --reload
elif cmd_exists ufw && confirm "Open RDP 3389/tcp in UFW?"; then
  need_sudo
  run sudo ufw allow 3389/tcp
  run sudo ufw reload
fi

if cmd_exists kcmshell6 && confirm "Open the kRDP settings in KDE?"; then
  run kcmshell6 kcm_krdpserver
else
  info "Open System Settings and search for RDP or Remote Desktop."
fi
