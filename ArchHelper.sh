#!/usr/bin/env bash
# Copyright (C) 2026 Kxinha. This credit must be kept, see the end of LICENSE.
# SPDX-License-Identifier: GPL-3.0-or-later

set -Eeuo pipefail

APP_NAME="${ARCHHELPER_APP_NAME:-ArchHelper}"
REPO_OWNER="${ARCHHELPER_REPO_OWNER:-Kxinha}"
REPO_NAME="${ARCHHELPER_REPO_NAME:-Arch-Helper}"
BRANCH="${ARCHHELPER_BRANCH:-main}"
ARCHIVE_URL="${ARCHHELPER_ARCHIVE_URL:-https://github.com/${REPO_OWNER}/${REPO_NAME}/archive/refs/heads/${BRANCH}.tar.gz}"

info() {
  printf '[ArchHelper] %s\n' "$*"
}

fail() {
  printf '[ArchHelper][error] %s\n' "$*" >&2
  exit 1
}

need_cmd() {
  command -v "$1" >/dev/null 2>&1 || fail "Required command not found: $1"
}

download_file() {
  local url="$1"
  local output="$2"

  if command -v curl >/dev/null 2>&1; then
    curl -fL --progress-bar "$url" -o "$output"
  elif command -v wget >/dev/null 2>&1; then
    wget -O "$output" "$url"
  else
    fail "Install curl or wget to download ArchHelper."
  fi
}

if [[ "$(id -u)" == "0" ]]; then
  fail "Do not run the launcher as root. Run it as your normal user; the TUI asks for sudo when it needs it."
fi

need_cmd tar
need_cmd date

DOWNLOAD_DIR="${XDG_DOWNLOAD_DIR:-$HOME/Downloads}"
INSTALL_DIR="$DOWNLOAD_DIR/$APP_NAME"
ARCHIVE_PATH="$DOWNLOAD_DIR/${APP_NAME}-${BRANCH}.tar.gz"
EXTRACT_DIR="$DOWNLOAD_DIR/.${APP_NAME}-extract-$$"
EXTRACTED_DIR="$EXTRACT_DIR/${REPO_NAME}-${BRANCH}"

cleanup() {
  rm -rf "$EXTRACT_DIR"
}
trap cleanup EXIT

mkdir -p "$DOWNLOAD_DIR"

info "Repository: ${REPO_OWNER}/${REPO_NAME} (${BRANCH})"
info "Downloading the .tar.gz package to: $ARCHIVE_PATH"
download_file "$ARCHIVE_URL" "$ARCHIVE_PATH"

info "Extracting into: $DOWNLOAD_DIR"
rm -rf "$EXTRACT_DIR"
mkdir -p "$EXTRACT_DIR"
tar -xzf "$ARCHIVE_PATH" -C "$EXTRACT_DIR"

if [[ ! -d "$EXTRACTED_DIR" ]]; then
  found_dir="$(find "$EXTRACT_DIR" -mindepth 1 -maxdepth 1 -type d | head -n 1)"
  [[ -n "${found_dir:-}" ]] || fail "Could not find the extracted directory."
  EXTRACTED_DIR="$found_dir"
fi

if [[ -e "$INSTALL_DIR" ]]; then
  BACKUP_DIR="${INSTALL_DIR}.bak.$(date +%Y%m%d-%H%M%S)"
  info "Previous installation found. Moving it to: $BACKUP_DIR"
  mv "$INSTALL_DIR" "$BACKUP_DIR"
fi

mv "$EXTRACTED_DIR" "$INSTALL_DIR"
find "$INSTALL_DIR" -type f -name '*.sh' -exec chmod +x {} +

ENTRYPOINT="$INSTALL_DIR/tui-arch-helper.sh"
[[ -f "$ENTRYPOINT" ]] || fail "Main entry point not found: $ENTRYPOINT"

info "ArchHelper installed in: $INSTALL_DIR"
info "Starting the TUI..."

if [[ -z "${ARCHHELPER_NO_TTY:-}" && -r /dev/tty ]]; then
  exec bash "$ENTRYPOINT" < /dev/tty
fi

exec bash "$ENTRYPOINT"
