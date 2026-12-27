#!/usr/bin/env bash
# Copyright (C) 2026 Kxinha. This credit must be kept, see the end of LICENSE.
# SPDX-License-Identifier: GPL-3.0-or-later

set -Eeuo pipefail

# Downloads the newest ArchHelper from GitHub and installs it over this copy.

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
source "$ROOT_DIR/lib/ui.sh"

ARCHIVE_URL="${ARCHHELPER_ARCHIVE_URL:-https://github.com/Kxinha/Arch-Helper/archive/refs/heads/main.tar.gz}"

section "Update ArchHelper"

# Bash reads scripts while they run, so everything is in a function that exits.
main() {
  if [[ -d "$ROOT_DIR/.git" ]]; then
    need_cmd git
    local before after
    before="$(git -C "$ROOT_DIR" rev-parse HEAD)"
    git -C "$ROOT_DIR" pull --ff-only
    after="$(git -C "$ROOT_DIR" rev-parse HEAD)"
    if [[ "$before" == "$after" ]]; then
      ok "You already have the latest version."
      exit 0
    fi
  else
    need_cmd curl
    need_cmd tar
    local tmp new
    tmp="$(mktemp -d)"
    trap 'rm -rf "$tmp"' EXIT
    info "Downloading the latest version from GitHub"
    curl -fL --progress-bar "$ARCHIVE_URL" -o "$tmp/archhelper.tar.gz"
    mkdir "$tmp/new"
    tar -xzf "$tmp/archhelper.tar.gz" -C "$tmp/new" --strip-components=1 --no-same-owner
    new="$tmp/new"
    [[ -f "$new/tui-arch-helper.sh" && -f "$new/lib/ui.sh" ]] || { fail "The download is not a complete ArchHelper."; exit 1; }
    find "$new" -type f -name '*.sh' -exec chmod +x {} +
    local f changed=0
    while IFS= read -r -d '' f; do
      cmp -s "$new/$f" "$ROOT_DIR/$f" || changed=1
    done < <(cd "$new" && find . -type f -print0)
    if ((changed == 0)); then
      ok "You already have the latest version."
      exit 0
    fi
    # Remove each old file first: overwriting one in place breaks a script that is still running.
    (cd "$new" && find . -type f -print0) | while IFS= read -r -d '' f; do
      mkdir -p "$ROOT_DIR/$(dirname "$f")"
      cp "$new/$f" "$ROOT_DIR/$f.archhelper-new"
      mv -f "$ROOT_DIR/$f.archhelper-new" "$ROOT_DIR/$f"
    done
  fi
  touch "$ROOT_DIR/.restart"
  ok "ArchHelper was updated. It restarts now."
  exit 0
}
main
