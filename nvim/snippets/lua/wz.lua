-- ~/.config/nvim/snippets/lua/wezterm.lua

-- Requiere LuaSnip
local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node

return {
  s("wzleader", {
    t("config.leader = { key = 'b', mods = 'CTRL', timeout_milliseconds = 1000 }"),
    t("\n"),
    t("config.keys = {"),
    t("\n\t-- Crear nueva pestaña (tmux: prefix + c)"),
    i(1, [[{ key = 'c', mods = 'LEADER', action = wezterm.action.SpawnTab('CurrentDomain') }]]),
    t(",\n}"),
  }),
}
