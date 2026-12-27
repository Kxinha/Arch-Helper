#!/usr/bin/env bash
# Copyright (C) 2026 Kxinha. This credit must be kept, see the end of LICENSE.
# SPDX-License-Identifier: GPL-3.0-or-later

set -Eeuo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
source "$ROOT_DIR/lib/ui.sh"

title "SoundWire"

if confirm "Install soundwire with the AUR helper?"; then
  aur_install soundwire
fi

if confirm "Install the PipeWire/PulseAudio dependencies?"; then
  pacman_install pipewire-pulse pipewire-alsa pavucontrol
fi

if cmd_exists ufw && confirm "Open the SoundWire ports in UFW?"; then
  need_sudo
  run sudo ufw allow 59011/udp
  run sudo ufw allow 59010/udp
  run sudo ufw reload
elif cmd_exists firewall-cmd && confirm "Open the SoundWire ports in firewalld?"; then
  need_sudo
  for zone in $(sudo firewall-cmd --get-zones); do
    run sudo firewall-cmd --permanent --zone="$zone" --add-port=59011/udp
    run sudo firewall-cmd --permanent --zone="$zone" --add-port=59010/udp
  done
  run sudo firewall-cmd --reload
fi

section "Audio server"
pactl info 2>/dev/null | grep "Server Name" || warn "pactl unavailable"
