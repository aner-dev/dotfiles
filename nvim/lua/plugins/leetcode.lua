return {
  "kawre/leetcode.nvim",
  build = ":LeetcodeInstall", -- Recomendado por el autor
  dependencies = {
    "nvim-lua/plenary.nvim",
    "MunifTanjim/nui.nvim",
  },
  -- En lugar de lazy = false, usamos 'cmd'
  cmd = "Leetcode",
  opts = {
    -- Tu configuración actual aquí (ej: lang = "python", etc.)
    arg = "leetcode.nvim",
  },
}
