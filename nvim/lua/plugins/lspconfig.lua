return {
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      markdown_oxide = {
        capabilities = {
          workspace = {
            didChangeWatchedFiles = {
              dynamicRegistration = true,
            },
          },
        },
        on_attach = function(client, bufnr)
          local opts = { buffer = bufnr, remap = false }

          -- This keymaps only works if Oxide is alive
          vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts) -- Jump to the real note/title
          vim.keymap.set("n", "gr", vim.lsp.buf.references, opts) -- Note references & Quotes
          vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts) -- Rename note and update links
        end,
      },
    },
    lua_ls = {
      settings = {
        Lua = {
          diagnostics = {
            -- ¡Aquí es donde añades la clave 'globals'!
            globals = {
              "wezterm", -- Añade "wezterm" aquí
            },
          },
          -- También añadirías 'plugins' aquí:
          plugins = {
            "lua-wezterm",
          },
        },
      },
    },
    -- yaml
    yamlls = {
      settings = {
        yaml = {
          -- 🛑 CRÍTICO: Configuración para deshabilitar las validaciones en archivos específicos 🛑
          -- Esta es la lista que le dice a yamlls que ignore archivos que parecen YAML pero no lo son.
          keyOrdering = false, -- Opcional: Deshabilita el chequeo de ordenación de claves (puede ser molesto).
          validate = true,
          schemaStore = {
            -- Si el linter intenta aplicar un esquema, puedes desactivarlo.
            enable = false,
          },

          -- La configuración más robusta es decirle qué archivos NO son YAML
          customTags = {
            "!reference sequence",
            "!reference scalar",
          },

          -- La forma más simple de evitar que trate a los archivos .env como YAML es usar 'fileExtensions'.
          -- Sin embargo, como son archivos de configuración, usaremos 'client.settings'.

          -- La configuración más común para excluir archivos es a través de client.settings,
          -- pero en nvim-lspconfig se mapea directamente a las configuraciones de 'yaml'
          completion = {
            -- Añade patrones de archivos que yamlls debe ignorar para la autocompletación/validación.
            excludedFiles = {
              "**/*.env",
              "**/docker-compose.env",
              "**/.env-secrets-local",
              "**/variables.env",
              "**/secrets.env",
            },
          },
        },
      },
    },
    -- bash
    bashls = {
      settings = {
        -- Opciones de configuración para bash-language-server
        bash = {
          -- 1. Exclusión de archivos (si el LSP lo soporta directamente)
          -- Nota: No todos los LSPs tienen esta opción de forma nativa.

          -- 2. Desactivar reglas específicas de ShellCheck (la solución más común)
          -- Le decimos a bashls que pase opciones específicas a ShellCheck.
          -- SC2034: Advertencia de variable asignada pero no utilizada (la que aparece en .env)
          lint = {
            ignore = {
              "SC2034",
              -- Podrías necesitar añadir otras advertencias si aparecen
            },
          },

          -- Si quieres desactivar todo el linting para el .env, no es fácil
          -- ya que el linter no sabe si está leyendo un .env o un .sh
          -- La mejor opción es ignorar SC2034 globalmente para todos los archivos
          -- que bashls procesa (incluyendo tus archivos .sh, si no te molesta).
        },
      },
    },
  },
  --      jinja_lsp = {
  --        settings = {
  --          jinja = {
  --            filetypes = { "jinja", "jinja2", "j22", "sql" },
  --          },
  --        },
  --      }
}
