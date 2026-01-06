# ~/.config/zsh/conf.d/functions.zsh

# Ir al Vault de Obsidian rápidamente
oo() {
  cd ~/obsidian/pkm/ && nvim .
}

# Check de servicios activos para Data Engineering
check-services() {
  pgrep -l "ssh-agent|podman|ollama|java"
}

# Extraer PATH de forma legible
alias path='echo $PATH | tr ":" "\n"'

# Control de Volumen (Ergonomía)
vup() { pactl set-sink-volume @DEFAULT_SINK@ +${1:-10}% }
vdown() { pactl set-sink-volume @DEFAULT_SINK@ -${1:-10}% }

# Wezterm 
function wzkeys() {
  echo "--- WEZTERM CHEATSHEET ---"
  echo "L + w : Workspaces (Fuzzy)"
  echo "L + S : New Workspace"
  echo "L + $ : Rename Workspace"
  echo "L + e/E : Edit Scrollback in Nvim"
  echo "ALT + h/j/k/l : Navigate Panes"
  # ... añade los que más olvides
}
