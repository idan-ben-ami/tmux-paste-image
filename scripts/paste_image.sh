#!/usr/bin/env bash
# Paste clipboard image into tmux pane
# Saves image to file, sends path to the active pane.
#
# Supports: macOS (pngpaste), Linux (xclip)

CACHE_DIR="${1:-$HOME/.cache/tmux-paste-image}"
mkdir -p "$CACHE_DIR"

FILE="$CACHE_DIR/image_$(date +%Y-%m-%d_%H-%M-%S).png"

# Platform-specific clipboard image extraction
if [[ "$(uname)" == "Darwin" ]]; then
  if ! command -v pngpaste &>/dev/null; then
    tmux display-message "tmux-paste-image: pngpaste not found (brew install pngpaste)"
    exit 0
  fi
  pngpaste "$FILE" 2>/dev/null
else
  if ! command -v xclip &>/dev/null; then
    tmux display-message "tmux-paste-image: xclip not found (apt install xclip)"
    exit 0
  fi
  xclip -selection clipboard -t image/png -o > "$FILE" 2>/dev/null
fi

# Check if image was saved
if [ ! -s "$FILE" ]; then
  rm -f "$FILE"
  tmux display-message "tmux-paste-image: no image in clipboard"
  exit 0
fi

# Send path to active pane
tmux send-keys "$FILE"
