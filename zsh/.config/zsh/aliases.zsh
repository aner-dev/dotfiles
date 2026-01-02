# only atomic & frecuent aliases 
alias v='nvim'
alias ls='eza --icons'
alias ll='eza -lah --header'
alias ..='cd ..'
alias xc='xclip -selection clipboard'
alias cl='clear'
# reaload zshrc
alias reload='source ~/.config/zsh/.zshrc && echo "ZSH env reloaded"'
# openrc rc-services 
alias rcs='doas rc-service'
# cli
alias ls='eza'
alias la='eza -a'
alias ll='eza -lahG --header'
alias tree='eza --tree -L 2'
# config files nvim 
alias salias='source ~/.config/zsh/aliases.zsh'
alias valias='nvim ~/.config/zsh/aliases.zsh'
alias vzshrc='nvim ~/.config/zsh/.zshrc'
alias vz='nvim ~/.config/zsh/.zshrc'
alias vzp='nvim ~/.zprofile'
alias vzprofile='nvim ~/.zprofile'
alias vwez='nvim ~/.config/wezterm/wezterm.lua'
alias vw='nvim ~/.config/wezterm/wezterm.lua'
alias vx='nvim ~/.config/x11/xinitrc'
alias vi3='nvim ~/.config/i3/config'
alias ri3='source ~/.config/i3/config'
alias vqt='nvim ~/.config/qutebrowser/config.py'
alias sqt='source ~/.config/qutebrowser/config.py'
alias vpicom='nvim ~/.config/picom/picom.conf'
alias vbat='nvim ~/.config/bat/config'

alias szshrc='source ~/.config/zsh/.zshrc'
alias sz='source ~/.config/zsh/.zshrc'
alias svenv='source .venv/bin/activate'
alias si3='source ~/.config/i3/config'
# pactl set-sink-volume 
alias v10='pactl set-sink-volume @DEFAULT_SINK@ +10%'
alias v20='pactl set-sink-volume @DEFAULT_SINK@ +20%'
alias vd10='pactl set-sink-volume @DEFAULT_SINK@ -10%'
alias vd20='pactl set-sink-volume @DEFAULT_SINK@ -20%'

# browsers
#alias mullvad='cd ~/.local/share/mullvad-browser && ./start-mullvad-browser.desktop'
alias xc='xclip -selection clipboard'
alias t='tmux'
alias ff='fzf'
alias ob='~/Applications/Obsidian_841ea7c5f03edd057b05517f9c012fe7.AppImage &'
alias kp='keepassxc &'
alias discord='~/app/Discord/discord.desktop &'
alias oo='cd ~/obsidian/pkm/ && v'
alias tuta='cd ~/Applications/ && ./tutanota-desktop-linux.AppImage'
alias calc='galculator'
alias cryptomator='cd ~/app/ && ./cryptomator-1.17.1-x86_64.AppImage'
alias nextcloud='cd ~/app/ && ./Nextcloud-3.17.1-x86_64.AppImage'
# path aliases 
alias path='echo $PATH | tr ":" "\n"'
alias ssh-check='ssh-add -l' # ssh-agent check 
alias check-services='pgrep -l "ssh-agent|podman|ollama|java"'
alias nvc='cd $HOME/.config/nvim && vim'
alias pwdy="echo $(pwd) | xl-clipboard"
alias cl="clear"
alias ..="cd .."
# pacman 
alias pacman='sudo pacman -S'
alias pac='sudo pacman -S'
alias pacs='sudo pacman -Ss'
alias pacsyu='sudo pacman -Syu'
alias yaysyu='yay -Syu'
alias yayu='yay -Syu'
# browsers 
alias qt='qutebrowser &'
alias tor='cd ~/app/tor-browser && ./start-tor-browser.desktop'
# docker 
alias composeup='sudo rc-service docker start && sudo docker compose up -d'
alias composedown='sudo docker compose down && sudo rc-service docker stop'
alias composeps='sudo docker compose ps'
alias composelogs='sudo docker compose logs'
alias dcps='sudo docker compose ps'
alias composeclean='sudo docker compose down --remove-orphans'
alias docker-start='sudo rc-service docker start && sleep 3'
alias docker-stop='sudo rc-service docker stop'
alias docker-status='sudo rc-service docker status'
alias docker-r='sudo rc-service docker restart'
alias docker-down='docker-compose down && docker stop'
# nvim 
alias v='nvim'
alias anervim='NVIM_APPNAME=nvim-learning nvim'
alias avim='NVIM_APPNAME=nvim-learning nvim'
# comfy 
alias comfy='cd ~/code/ai/ComfyUI && source .venv/bin/activate && PYTORCH_ENABLE_MPS_FALLBACK=1 python main.py --cpu'
# scripts
alias pipersh='cd ~/scripts && ./piper-tts.sh'
alias vpip='cd ~/code/ai/piper/piper-voices/ && nvim sentences.csv'
# git 
alias gig='git add .gitignore'
alias gt='git status | bat'
alias gsxc='git status | xc'
# astronomer 
alias aps='astro dev ps'
alias astro-upclean='bash ~/scripts/astro_podman_cleanup.sh && astro dev start'
alias astro-up='podman rm -f $(podman ps -aq --filter status=exited) 2>/dev/null || true && astro dev start'
alias astro-r='astro dev restart'
alias astro-restart='astro dev restart'
alias astrorestart='astro dev restart'
alias astro-down='astro dev stop'
alias astro-stop='astro dev stop'
alias astro-p='astro dev stop'
alias astro-bash='astro dev bash'
alias astro-sh='astro dev bash'
alias astrops='astro dev ps'
alias astro-ps='astro dev ps'
# podman 
alias podvols='podman volume ls'
# dbt / data build tool 
alias dbt_run='podman exec -it $(podman ps -qf "name=scheduler") airflow dags trigger gold_layer_dbt_dag && tail -f logs/airflow/dbt.log'


# ~/.config/zsh/aliases.zsh

# Core
alias v='nvim'
alias cl='clear'
alias ..='cd ..'
alias t='tmux'
alias ff='fzf'
alias xc='xclip -selection clipboard'
alias pwdy="echo $(pwd) | xc"

# Eza (Mejor que ls)
alias ls='eza --icons'
alias la='eza -a --icons'
alias ll='eza -lah --header --icons'
alias tree='eza --tree -L 2 --icons'

# System (Artix/OpenRC/Pacman)
alias rcs='doas rc-service'
alias pac='sudo pacman -S'


# ~/.config/zsh/aliases.zsh

# Core
alias v='nvim'
alias cl='clear'
alias ..='cd ..'
alias t='tmux'
alias ff='fzf'
alias xc='xclip -selection clipboard'
alias pwdy="echo $(pwd) | xc"

# Eza (Mejor que ls)
alias ls='eza --icons'
alias la='eza -a --icons'
alias ll='eza -lah --header --icons'
alias tree='eza --tree -L 2 --icons'

# System (Artix/OpenRC/Pacman)
alias rcs='doas rc-service'
alias pac='sudo pacman -S'
alias pacs='sudo pacman -Ss'
alias pacsyu='sudo pacman -Syu'
alias yaysyu='yay -Syu'
alias yayu='yay -Syu'
alias svenv='source .venv/bin/activate'
# Apps
alias ob='~/Applications/Obsidian*.AppImage &'
alias kp='keepassxc &'
alias discord='~/app/Discord/discord.desktop &'
alias reload='source ~/.config/zsh/.zshrc && echo "ZSH env reloaded"'

alias valias='v ~/.config/zsh/aliases.zsh'
alias salias='source ~/.config/zsh/aliases.zsh'

alias ob='~/Applications/Obsidian*.AppImage &'
alias kp='keepassxc &'
alias discord='~/app/Discord/discord.desktop &'
alias reload='source ~/.config/zsh/.zshrc && echo "ZSH env reloaded"'

alias valias='v ~/.config/zsh/aliases.zsh'
alias salias='source ~/.config/zsh/aliases.zsh'

