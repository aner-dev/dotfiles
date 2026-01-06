# 🚀 WezTerm Cheat Sheet

Este documento contiene todos los atajos de teclado y la lógica de flujo de trabajo configurada en `wezterm.lua`.

---

## 🎹 Tecla Líder (LEADER)
La tecla líder es el prefijo para la mayoría de los comandos avanzados.
* **Tecla:** `CTRL + a`
* **Timeout:** 1000ms (1 segundo)

---

## 🗂️ Workspaces (Sesiones Estilo Tmux)
| Comando | Acción |
| :--- | :--- |
| `LEADER` + `w` | **Selector Visual**: Buscador difuso (fuzzy) de Workspaces. |
| `LEADER` + `S` | **Crear Nuevo**: Abre un prompt para nombrar un nuevo workspace. |
| `LEADER` + `$` | **Renombrar**: Cambia el nombre del workspace actual. |
| `LEADER` + `(` | **Anterior**: Salta al workspace previo. |
| `LEADER` + `)` | **Siguiente**: Salta al siguiente workspace. |
| `LEADER` + `d` | **Detach**: Desconecta la sesión (mantiene los procesos vivos). |

---

## 🪟 Paneles (Panes) y Pestañas (Tabs)
| Comando | Acción |
| :--- | :--- |
| `ALT` + `h/j/k/l` | **Navegación Directa**: Moverse entre paneles (Estilo Vim). |
| `LEADER` + `"` | **Split Horizontal**: Divide el panel actual arriba/abajo. |
| `LEADER` + `%` | **Split Vertical**: Divide el panel actual izquierda/derecha. |
| `LEADER` + `z` | **Zoom**: Maximiza el panel actual (o vuelve al tamaño original). |
| `LEADER` + `x` | **Cerrar**: Mata el panel actual (sin confirmación). |
| `LEADER` + `c` | **Nueva Pestaña**: Crea una pestaña en el dominio actual. |
| `LEADER` + `n` | **Siguiente Pestaña**: Rotar a la derecha. |
| `LEADER` + `p` | **Pestaña Anterior**: Rotar a la izquierda. |

---

## 🛠️ Herramientas y Modos Especiales
| Comando | Acción |
| :--- | :--- |
| `LEADER` + `r` | **Modo RESIZE**: Entra en la tabla para ajustar tamaños con `h,j,k,l`. |
| `LEADER` + `[` | **Modo COPY**: Entra en modo copia (Vim). `y` para copiar y salir. |
| `LEADER` + `/` | **Modo SEARCH**: Busca texto en el historial del panel. |
| `LEADER` + `s` | **QuickSelect**: Resalta hashes, rutas y URLs para copiar con una tecla. |
| `LEADER` + `?` | **Command Palette**: Buscador de todos los comandos de WezTerm. |
| `ALT` + `;` | **Hard Clean**: Limpia el scrollback y la pantalla (`reset`). |

---

## 📝 Integración con Neovim
Permite editar el historial del terminal (scrollback) directamente en Neovim.
| Comando | Acción |
| :--- | :--- |
| `LEADER` + `e` | Abre el historial en un **Split horizontal** de Neovim. |
| `LEADER` + `E` | Abre el historial en una **Pestaña nueva** de Neovim. |

---

## 🏗️ Layouts de Inicio (Mux Startup)
Al abrir WezTerm, se crean automáticamente los siguientes entornos:

1. **Workspace `system`**:
   - Panel Principal: Obsidian, Tutanota, Update de sistema.
   - Panel Inferior: `btm` (Monitoreo de recursos).
   - Panel Derecho: `dust` (Auditoría de espacio en disco).
   - Pestaña `Mail`: ProtonMail Bridge y Betterbird.

2. **Workspace `dev`**:
   - Ubicación por defecto: `~/code`.

---

## 🎨 Feedback de la Barra de Estado
La barra superior derecha indica el modo activo mediante colores:
- 🟨 **BurlyWood**: LEADER Activo.
- 🟥 **Pink**: Modo RESIZE.
- 🟪 **Violet**: Modo COPY.
- 🟦 **Aquamarine**: Modo SEARCH.
