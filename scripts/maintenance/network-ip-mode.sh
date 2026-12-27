#!/usr/bin/env bash
# Copyright (C) 2026 Kxinha. This credit must be kept, see the end of LICENSE.
# SPDX-License-Identifier: GPL-3.0-or-later

set -Eeuo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
source "$ROOT_DIR/lib/ui.sh"

mask_to_prefix() {
  local mask="$1"
  local IFS=.
  local -a octets
  local octet prefix=0

  if [[ "$mask" =~ ^[0-9]{1,2}$ ]] && ((mask >= 0 && mask <= 32)); then
    printf '%s' "$mask"
    return 0
  fi

  read -r -a octets <<< "$mask"
  if ((${#octets[@]} != 4)); then
    return 1
  fi

  for octet in "${octets[@]}"; do
    case "$octet" in
      255) prefix=$((prefix + 8)) ;;
      254) prefix=$((prefix + 7)) ;;
      252) prefix=$((prefix + 6)) ;;
      248) prefix=$((prefix + 5)) ;;
      240) prefix=$((prefix + 4)) ;;
      224) prefix=$((prefix + 3)) ;;
      192) prefix=$((prefix + 2)) ;;
      128) prefix=$((prefix + 1)) ;;
      0) ;;
      *) return 1 ;;
    esac
  done

  printf '%s' "$prefix"
}

active_connection() {
  nmcli -t -f NAME,DEVICE connection show --active 2>/dev/null | awk -F: '$2 != "" {print $1; exit}'
}

title "Network: static IP or DHCP"

need_cmd nmcli

section "Current state"
run nmcli device status || true
printf '\n'
run nmcli connection show --active || true

default_conn="$(active_connection || true)"
printf '\n%bNetworkManager profile [%s]: %b' "$ARCH_BLUE" "${default_conn:-none active}" "$RESET"
read -r conn
conn="${conn:-$default_conn}"

if [[ -z "$conn" ]]; then
  fail "Enter a valid NetworkManager profile."
  exit 1
fi

printf '\n'
menu_item 1 "Set a static IPv4 address"
menu_item 2 "Switch IPv4 back to DHCP"
menu_back
read_choice mode

case "$mode" in
  1)
    printf '%bIPv4 address, e.g. 192.168.0.50: %b' "$ARCH_BLUE" "$RESET"
    read -r ip
    printf '%bNetmask or prefix, e.g. 255.255.255.0 or 24: %b' "$ARCH_BLUE" "$RESET"
    read -r mask
    printf '%bGateway, e.g. 192.168.0.1: %b' "$ARCH_BLUE" "$RESET"
    read -r gw
    printf '%bDNS [1.1.1.1 8.8.8.8]: %b' "$ARCH_BLUE" "$RESET"
    read -r dns
    dns="${dns:-1.1.1.1 8.8.8.8}"

    prefix="$(mask_to_prefix "$mask")" || {
      fail "Invalid netmask/prefix: $mask"
      exit 1
    }

    if ! confirm "Apply static IPv4 $ip/$prefix with gateway $gw to profile \"$conn\"?"; then
      exit 0
    fi

    run nmcli connection modify "$conn" \
      ipv4.method manual \
      ipv4.addresses "$ip/$prefix" \
      ipv4.gateway "$gw" \
      ipv4.dns "$dns" \
      connection.autoconnect yes
    run nmcli connection down "$conn" || true
    run nmcli connection up "$conn"
    ;;
  2)
    if ! confirm "Switch profile \"$conn\" back to IPv4 via DHCP?"; then
      exit 0
    fi

    run nmcli connection modify "$conn" \
      ipv4.method auto \
      ipv4.addresses "" \
      ipv4.gateway "" \
      ipv4.dns "" \
      connection.autoconnect yes
    run nmcli connection down "$conn" || true
    run nmcli connection up "$conn"
    ;;
  0|q|Q)
    exit 0
    ;;
  *)
    warn "Invalid option"
    exit 1
    ;;
esac

section "Network after the change"
nmcli device status || true
printf '\n'
nmcli connection show --active || true
