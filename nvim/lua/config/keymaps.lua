local map = vim.keymap.set
-- jj & ^c for normal mode
map("i", "jj", "<Esc>", { desc = "jj to n mode" })
map("i", "<C-c>", "<Esc>")
-- obsidian

-- Navegación y Búsqueda (Explotando fzf/telescope)
map("n", "<leader>os", "<cmd>ObsidianSearch<cr>", { desc = "Search Content (Grep)" })
map("n", "<leader>of", "<cmd>ObsidianQuickSwitch<cr>", { desc = "󰈞 Find File (Title)" })
map("n", "<leader>ob", "<cmd>ObsidianBacklinks<cr>", { desc = "󱘖 Show Backlinks" })
map("n", "<leader>ol", "<cmd>ObsidianLinks<cr>", { desc = " List Links in File" })
map("n", "<leader>op", "<cmd>ObsidianSearch - [ ]<cr>", { desc = "󰅪  Obsidian: [P]ending Tasks" })
-- Note Creation management
map("n", "<leader>on", "<cmd>ObsidianNew<cr>", { desc = "󰎚  New Note (Title)" })

-- Quick Search recent notes
map("n", "<leader>or", "<cmd>ObsidianRecent<cr>", { desc = "Recent Notes" })

-- Gestión de Diario (Workflow Temporal)
map("n", "<leader>od", "<cmd>ObsidianToday<cr>", { desc = "📖 Today's Note" })
map("n", "<leader>oy", "<cmd>ObsidianYesterday<cr>", { desc = "📓 Yesterday's Note" })

-- Text Transformation (Visual Mode)
map("v", "<leader>oe", ":ObsidianExtractNote<cr>", { desc = "Extract selection to new note" })
map("v", "<leader>ol", ":ObsidianLink<cr>", { desc = "Link selection to existing note" })

local function smart_obsidian_new()
  local folder_map = {
    ["t-nc"] = "200 - memoria",
    ["t-diario"] = "900 - diario",
    ["t-data"] = "400 - lab",
  }

  -- Ensure the plugin is loaded
  local ok_obsidian, _ = pcall(require, "obsidian")
  if not ok_obsidian then
    require("lazy.core.loader").load({ "obsidian.nvim" }, { reason = "smart_new" })
  end

  local template_dir = vim.fn.expand("~/obsidian/pkm/002 - templates")
  local scan = require("plenary.scandir")
  local files = scan.scan_dir(template_dir, { depth = 1, hidden = false })

  local templates = {}
  for _, file in ipairs(files) do
    table.insert(templates, vim.fn.fnamemodify(file, ":t:r"))
  end

  vim.ui.select(templates, { prompt = "Select Template:" }, function(template)
    if not template then
      return
    end

    vim.ui.input({ prompt = "Note Title: " }, function(title)
      if not title or title == "" then
        return
      end

      local target_folder = folder_map[template] or ""

      -- IMPORTANT: ObsidianNewFromTemplate expects: [TITLE] [TEMPLATE]
      -- NOTE: Based on your help page, the order is TITLE then TEMPLATE
      -- ":Obsidian new_from_template [TITLE] [TEMPLATE]"

      local note_path = title
      if target_folder ~= "" then
        note_path = target_folder .. "/" .. title
      end

      -- Execute using Neovim command syntax to ensure compatibility
      -- Wrap in quotes to handle spaces in titles
      local cmd = string.format('ObsidianNewFromTemplate "%s" %s', note_path, template)

      local success, err = pcall(function()
        vim.cmd(cmd)
      end)

      if not success then
        vim.notify("Error creating note: " .. tostring(err), vim.log.levels.ERROR)
      else
        vim.schedule(function()
          vim.notify("Note '" .. title .. "' created successfully", vim.log.levels.INFO)
        end)
      end
    end)
  end)
end

vim.keymap.set("n", "<leader>ot", smart_obsidian_new, { desc = "󰎚 New Smart Note (Template)" })

-- oil
map("n", "-", "<cmd>Oil<CR>")

-- ignore capitalization mistakes
-- vim.cmd("ca W w") <- lazy use the W uppercase for a command
--vim.cmd("ca Q q")
--vim.cmd("ca WQ wq")
--vim.cmd("ca Wq wq")

-- grug-far.nvim
--[[vim.keymap.set({ 'n', 'x' }, '<leader>sri', function()
  require('grug-far').open({ prefills = { paths = vim.fn.expand("%") } })
end, { desc = 'grug-far: Search within range' })
--]]

-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
