# --- WEZTERM CONTROL TOTAL ---

# 1. Logs de Configuración (Lua/General)
# Abre una instancia nueva y escupe logs de info a la terminal actual
alias wzlog='WEZTERM_LOG=info wezterm start --'

# 2. Deep Graphics Debug (Tu "arma secreta" para el bug de scroll)
# Filtra específicamente por el frontend y el dibujado de ventanas
alias wzgpu='WEZTERM_LOG=wezterm_gui::frontend=debug,wezterm_gui::termwindow=debug wezterm start --'

# 3. Teclado Debug (Muestra qué secuencias de escape recibe WezTerm)
alias wzkeys='WEZTERM_LOG=wezterm_gui::termwindow::key_event=debug wezterm start --'

# 4. Inspección de Fuentes (Para arreglar glifos rotos de Polars o Python)
alias wzfonts='wezterm ls-fonts --list-system'
alias wzfont-check='wezterm ls-fonts --text " main 🐍"'

# 5. Volcado de Configuración Activa
# Para ver qué está cargando WezTerm realmente (incluyendo defaults)
alias wzshow='wezterm show-config --lua'
