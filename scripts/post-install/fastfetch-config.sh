#!/usr/bin/env bash
# Copyright (C) 2026 Kxinha. This credit must be kept, see the end of LICENSE.
# SPDX-License-Identifier: GPL-3.0-or-later

set -Eeuo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
source "$ROOT_DIR/lib/ui.sh"

title "Fastfetch"

if ! confirm "Install fastfetch and apply the Arch config?"; then
  exit 0
fi

pacman_install fastfetch

mkdir -p "$HOME/.config/fastfetch"
config="$HOME/.config/fastfetch/config.jsonc"
if [[ -f "$config" ]]; then
  backup="$config.bak.$(date +%F-%H%M%S)"
  run cp "$config" "$backup"
fi

cat > "$config" <<'EOF'
{
  "$schema": "https://github.com/fastfetch-cli/fastfetch/raw/dev/doc/json_schema.json",

  "logo": {
    "type": "builtin",
    "source": "arch",
    "padding": {
      "right": 3
    },
    "color": {
      "1": "#1793D1",
      "2": "#333333"
    }
  },

  "display": {
    "separator": "  :: ",
    "color": {
      "keys": "#1793D1",
      "title": "#1793D1",
      "separator": "#333333"
    },
    "key": {
      "type": "both"
    }
  },

  "modules": [
    "title",
    "separator",
    "os",
    "host",
    "kernel",
    "uptime",
    "packages",
    "shell",
    "de",
    "wm",
    "terminal",
    "cpu",
    "gpu",
    "memory",
    "disk",
    "localip",
    "break",
    "colors"
  ]
}
EOF

ok "Config written to $config"
run fastfetch || true
