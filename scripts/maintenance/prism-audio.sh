#!/usr/bin/env bash
# Copyright (C) 2026 Kxinha. This credit must be kept, see the end of LICENSE.
# SPDX-License-Identifier: GPL-3.0-or-later

set -Eeuo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
source "$ROOT_DIR/lib/ui.sh"

title "PrismLauncher: robotic audio"

config="$HOME/.alsoftrc"
if [[ -f "$config" ]]; then
  backup="$config.bak.$(date +%F-%H%M%S)"
  run cp "$config" "$backup"
fi

if confirm "Force OpenAL/PrismLauncher to use PulseAudio on top of PipeWire?"; then
  cat > "$config" <<'EOF'
drivers=pulse
EOF
  ok "Config written to $config"
  info "To test a single run: ALSOFT_DRIVERS=pulse prismlauncher"
fi
