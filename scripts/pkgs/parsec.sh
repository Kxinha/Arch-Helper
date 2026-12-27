#!/usr/bin/env bash
# Copyright (C) 2026 Kxinha. This credit must be kept, see the end of LICENSE.
# SPDX-License-Identifier: GPL-3.0-or-later

set -Eeuo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
source "$ROOT_DIR/lib/ui.sh"

title "Parsec"

warn "On Linux, Parsec usually works only as a client, not as a host."
if confirm "Install parsec-bin with the AUR helper?"; then
  aur_install parsec-bin
fi
