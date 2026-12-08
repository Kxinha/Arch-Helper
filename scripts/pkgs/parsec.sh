#!/usr/bin/env bash
set -Eeuo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
source "$ROOT_DIR/lib/ui.sh"

title "Parsec"

warn "On Linux, Parsec usually works only as a client, not as a host."
if confirm "Install parsec-bin with the AUR helper?"; then
  aur_install parsec-bin
fi
