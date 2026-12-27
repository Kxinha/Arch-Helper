#!/usr/bin/env bash
# Copyright (C) 2026 Kxinha. This credit must be kept, see the end of LICENSE.
# SPDX-License-Identifier: GPL-3.0-or-later

set -Eeuo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
source "$ROOT_DIR/lib/ui.sh"

title "Diagnostics: Network"

section "IP"
ip -brief address 2>/dev/null || hostname -I 2>/dev/null || true

section "Default route"
ip route show default 2>/dev/null || true

section "DNS"
if cmd_exists resolvectl; then
  resolvectl dns 2>/dev/null || true
  resolvectl status 2>/dev/null | sed -n '1,120p' || true
else
  sed -n '1,120p' /etc/resolv.conf 2>/dev/null || true
fi

section "NetworkManager"
if cmd_exists nmcli; then
  nmcli general status
  printf '\nDevices:\n'
  nmcli device status
  printf '\nConnections:\n'
  nmcli connection show --active
else
  warn "nmcli not found"
fi
