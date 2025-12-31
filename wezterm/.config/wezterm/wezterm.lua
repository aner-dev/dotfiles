local wezterm = require("wezterm") ---@type Wezterm
local act = wezterm.action
local config = wezterm.config_builder() ---@type Config

-- ==========================================================
-- 1. EVENT HANDLERS (Logic & Feedback)

-- ==========================================================
-- Status Bar: Shows if there is an active table (e.g.: RESIZE)
wezterm.on("update-right-status", function(window, _)
	local active_table = window:active_key_table()
	local leader_active = window:leader_is_active()
	local color = "#333333" -- Default color (dark grey)
	local text = ""
	local attr = { Intensity = "Bold" }

	if leader_active then
		color = "#e6db74" -- Yellow when Leader is active
		text = "       LEADER       "
	elseif active_table == "resize_pane" then
		color = "#f92672" -- Pink in resize mode
		text = "       RESIZE       "
	elseif active_table == "copy_mode" then -- ¡Añade esto!
		color = "#a6e22e" -- Green in copy_mode
		text = "       COPY         "
	elseif active_table == "search_mode" then
		color = "#66d9ef" -- Light Blue in search_mode
		text = "       SEARCH       "
	end

	-- If nothing is active, clean the bar and get out
	if text == "" then
		window:set_right_status("")
		return
	end

	window:set_right_status(wezterm.format({
		{ Background = { Color = color } },
		{ Foreground = { Color = "#1a1b26" } },
		{ Attribute = attr },
		{ Text = text },
	}))
end)

-- Error feedback (Visual Bell and Notification)
wezterm.on("bell", function(window, _)
	window:toast_notification("WezTerm", "Action not allowed ⚠️")
end)

-- ==========================================================
-- 2. GENERAL CONFIGURATION
-- ==========================================================

config.window_background_opacity = 0.7
config.line_height = 1.2
config.window_padding = { left = "1cell", right = "1cell", top = "1cell", bottom = "1cell" }
config.color_scheme = "Catppuccin Frappe"

-- # INACTIVE PANES # --
config.inactive_pane_hsb = {
	saturation = 0.8,
	brightness = 0.5, -- Oscurece los paneles que no estás usando
}

-- # CURSOR CONFIG # --
config.default_cursor_style = "BlinkingBlock" -- O simplemente "SteadyBlock"

-- 2. Forzar que NO parpadee
config.cursor_blink_rate = 0 -- 0 desactiva el parpadeo por completo

-- 3. Opcional: Hacerlo un poco más grueso si usas Beam o Underline
-- Pero para Keyboard-first (Vim), el Block es el estándar de oro.
config.cursor_thickness = "0.1cell"

-- # COLORS CONFIG # --
config.colors = {
	background = "#2e3440",
	foreground = "#d8dee9",
	cursor_bg = "#d8dee9",
	cursor_fg = "#0f1419",
	compose_cursor = "orange",
	visual_bell = "#f92672",
}
config.front_end = "OpenGL"
---@diagnostic disable-next-line: missing-fields
config.unix_domains = { { name = "unix", local_echo_threshold_ms = 10 } }
config.default_gui_startup_args = { "connect", "unix" }

config.visual_bell = {
	fade_in_duration_ms = 100,
	fade_out_duration_ms = 100,
	target = "CursorColor",
}

-- ==========================================================
-- 3. KEYBINDINGS
-- ==========================================================
config.leader = { key = "a", mods = "CTRL", timeout_milliseconds = 1000 }

config.keys = {
	-- A. DIRECT NAVIGATION (Without Leader)
	{ key = "h", mods = "ALT", action = act.ActivatePaneDirection("Left") },
	{ key = "j", mods = "ALT", action = act.ActivatePaneDirection("Down") },
	{ key = "k", mods = "ALT", action = act.ActivatePaneDirection("Up") },
	{ key = "l", mods = "ALT", action = act.ActivatePaneDirection("Right") },

	-- CLEAN TERMINAL
	-- ALT+;
	{
		key = ";",
		mods = "ALT",
		action = act.Multiple({
			act.ClearScrollback("ScrollbackAndViewport"),
			act.SendKey({ key = "L", mods = "CTRL" }),
		}),
	},
	-- B. LEADER MAPPINGS (Prefix: CTRL-a)
	{ key = "Escape", mods = "LEADER", action = act.Nop },

	-- Core Utilities
	{ key = "[", mods = "LEADER", action = act.ActivateCopyMode },
	{ key = "s", mods = "LEADER", action = act.QuickSelect },
	{ key = "/", mods = "LEADER", action = act.Search({ CaseSensitiveString = "" }) },

	-- Pane Management (Splits and Zoom)
	{ key = "%", mods = "LEADER|SHIFT", action = act.SplitVertical({ domain = "CurrentPaneDomain" }) },
	{ key = '"', mods = "LEADER|SHIFT", action = act.SplitHorizontal({ domain = "CurrentPaneDomain" }) },
	{ key = "z", mods = "LEADER", action = act.TogglePaneZoomState },
	{ key = "x", mods = "LEADER", action = act.CloseCurrentPane({ confirm = false }) },
	{ key = "d", mods = "LEADER", action = act.DetachDomain("CurrentPaneDomain") },

	-- Tab Management (Tabs)
	{ key = "c", mods = "LEADER", action = act.SpawnTab("CurrentPaneDomain") },
	{ key = "n", mods = "LEADER", action = act.ActivateTabRelative(1) },
	{ key = "p", mods = "LEADER", action = act.ActivateTabRelative(-1) },

	-- C. RE-MAPS AND TABLES
	-- Send real CTRL-a to the terminal by pressing Leader + a
	{ key = "a", mods = "LEADER|CTRL", action = act.SendKey({ key = "a", mods = "CTRL" }) },

	-- Activate Resize mode
	{
		key = "r",
		mods = "LEADER",
		action = act.ActivateKeyTable({ name = "resize_pane", one_shot = false }),
	},
	{
		key = "e",
		mods = "LEADER",
		action = wezterm.action_callback(function(window, pane)
			local text = pane:get_lines_as_text(pane:get_dimensions().scrollback_rows)
			local name = os.tmpname()
			local f = io.open(name, "w+")
			if f then
				f:write(text)
				f:flush()
				f:close()
			end

			window:perform_action(
				act.SplitPane({
					direction = "Down",
					size = { Fraction = 0.5 },
					command = { args = { "nvim", "-c", "setlocal buftype=nofile bufhidden=wipe noswapfile", name } },
				}),
				pane
			)
			wezterm.sleep_ms(1000)
			os.remove(name)
		end),
	},

	-- OPCIÓN 2: EDIT EN PESTAÑA NUEVA (Shift + E)
	{
		key = "E",
		mods = "LEADER|SHIFT",
		action = wezterm.action_callback(function(window, pane)
			local text = pane:get_lines_as_text(pane:get_dimensions().scrollback_rows)
			local name = os.tmpname()
			local f = io.open(name, "w+")
			if f then
				f:write(text)
				f:flush()
				f:close()
			end

			window:perform_action(
				act.SpawnCommandInNewTab({
					args = { "nvim", "-c", "setlocal buftype=nofile bufhidden=wipe noswapfile", name },
				}),
				pane
			)
			wezterm.sleep_ms(1000)
			os.remove(name)
		end),
	},
}

config.key_tables = {
	resize_pane = {
		{ key = "h", action = act.AdjustPaneSize({ "Left", 1 }) },
		{ key = "l", action = act.AdjustPaneSize({ "Right", 1 }) },
		{ key = "k", action = act.AdjustPaneSize({ "Up", 1 }) },
		{ key = "j", action = act.AdjustPaneSize({ "Down", 1 }) },
		{ key = "LeftArrow", action = act.AdjustPaneSize({ "Left", 1 }) },
		{ key = "RightArrow", action = act.AdjustPaneSize({ "Right", 1 }) },
		{ key = "UpArrow", action = act.AdjustPaneSize({ "Up", 1 }) },
		{ key = "DownArrow", action = act.AdjustPaneSize({ "Down", 1 }) },
		{ key = "Escape", action = "PopKeyTable" },
	},
	copy_mode = {
		{ key = "j", mods = "NONE", action = act.CopyMode("MoveDown") },
		{ key = "k", mods = "NONE", action = act.CopyMode("MoveUp") },
		{ key = "h", mods = "NONE", action = act.CopyMode("MoveLeft") },
		{ key = "l", mods = "NONE", action = act.CopyMode("MoveRight") },
		-- Saltos y Scroll
		{ key = "J", mods = "SHIFT", action = act.CopyMode({ MoveByPage = 5 }) },
		{ key = "K", mods = "SHIFT", action = act.CopyMode({ MoveByPage = -5 }) },
		{ key = "u", mods = "CTRL", action = act.CopyMode("PageUp") },
		{ key = "d", mods = "CTRL", action = act.CopyMode("PageDown") },
		{ key = "g", mods = "NONE", action = act.CopyMode("MoveToScrollbackTop") },
		{ key = "G", mods = "SHIFT", action = act.CopyMode("MoveToScrollbackBottom") },
		-- Selección visual
		{ key = "v", mods = "NONE", action = act.CopyMode({ SetSelectionMode = "Cell" }) },
		{ key = "v", mods = "CTRL", action = act.CopyMode({ SetSelectionMode = "Block" }) },
		{ key = "V", mods = "SHIFT", action = act.CopyMode({ SetSelectionMode = "Line" }) },
		-- Búsqueda
		{ key = "/", mods = "NONE", action = act.Search({ CaseSensitiveString = "" }) },
		{ key = "n", mods = "NONE", action = act.CopyMode("NextMatch") },
		{ key = "N", mods = "SHIFT", action = act.CopyMode("PriorMatch") },
		-- COPIAR Y LIMPIAR (Aquí está lo que me preguntabas)
		{
			key = "y",
			mods = "NONE",
			action = act.Multiple({
				act.CopyTo("ClipboardAndPrimarySelection"),
				act.ClearSelection, -- <--- LIMPIA EL RESALTADO
				act.CopyMode("Close"),
			}),
		},
		{
			key = "Enter",
			mods = "NONE",
			action = act.Multiple({
				act.ClearSelection, -- <--- LIMPIA EL RESALTADO
				act.CopyMode("Close"),
			}),
		},
		{
			key = "Escape",
			mods = "NONE",
			action = act.Multiple({
				act.ClearSelection, -- <--- LIMPIA EL RESALTADO
				act.CopyMode("Close"),
			}),
		},
	},
	search_mode = {
		{ key = "Enter", mods = "NONE", action = act.CopyMode("PriorMatch") },
		{ key = "Escape", mods = "NONE", action = act.CopyMode("Close") },
		{ key = "n", mods = "CTRL", action = act.CopyMode("NextMatch") },
		{ key = "p", mods = "CTRL", action = act.CopyMode("PriorMatch") },
		{ key = "r", mods = "CTRL", action = act.CopyMode("CycleMatchType") },
		{ key = "u", mods = "CTRL", action = act.CopyMode("ClearPattern") },
	},
}

return config
