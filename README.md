# tmux-paste-image

> **DEPRECATED** — Claude Code now supports native image pasting with Ctrl+V / Cmd+V. This plugin is no longer needed.

~~Paste clipboard images into tmux. Saves to file, sends path to your pane.~~

~~Perfect for pasting screenshots into Claude Code, vim, or any CLI tool that accepts file paths.~~

## How it works

1. Copy/screenshot an image to your clipboard
2. Press **prefix + P** in tmux
3. The image is saved to `~/.cache/tmux-paste-image/` and the file path is typed into your pane

## Install

### With TPM (recommended)

Add to your `~/.tmux.conf`:

```tmux
set -g @plugin 'idan-ben-ami/tmux-paste-image'
```

Press `prefix + I` to install.

### Manual

```bash
git clone https://github.com/idan-ben-ami/tmux-paste-image.git ~/.tmux/plugins/tmux-paste-image
```

Add to `~/.tmux.conf`:

```tmux
run-shell ~/.tmux/plugins/tmux-paste-image/paste_image.tmux
```

Reload: `tmux source-file ~/.tmux.conf`

## Configuration

All options are optional — defaults work out of the box.

```tmux
# Change the keybinding (default: P)
set -g @paste-image-key "I"

# Change the cache directory (default: ~/.cache/tmux-paste-image)
set -g @paste-image-dir "$HOME/Pictures/tmux-screenshots"
```

## Requirements

**macOS:**
```bash
brew install pngpaste
```

**Linux:**
```bash
apt install xclip   # Debian/Ubuntu
pacman -S xclip     # Arch
```

## License

MIT
