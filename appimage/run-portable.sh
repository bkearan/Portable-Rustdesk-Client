#!/usr/bin/env bash
# Portable launcher for BKRustDesk AppImage on a FAT/exFAT stick
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
APP="$(ls "$DIR"/*.AppImage | head -1)"
TMP="${XDG_RUNTIME_DIR:-/tmp}/bkrustdesk"
mkdir -p "$TMP"
cp -f "$APP" "$TMP/"                     # keeps the original filename
BIN="$TMP/$(basename "$APP")"
chmod +x "$BIN"
# The app keeps its data next to $APPIMAGE. TARGET_APPIMAGE makes the runtime read
# the payload from, and report APPIMAGE as, the file on the stick, not the /tmp copy.
export TARGET_APPIMAGE="$APP"
# extract-and-run = no libfuse2 needed on the host
exec "$BIN" --appimage-extract-and-run "$@"
