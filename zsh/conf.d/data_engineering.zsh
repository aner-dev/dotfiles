# ~/.config/zsh/conf.d/data_engineering.zsh

# Astro Manager (a)
a() {
  case $1 in
    up)      astro dev start ;;
    upclean) bash ~/scripts/astro_podman_cleanup.sh && astro dev start ;;
    stop|p)  astro dev stop ;;
    ps)      astro dev ps ;;
    r|restart) astro dev restart ;;
    sh|bash) astro dev bash ;;
    *)       command astro dev "$@" ;;
  esac
}

# Docker/Compose (d)
d() {
  case $1 in
    start) sudo rc-service docker start ;;
    stop)  sudo rc-service docker stop ;;
    up)    sudo docker compose up -d ;;
    down)  sudo docker compose down ;;
    ps)    sudo docker compose ps ;;
    *)     command docker "$@" ;;
  esac
}

# dbt
alias dbt_run='podman exec -it $(podman ps -qf "name=scheduler") airflow dags trigger gold_layer_dbt_dag'

# AI / Comfy / Piper
alias comfy='cd ~/code/ai/ComfyUI && source .venv/bin/activate && python main.py --cpu'
alias pipersh='cd ~/scripts && ./piper-tts.sh'
