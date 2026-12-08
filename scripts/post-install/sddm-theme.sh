#!/usr/bin/env bash
set -Eeuo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
source "$ROOT_DIR/lib/ui.sh"

title "SDDM: KDE login theme"

info "The recommended way is to change the theme from the KDE settings themselves."

if cmd_exists kcmshell6; then
  if confirm "Open the SDDM settings now?"; then
    run kcmshell6 kcm_sddm
  fi
elif cmd_exists kcmshell5; then
  if confirm "Open the SDDM settings now?"; then
    run kcmshell5 kcm_sddm
  fi
else
  warn "kcmshell not found. Open: System Settings > Colors & Themes > Login Screen (SDDM)."
fi
