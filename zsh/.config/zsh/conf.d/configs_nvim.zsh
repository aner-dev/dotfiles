# ~/.config/zsh/conf.d/configs_nvim.zsh

# Master Function: vc (Edit Config)
# Uso: vc [type the namme of the file in fzf]
vc() {
  local files=(
    "$ZDOTDIR/.zshrc"
    "$ZDOTDIR/aliases.zsh"
    "$HOME/.zprofile"
    "$HOME/.config/i3/config"
    "$HOME/.config/wezterm/wezterm.lua"
    "$HOME/.config/picom/picom.conf"
    "$HOME/.config/qutebrowser/config.py"
    "$HOME/.config/starship.toml"
  )
  local choice=$(printf "%s\n" "${files[@]}" | fzf --prompt="Edit Config   ")
  [ -n "$choice" ] && nvim "$choice"
}

# Quick Aliases for daily use 
alias vz='nvim $ZDOTDIR/.zshrc'
alias va='nvim $ZDOTDIR/aliases.zsh'
alias vi3='nvim ~/.config/i3/config'
alias nvc='cd ~/.config/nvim && nvim'
