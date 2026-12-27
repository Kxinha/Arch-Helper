#!/usr/bin/env bash
# Copyright (C) 2026 Kxinha. This credit must be kept, see the end of LICENSE.
# SPDX-License-Identifier: GPL-3.0-or-later

set -Eeuo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
source "$ROOT_DIR/lib/ui.sh"

title "Codecs + PipeWire"

packages=(
  ffmpeg
  gst-plugins-base
  gst-plugins-good
  gst-plugins-bad
  gst-plugins-ugly
  gst-libav
  vlc
  mpv
  pipewire
  pipewire-audio
  pipewire-alsa
  pipewire-pulse
  pipewire-jack
  wireplumber
  gst-plugin-pipewire
  xdg-desktop-portal
  xdg-desktop-portal-kde
  kpipewire
  pavucontrol
  qpwgraph
)

optional_vlc_plugins=(
  vlc-plugin-ffmpeg
  vlc-plugins-base
  vlc-plugins-video-output
)

if ! confirm "Install codecs, PipeWire and audio/video tools?"; then
  exit 0
fi

pacman_install "${packages[@]}"

available_optional=()
for pkg in "${optional_vlc_plugins[@]}"; do
  if pacman -Si "$pkg" >/dev/null 2>&1; then
    available_optional+=("$pkg")
  fi
done
if ((${#available_optional[@]} > 0)); then
  info "Installing the VLC plugins available in the current repositories."
  pacman_install "${available_optional[@]}"
fi

section "PipeWire 48 kHz config"
mkdir -p "$HOME/.config/pipewire/pipewire.conf.d"
config="$HOME/.config/pipewire/pipewire.conf.d/10-sample-rate.conf"
if [[ -f "$config" ]]; then
  backup="$config.bak.$(date +%F-%H%M%S)"
  run cp "$config" "$backup"
fi
cat > "$config" <<'EOF'
context.properties = {
    default.clock.rate = 48000
    default.clock.allowed-rates = [ 48000 ]
}
EOF
ok "Config written to $config"
warn "Reboot afterwards to apply everything."
