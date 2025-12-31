# ~/.config/zsh/snippets/data_engineering.zsh

# 1. Core function definition
setup_data_env() {
    export JAVA_HOME="/opt/jdk-21.0.9/"
    export SPARK_HOME="$HOME/.local/share/spark/spark-4.0.1-bin-hadoop3"
    
    # typeset -U asegura que no duplicamos en el PATH
    typeset -U path PATH
    path=("$JAVA_HOME/bin" "$SPARK_HOME/bin" "$SPARK_HOME/sbin" $path)
    
    echo "🚀 Spark & Java Environment Loaded"
}

# 2. The 'Stubs' for automatic loading
# Si ejecutas cualquiera de estos, se cargará el entorno automáticamente
spark-shell pyspark spark-submit() {
    unfunction spark-shell pyspark spark-submit
    setup_data_env
    $0 "$@"
}
