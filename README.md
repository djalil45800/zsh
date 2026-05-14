# ZSH Configuration

Wayland-native shell environment with modern tooling.

## Environment

| Variable | Value |
|---|---|
| `WAYLAND_DISPLAY` | `wayland-1` |
| `XDG_CURRENT_DESKTOP` | `sway` |
| `MOZ_ENABLE_WAYLAND` | `1` |
| `EDITOR` / `VISUAL` | `nvim` |
| `XCURSOR_THEME` | Bibata-Modern-Classic, 24px |

## Plugins

- **zsh-autosuggestions** — suggests commands based on history
- **zsh-syntax-highlighting** — real-time syntax colouring

## Tooling

| Tool | Integration |
|---|---|
| **zoxide** | Smarter `cd` — `z` replaces `cd` |
| **starship** | Prompt (single-line Tokyo Night) |
| **fnm** | Node version manager, auto-switch on `cd` |
| **fzf** | Fuzzy completion + key bindings (`Ctrl+T`, `Ctrl+R`) |

## Custom functions

| Function | Description |
|---|---|
| `y()` | Launch yazi, cd on quit |
| `mkcd()` | `mkdir -p` + `cd` |
| `update()` | Timeshift snapshot + `paru -Syu` |
| `idf.setup()` | Source ESP-IDF environment |

## Aliases

| Alias | Command |
|---|---|
| `ls` | `eza --icons --group-directories-first` |
| `cd` | `z` (zoxide) |
| `cat` | `bat --paging=never` |
| `grep` | `rg` (ripgrep) |
| `find` | `fd` |
| `vim` | `nvim` |
| `ex` | `ouch decompress` |
| `compress` | `ouch compress` |
| `launch` | `gio launch` |

## History

- 10 000 entries, `~/.zsh_history`
- Ignores consecutive duplicates, trims blanks
