return {
  "nvimdev/lspsaga.nvim",
  lazy = true, -- ELIMINA o cambia a true
  event = "LspAttach", -- El plugin solo se carga cuando un LSP se conecta al buffer
  dependencies = {
    "nvim-treesitter/nvim-treesitter", -- Saga depende de treesitter
    "nvim-tree/nvim-web-devicons", -- Y de iconos
  },
  opts = {},
}
