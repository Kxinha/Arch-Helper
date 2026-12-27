#!/usr/bin/env bash
# Copyright (C) 2026 Kxinha. This credit must be kept, see the end of LICENSE.
# SPDX-License-Identifier: GPL-3.0-or-later

set -Eeuo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
source "$ROOT_DIR/lib/ui.sh"

title "Diagnostics: Boot performance"

need_cmd systemd-analyze

section "Time"
systemd-analyze time --no-pager || true

section "Blame top 30"
systemd-analyze blame --no-pager | sed -n '1,30p' || true

section "Critical chain"
systemd-analyze critical-chain --no-pager || true
