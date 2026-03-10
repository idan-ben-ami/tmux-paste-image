#!/usr/bin/env bash
# tmux-paste-image — Paste clipboard images into tmux
# TPM plugin entry point

CURRENT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

source "$CURRENT_DIR/scripts/helpers.sh"

# Read user options with defaults
paste_key=$(get_tmux_option "@paste-image-key" "P")
cache_dir=$(get_tmux_option "@paste-image-dir" "$HOME/.cache/tmux-paste-image")

# Register keybinding
tmux bind-key "$paste_key" run-shell "$CURRENT_DIR/scripts/paste_image.sh '$cache_dir'"
