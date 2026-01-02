# ~/.config/zsh/.zshrc

# setopt 
setopt dot_glob # include dotfiles 
setopt extended_glob # match ~ # ^ 
setopt autocd

# compinit
autoload -Uz compinit && compinit

# cmp opts 
zstyle ':completion:*' menu select # tab opens cmp menu
zstyle ':completion:*' completer _expand _complete _approximate
zstyle ':completion:*' use-cache yes
zstyle ':completion:*' cache-path "$XDG_CACHE_HOME/zsh/zcompcache"


# Ignore dirs 
zstyle ':completion:*:complete:-command-::*' ignored-patterns '*node_modules*'
zstyle ':completion:*:*:cd:*:directory-stack' ignored-patterns '..|.'

source <(fzf --zsh)

# vi mode 
bindkey -v 

# 'Capslock' as 'Escape' keyword
export KEYTIMEOUT=1 

# ARREGLO PARA TAB (Modo Vi)
bindkey -M viins '^I' expand-or-complete    # Tab en modo insertar
bindkey -M vicmd '^I' expand-or-complete    # Tab en modo comando


# Binds de borrar y flechas
bindkey '^?' backward-delete-char
bindkey '^h' backward-delete-char
bindkey -M viins '^[[1;5C' forward-word
bindkey -M viins '^[[1;5D' backward-word
bindkey '^H' backward-kill-word

# Si usas zsh-autosuggestions, esto acepta la sugerencia con Flecha Derecha
bindkey '^[[C' forward-char




# plugins
ZSH_PLUGINS_DIR="$HOME/.config/zsh/plugins/"

source $ZSH_PLUGINS_DIR/alias-tips/alias-tips.plugin.zsh

source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh

# source all files in $XDG_CONFIG_HOME/zsh/conf.d/ 
for file in ~/.config/zsh/conf.d/*.zsh; do
    source "$file"
done

# personal snippets
source "$ZDOTDIR/snippets/spark_setup.zsh"
source "$ZDOTDIR/snippets/doas_esc.zsh"



# zoxide 
eval "$(zoxide init zsh)" 
# atuin
eval "$(atuin init zsh)"

# bat
export PAGER='bat'
export BATPAGER='less -RF'
export BAT_CONFIG_PATH="$HOME/.config/bat/config"
export BAT_CONFIG_DIR="$HOME/.config/bat"

# source aliases (ALWAYS at the end of the file)
source $ZDOTDIR/aliases.zsh


# Docker/Podman/Ollama/AWS
# containers (docker/podman)
export DOCKER_HOST=unix:///run/user/$(id -u)/podman/podman.sock
export CONTAINERS_STORAGE_ROOT=$HOME/.local/share/containers
export OLLAMA_MODELS="/home/aner/code/ai/ollama_models"

# fnm
if [[ -n "$FNM_MULTISHELL_PATH" ]]; then
    # already in PATH, don't do nothing
else
    eval "$(fnm env --use-on-cd --version-file-strategy=recursive --shell zsh)"
fi





# airflow 
#autoload bashcompinit 
#bashcompinit 
#eval "$(register-python-argcomplete airflow)"
eval "$(ast-grep completions)"

# Forzar Tab al final de la config para que nadie lo pise
bindkey -M viins '^I' complete-word
bindkey -M viins '^[[Z' reverse-menu-complete # shift+tab go back in the menu
bindkey -M emacs '^I' complete-word
# starship
eval "$(starship init zsh)"

