#!/bin/bash
set -e

CURSOR_DIR="/home/ubuntu/.cursor"
XDG_CURSOR_DIR="${CURSOR_DIR}/xdg-config"

# Create .cursor directory (backed by the persisted volume)
mkdir -p "${CURSOR_DIR}"

# The Cursor CLI stores auth at ~/.config/cursor/auth.json (XDG path), not
# inside ~/.cursor/. We redirect ~/.config/cursor to a subdirectory of the
# persisted volume via symlink, so credentials survive container restarts.
mkdir -p "${XDG_CURSOR_DIR}"
mkdir -p "/home/ubuntu/.config"

if [ -e /home/ubuntu/.config/cursor ] && [ ! -L /home/ubuntu/.config/cursor ]; then
  # It's a real directory (e.g. from a previous run without this fix).
  # Merge its contents into the persisted location, then replace with symlink.
  cp -rn /home/ubuntu/.config/cursor/. "${XDG_CURSOR_DIR}/" 2>/dev/null || true
  rm -rf /home/ubuntu/.config/cursor
fi

if [ ! -e /home/ubuntu/.config/cursor ]; then
  ln -s "${XDG_CURSOR_DIR}" /home/ubuntu/.config/cursor
fi

exec "$@"
