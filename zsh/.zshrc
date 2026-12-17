# Zinit bootstrap
ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"
if [ ! -d "$ZINIT_HOME" ]; then
  mkdir -p "$(dirname "$ZINIT_HOME")"
  git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
fi
source "${ZINIT_HOME}/zinit.zsh"

# History & completion basics
HISTFILE="${HOME}/.zsh_history"
HISTSIZE=10000
SAVEHIST=10000
setopt APPEND_HISTORY SHARE_HISTORY HIST_IGNORE_DUPS HIST_IGNORE_SPACE

zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' menu select

# Plugins (Zinit Turbo mode)
zinit ice wait lucid
zinit snippet OMZL::git.zsh

zinit ice wait lucid
zinit snippet OMZP::git

zinit ice wait lucid blockf atpull'zinit creinstall -q .'
zinit light zsh-users/zsh-completions

zinit ice wait lucid atload'_zsh_autosuggest_start; bindkey "^y" autosuggest-accept'
zinit light zsh-users/zsh-autosuggestions

zinit ice wait lucid atinit'zicompinit; zicdreplay' atload'[[ $FAST_THEME_NAME != catppuccin-mocha ]] && fast-theme -q XDG:catppuccin-mocha'
zinit light zdharma-continuum/fast-syntax-highlighting

# PATH
export PATH="$HOME/.local/bin:$PATH"

# Starship prompt
if command -v starship >/dev/null 2>&1; then
  eval "$(starship init zsh)"
fi

# Import Aliases 
[ -f "${XDG_CONFIG_HOME:-$HOME/.config}/zsh/aliases.zsh" ] && source "${XDG_CONFIG_HOME:-$HOME/.config}/zsh/aliases.zsh"

# Machine-local secrets and overrides (not tracked in git)
[ -f "$HOME/.zshrc.local" ] && source "$HOME/.zshrc.local"

# Terminal MOTD
if [[ -o interactive && -t 1 ]] && command -v fastfetch >/dev/null 2>&1; then
  fastfetch
fi
