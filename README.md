# dotfiles (Omarchy 4 / Quattro)

Personal configuration files for **Omarchy 4 (Arch Linux + Hyprland + Quickshell)** managed with **GNU Stow**.

## Directory Structure (Stow Packages)

Each top-level package directory mirrors `$HOME` and is linked with `stow --no-folding -t ~ <pkg>`:

| Package | Target Path(s) | Purpose |
| --- | --- | --- |
| `bash` | `~/.bashrc`, `~/.bash_profile` | Bash interactive/login shell (stays on `bash`, no `zsh`) |
| `hypr` | `~/.config/hypr/*` | Hyprland Lua overrides (`bindings.lua`, `input.lua`, etc.) |
| `ghostty` | `~/.config/ghostty/config` | Ghostty terminal config (default terminal) |
| `fcitx5` | `~/.config/fcitx5/{config,profile,conf/*}` | Fcitx5 IM config (excludes auto-generated `cached_layouts`) |
| `mozc` | `~/.config/mozc/config1.db` | Mozc config forcing half-width space (excludes history/key DBs) |
| `omarchy` | `~/.config/omarchy/{shell.json,shell.toml,keyboard-layouts,extensions/omarchy-menu.jsonc}` | Omarchy shell bar/dock/idle, font scale, menu extensions |
| `starship` | `~/.config/starship.toml` | Starship prompt |
| `btop` | `~/.config/btop/btop.conf` | btop resource monitor |
| `git` | `~/.config/git/config` | Git aliases and workflow defaults (GitHub noreply email) |
| `xdg` | `~/.config/{xdg-terminals.list,chrome-flags.conf,chromium-flags.conf,environment.d/*}` | Default terminal list & browser Wayland flags |

Helper scripts (not stowed):
- `scripts/mozc-set-halfwidth-space.sh`: Regenerates `~/.config/mozc/config1.db` using `protoc` (`space_character_form = FUNDAMENTAL_HALF_WIDTH`).

## Setup / Re-apply (GNU Stow)

> Always use `--no-folding` so directories like `~/.config/mozc/` and `~/.config/fcitx5/conf/` stay real directories and runtime/private files (`.history.db`, `.encrypt_key.db`, `cached_layouts`) are never written into this repository.

```bash
cd ~/dotfiles

# Dry-run first
stow -n -v --no-folding -t ~ bash hypr ghostty fcitx5 mozc omarchy starship btop git xdg

# Apply all packages
stow --no-folding -t ~ bash hypr ghostty fcitx5 mozc omarchy starship btop git xdg

# Apply a single package
stow --no-folding -t ~ hypr

# If target files already exist and you want to adopt them (inspect `git diff` immediately after!)
stow --adopt --no-folding -t ~ <package>
git diff
```

After updating Hyprland configs:
```bash
hyprctl reload && hyprctl configerrors
```

## Why `~/config/` (`nvim`, `tmux`) Is Kept Separate

`nvim` and `tmux` are maintained in a separate repository (`~/config/`, `piku-2/config`) because they are shared with the **42 Tokyo** cluster environment. They are symlinked directly from `~/config/` (`~/.config/nvim`, `~/.config/tmux`) and are intentionally excluded from `~/dotfiles` to avoid duplication or conflicts.

## Intentionally Excluded Files (Public Repository Safety)

Because this repository is designed to be **public**, the following categories are strictly excluded and listed in `.gitignore`:

- **SSH / GPG keys**: `~/.ssh`, `~/.gnupg`, `*.pem`, `*.key`
- **Secrets, tokens & auth caches**: `.env`, `credentials`, `tokens`, `keyring`, `~/.config/gh/hosts.yml`
- **Browser profiles, cookies & history**: Chrome, Chromium, Brave, Edge, Firefox/Mozilla
- **Shell & tool history**: `~/.bash_history`, REPL histories
- **Mozc private/runtime files**: `~/.config/mozc/{.history.db,.encrypt_key.db,boundary.db,segment.db,.server.lock,.session.ipc}`
- **Personal notes & vaults**: Obsidian vaults, logs
- **Caches & auto-generated outputs**: `~/.config/fcitx5/conf/cached_layouts`, `~/.config/omarchy/themed/`, lock files, `.bak` files

## Summary of Changes from Omarchy 4 Defaults

1. **Hyprland keybindings (`~/.config/hypr/bindings.lua`)**:
   - `SUPER + SPACE` → Switch input language (`omarchy-input-method cycle`, default was Omarchy menu)
   - `SUPER + D` → Omarchy menu (`{ menu = "root" }`, default was unbound)
   - `SUPER + I` → Unbound (default was Switch input language)
   - All other Omarchy default bindings (including `CTRL+SPACE`, `SUPER+SHIFT+SPACE`, `SUPER+CTRL+SPACE`, `SUPER+ALT+SPACE`, `SUPER+SHIFT+I`, `SUPER+CTRL+I`, and arrow-key navigation without Vim `h/j/k/l` remap) remain untouched.
2. **Hyprland input (`~/.config/hypr/input.lua`)**:
   - Touchpad `natural_scroll = true`.
3. **Default terminal (`ghostty`)**:
   - Set via `omarchy default terminal ghostty` (`~/.config/xdg-terminals.list` → `com.mitchellh.ghostty.desktop`).
4. **Mozc half-width space (`~/.config/mozc/config1.db`)**:
   - `space_character_form = FUNDAMENTAL_HALF_WIDTH` (always inserts half-width space even in Japanese input mode).
5. **Shell**:
   - Kept on `bash` (no `zsh` migration).
