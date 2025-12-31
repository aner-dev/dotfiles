return {
  "mfussenegger/nvim-lint",
  event = "LazyFile",
  opts = {
    events = { "BufWritePost", "BufReadPost", "InsertLeave" },
    linters_by_ft = {
      yaml = { "yamllint" },
      yml = { "yamllint" },
      --markdown = {
      -- "markdownlint-cli2",
      --},
      json = { "biome" },
    },
    dockerfile = { "hadolint" },
  },

  ---@type table<string,table>
  linters = {},
}
