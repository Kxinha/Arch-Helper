#!/usr/bin/env bash
# Copyright (C) 2026 Kxinha. This credit must be kept, see the end of LICENSE.
# SPDX-License-Identifier: GPL-3.0-or-later

set -Eeuo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
source "$ROOT_DIR/lib/ui.sh"

title "Unlock a user locked out by failed passwords"

printf '%bUser [%s]: %b' "$ARCH_BLUE" "$USER" "$RESET"
read -r target_user
target_user="${target_user:-$USER}"

if confirm "Reset faillock for user $target_user?"; then
  need_sudo
  run sudo faillock --user "$target_user" --reset
fi
