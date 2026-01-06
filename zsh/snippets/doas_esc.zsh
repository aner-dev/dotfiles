# Function that adds 'doas' to the beginning of the current line
doas-command-line() {
    [[ -z $BUFFER ]] && LBUFFER="$(fc -ln -1)"
    if [[ $BUFFER == doas\ * ]]; then
        LBUFFER="${LBUFFER#doas }"
    else
        LBUFFER="doas $LBUFFER"
    fi
    CURSOR=$#BUFFER
}

# Create the ZLE (Zsh Line Editor) widget
zle -N doas-command-line

# Bindkey for Esc-Esc
bindkey -M emacs '\e\e' doas-command-line
bindkey -M vicmd '\e\e' doas-command-line
bindkey -M viins '\e\e' doas-command-line
