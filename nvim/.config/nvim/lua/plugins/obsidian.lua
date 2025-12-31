return {
  "Obsidian-Nvim/obsidian.nvim",
  ft = "markdown",
  lazy = true,
  opts = {
    workspaces = {
      {
        name = "pkm",
        path = "~/obsidian/pkm", -- Asegúrate de que esta ruta sea correcta
      },
      {
        name = "tests",
        path = "~/obsidian/tests/",
      },
    },
    ---@param title string|?
    ---@return string

    note_id_func = function(title)
      return tostring(os.time()) -- El ID interno será solo el timestamp
    end,

    note_path_func = function(spec)
      local path = spec.dir / tostring(spec.title or spec.id)
      return path:with_suffix(".md")
    end,

    frontmatter = {
      enabled = false,
    },
    -- Only see the title in 'fuzzy search' (withoud ID)
    wiki_link_func = "use_alias_only",

    callbacks = {
      -- Event: Open an obsidian note in neovim
      enter_note = function(note)
        -- 1. Tries to read the 'area' field from your YAML. If it doesn't exist, sets 'Without Area'
        local area = (note.metadata and note.metadata.area) or "Without Area"

        -- 2. Displays an elegant message at the bottom of Neovim
        -- The "Identifier" color will use the blue/cyan from your colorscheme
        vim.api.nvim_echo({
          { "📂 Vault: ", "None" },
          { area, "Identifier" },
          { " | Status: ", "None" },
          { (note.metadata and note.metadata.status or "Draft"), "Special" },
        }, false, {})
      end,
    },
    daily_notes = {
      folder = "900 - diario",
      template = "t-diario",
      date_format = "%Y-%m-%d",
    },
    templates = {
      folder = "002 - templates",
      substitutions = {
        ["date"] = function()
          return os.date("%Y-%m-%d")
        end,
        ["time"] = function()
          return os.date("%H:%M:%S")
        end,
        ["id"] = function()
          return tostring(os.time())
        end,
        ["title"] = function()
          return vim.fn.expand("%:t:r")
        end,
      },
    },
  },
}
