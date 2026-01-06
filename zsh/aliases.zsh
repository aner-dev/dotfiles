# nvim 
alias v='nvim'
alias anervim='NVIM_APPNAME=nvim-learning nvim'
alias avim='NVIM_APPNAME=nvim-learning nvim'
alias oo='cd ~/documents/obsidian/pkm/ && v'
# ls / eza 
alias ls='eza --icons --group-directories-first'
#FIXME: alias ll='eza -lh --icons --grid --group-directories-first --theme-file=~/.config/eza/themes/eza-themes/themes/catppuccin.yml'
alias lah='eza -lahG --header'
alias la='eza -a'
alias tree='eza --tree -L 2'

alias ..='cd ..'
alias xc='xclip -selection clipboard'
alias cl='clear'
# reaload zshrc
alias reload='source ~/.config/zsh/.zshrc && echo "ZSH env reloaded"'
# openrc rc-services 
alias rcs='doas rc-service'
# config files nvim 
alias salias='source ~/.config/zsh/aliases.zsh'
alias valias='nvim ~/.config/zsh/aliases.zsh'
alias vzshrc='nvim ~/.config/zsh/.zshrc'
alias vz='nvim ~/.config/zsh/.zshrc'
alias vzp='nvim ~/.zprofile'
alias vzprofile='nvim ~/.zprofile'
alias vwhelp='nvim ~/.config/wezterm/README.md'
alias vwzhelp='nvim ~/.config/wezterm/README.md'
alias vwzh='nvim ~/.config/wezterm/README.md'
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
alias szp='source ~/.zprofile' 
alias svenv='source .venv/bin/activate'
alias si3='source ~/.config/i3/config'
# pactl set-sink-volume 
alias v10='pactl set-sink-volume @DEFAULT_SINK@ +10%'
alias v20='pactl set-sink-volume @DEFAULT_SINK@ +20%'
alias vd10='pactl set-sink-volume @DEFAULT_SINK@ -10%'
alias vd20='pactl set-sink-volume @DEFAULT_SINK@ -20%'

# browsers
#alias mullvad='cd ~/.local/share/mullvad-browser && ./start-mullvad-browser.desktop'
alias ff='fzf'
alias ob='$HOME/.local/bin/obsidian.appimage &'
alias kp='keepassxc &'
alias discord='~/app/Discord/discord.desktop &'
alias tuta='$HOME/.local/bin/tutanota-desktop-linux_96c209d0c8b75e2e41d0846f1d4c39b7.AppImage &'
alias calc='galculator'
alias cryptomator='cd ~/app/ && ./cryptomator-1.17.1-x86_64.AppImage'
alias nextcloud='cd ~/app/ && ./Nextcloud-3.17.1-x86_64.AppImage'

# linkedin 
alias bravelk='brave --app=https://www.linkedin.com/messaging/'
alias lk='brave --app=https://www.linkedin.com/messaging/'
alias brave='brave &'
alias br='brave &'

# path aliases 
alias path='echo $PATH | tr ":" "\n"'
alias ssh-check='ssh-add -l' 
alias check-services='pgrep -l "ssh-agent|podman|ollama|java"'
alias nvc='cd $HOME/.config/nvim && vim'
alias pwdy="echo $(pwd) | xl-clipboard"

# pacman 
alias pacman='doas pacman -S'
alias pac='doas pacman -S'
alias pacs='doas pacman -Ss'
alias pacsyu='doas pacman -Syu'
alias yaysyu='yay -Syu'
alias yayu='yay -Syu'
alias yays='yay -Ss'

# browsers 
alias qt='qutebrowser &'
alias tor='cd ~/app/tor-browser && ./start-tor-browser.desktop'

# docker / podman
alias podvols='podman volume ls'
alias composeup='doas rc-service docker start && sudo docker compose up -d'
alias composedown='doas docker compose down && sudo rc-service docker stop'
alias composeps='doas docker compose ps'
alias composelogs='doas docker compose logs'
alias dcps='doas docker compose ps'
alias composeclean='doas docker compose down --remove-orphans'
alias docker-start='doas rc-service docker start && sleep 3'
alias docker-stop='doas rc-service docker stop'
alias docker-status='doas rc-service docker status'
alias docker-r='doas rc-service docker restart'
alias docker-down='docker-compose down && docker stop'

# comfy 
alias comfy='cd ~/code/ai/ComfyUI && source .venv/bin/activate && PYTORCH_ENABLE_MPS_FALLBACK=1 python main.py --cpu'

# scripts
alias pipersh='cd ~/scripts && ./piper-tts.sh'
alias vpip='cd ~/code/ai/piper/piper-voices/ && nvim sentences.csv'

# git 
alias gig='git add .gitignore'
alias gs='git -c color.status=always status | bat --style=plain'
alias gsxc='git status | xc'
alias vgi='v .gitignore'
alias vignore='v .gitignore'

# astronomer 
alias aps='astro dev ps'
alias astro-upclean='bash ~/scripts/astro_podman_cleanup.sh && astro dev start'
alias astro-up='podman rm -f $(podman ps -aq --filter status=exited) 2>/dev/null || true && astro dev start'
alias astrorun='astro dev start'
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


# data engineering 

# dbt / data build tool 
alias dbt_run='podman exec -it $(podman ps -qf "name=scheduler") airflow dags trigger gold_layer_dbt_dag && tail -f logs/airflow/dbt.log'

# rm-improved
alias ru='rip --unbury'
alias rs='rip --seance'
