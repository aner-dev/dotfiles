# ~/.zprofile

# XDG base directory 

export XDG_RUNTIME_DIR="/run/user/$(id -u)"
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_CACHE_HOME="$HOME/.cache"
export ZDOTDIR="$XDG_CONFIG_HOME/zsh"
export ZSH_COMPDUMP="$ZDOTDIR/.zcompdump"

# ssh agent 
export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/ssh-agent.socket" # define socket path

# Trigger agent with that path if it not exists 
if ! pgrep -u "$USER" ssh-agent > /dev/null; then
    ssh-agent -a "$SSH_AUTH_SOCK" > /dev/null
fi
# VARIABLES ide & shell
export EDITOR="vim"
export VISUAL="vim"
export TERMINAL="wezterm"
export BROWSER="tor"
export BROWSER2="librewolf"
export BROWSER3="brave"
export XPROFILE="$XDG_CONFIG_HOME/x11/xprofile"
export XINITRC="$XDG_CONFIG_HOME/x11/xinitrc"


# Ejemplo para limpiar el home
export CARGO_HOME="$HOME/.local/share/cargo"
export RUSTUP_HOME="$HOME/.local/share/rustup"
export PYTHONSTARTUP="$XDG_CONFIG_HOME/python/pythonrc"

# obsidian 
export OBSIDIAN_VAULT="$HOME/documents/obsidian/pkm"



# zsh/shell history 
HISTSIZE=1000000 
SAVEHIST=1000000 
HISTFILE="$XDG_CACHE_HOME/zsh_history"
HISTCONTROL=ignoreboth 

# --- GO XDG SETUP ---
export GOPATH="$HOME/.local/share/go"
export GOBIN="$HOME/.local/bin"  
export PATH="$GOBIN:$PATH"


# Docker/Podman/Ollama/AWS
# containers (docker/podman)
export DOCKER_HOST=unix:///run/user/$(id -u)/podman/podman.sock
export CONTAINERS_STORAGE_ROOT=$HOME/.local/share/containers
export OLLAMA_MODELS="/home/aner/code/ai/ollama_models"



# set 'software' if deactivate QtWebEngine acceleration per hardware (qutebrowser) is wanted 
#export QT_QUICK_BACKEND=software

# PATH path definition 
typeset -U path

path=(
  "$HOME/.local/bin"
  "$HOME/bin"
  "$HOME/.cargo/bin"
  "/usr/local/go/bin"
  "/usr/local/bin"
  "/usr/bin"
  "/bin"
  "/usr/local/sbin"
  "/usr/sbin"
  "/sbin"
  $path 
  )
export PATH 



