#!/usr/bin/env bash
# Copyright (C) 2026 Kxinha. This credit must be kept, see the end of LICENSE.
# SPDX-License-Identifier: GPL-3.0-or-later

set -Eeuo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
source "$ROOT_DIR/lib/ui.sh"

title "Vesktop: lock the microphone volume"

config_dir="$HOME/.config/pipewire/pipewire-pulse.conf.d"
config="$config_dir/10-vesktop-block-source-volume.conf"

if [[ -f "$config" ]]; then
  backup="$config.bak.$(date +%F-%H%M%S)"
  run cp "$config" "$backup"
fi

if confirm "Create a PipeWire rule that stops Vesktop from changing the mic volume?"; then
  mkdir -p "$config_dir"
  cat > "$config" <<'EOF'
pulse.rules = [
  {
    matches = [
      { application.process.binary = "vesktop" }
    ]
    actions = {
      quirks = [ block-source-volume ]
    }
  }
]
EOF
  ok "Rule written to $config"
  warn "Restart the session or PipeWire to apply it."
fi
