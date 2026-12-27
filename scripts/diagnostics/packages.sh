#!/usr/bin/env bash
# Copyright (C) 2026 Kxinha. This credit must be kept, see the end of LICENSE.
# SPDX-License-Identifier: GPL-3.0-or-later

set -Eeuo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
source "$ROOT_DIR/lib/ui.sh"

title "Diagnostics: Packages"

need_cmd pacman

count_cmd() {
  { "$@" 2>/dev/null || true; } | awk 'NF {count++} END {print count + 0}'
}

section "pacman summary"
printf 'Total pacman: %s\n' "$(count_cmd pacman -Qq)"
printf 'Explicit: %s\n' "$(count_cmd pacman -Qqe)"
printf 'Dependencies: %s\n' "$(count_cmd pacman -Qqd)"
printf 'Orphans: %s\n' "$(count_cmd pacman -Qdtq)"
printf 'AUR/foreign: %s\n' "$(count_cmd pacman -Qqm)"

section "Orphans"
pacman -Qdtq 2>/dev/null || true

section "Foreign/AUR packages"
pacman -Qqm 2>/dev/null || true

section "Explicit packages - first 200"
pacman -Qqe 2>/dev/null | sed -n '1,200p'
