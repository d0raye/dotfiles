local wezterm = require 'wezterm'
local config = wezterm.config_builder()

config.color_scheme = 'carbonfox'
config.font = wezterm.font('UDEV Gothic 35NFLG')
config.font_size = 12
config.hide_tab_bar_if_only_one_tab = true
config.initial_cols = 230
config.initial_rows = 75
config.macos_forward_to_ime_modifier_mask = 'SHIFT|CTRL'
config.tab_bar_at_bottom = true
config.window_background_opacity = 0.8

config.keys = {
    -- Ctrl+/ が IME に消費されるのを避け、端末標準のコード (0x1f = Ctrl+_) を直接送る
    { key = 'phys:Slash', mods = 'CTRL', action = wezterm.action.SendString('\x1f') },
}

return config
