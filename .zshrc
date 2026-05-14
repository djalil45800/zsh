# --- ENVIRONNEMENT ---
export WAYLAND_DISPLAY=wayland-1
export XDG_CURRENT_DESKTOP=sway
export MOZ_ENABLE_WAYLAND=1
export MOZ_USE_XINPUT2=1
export EDITOR='nvim'
export VISUAL='nvim'
export FILE_MANAGER="pcmanfm"
export XCURSOR_THEME=Bibata-Modern-Classic
export XCURSOR_SIZE=24
export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/.cargo/bin:$PATH"

# --- HISTORIQUE ---
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_REDUCE_BLANKS

# --- OPTIONS ZSH ---
setopt AUTO_CD
setopt CORRECT

# --- YAZI ---
function y() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
	command yazi "$@" --cwd-file="$tmp"
	IFS= read -r -d '' cwd < "$tmp"
	[ "$cwd" != "$PWD" ] && [ -d "$cwd" ] && builtin cd -- "$cwd"
	rm -f -- "$tmp"
}

# --- PLUGINS ---
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# --- FONCTIONS ---
mkcd() {
    mkdir -p "$1" && cd "$1"
}
update() {
    local comment="${1:-Update manuelle}"
    echo "--- Snapshot creation : $comment ---"
    sudo timeshift --create --comment "$comment"
    paru -Syu
}
idf.setup() {
    echo "Initializing ESP-IDF environment..."
    source /opt/esp-idf/export.sh >/dev/null 2>&1
    unset -f idf.py
    idf.py "$@"
}

# --- INITIALISATION ---
eval "$(zoxide init zsh)"
eval "$(starship init zsh)"
eval "$(fnm env --use-on-cd)"

# --- FZF ---
[ -f /usr/share/fzf/key-bindings.zsh ] && source /usr/share/fzf/key-bindings.zsh
[ -f /usr/share/fzf/completion.zsh ] && source /usr/share/fzf/completion.zsh

# --- NAVIGATION ---
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}' 

# --- KEYBINDS ---
autoload -U up-line-or-beginning-search
autoload -U down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search

# pnpm
export PNPM_HOME="/home/aed/.local/share/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end

# --- ALIAS ---
alias ls='eza --icons --group-directories-first'
alias cd='z'
alias cat='bat --paging=never'
alias grep='rg'
alias find='fd'
alias vim='nvim'
alias ex='ouch decompress'
alias compress='ouch compress'
alias launch="gio launch"
