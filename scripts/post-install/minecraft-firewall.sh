#!/usr/bin/env bash
# Copyright (C) 2026 Kxinha. This credit must be kept, see the end of LICENSE.
# SPDX-License-Identifier: GPL-3.0-or-later

set -Eeuo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
source "$ROOT_DIR/lib/ui.sh"

title "Firewall: Minecraft 25565"

if ! confirm "Open port 25565 TCP/UDP in every firewalld zone?"; then
  exit 0
fi

need_cmd firewall-cmd
need_sudo

for zone in $(sudo firewall-cmd --get-zones); do
  run sudo firewall-cmd --permanent --zone="$zone" --add-port=25565/tcp
  run sudo firewall-cmd --permanent --zone="$zone" --add-port=25565/udp
done
run sudo firewall-cmd --reload
ok "Port 25565 opened."
