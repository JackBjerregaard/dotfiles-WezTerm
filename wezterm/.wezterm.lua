local wezterm = require 'wezterm'
local config = wezterm.config_builder()

-- ==== your look & feel ====

config.colors = {
  foreground = "#CBE0F0",
  background = "#011423",
  cursor_bg = "#47FF9C",
  cursor_border = "#47FF9C",
  cursor_fg = "#011423",
  selection_bg = "#033259",
  selection_fg = "#CBE0F0",
  ansi = { "#214969", "#E52E2E", "#44FFB1", "#FFE073", "#0FC5ED", "#a277ff", "#24EAF7", "#24EAF7" },
  brights = { "#214969", "#E52E2E", "#44FFB1", "#FFE073", "#A277FF", "#a277ff", "#24EAF7", "#24EAF7" },
}

-- config.color_scheme = "tokyonight_night"
-- config.color_scheme = 'Tokyo Night'
-- config.color_scheme = 'Tokyo Night Moon'
-- config.color_scheme = 'Catppuccin Mocha'
-- config.color_scheme = 'Tokyo Night Moon'
-- config.color_scheme = 'Kanagawa (Gogh)'
-- config.color_scheme = 'Everforest Dark (Gogh)'


local function set_font(fonts)
  config.font = wezterm.font_with_fallback(fonts)
end

set_font({
  "Ubuntu Mono",
  "DejaVu Sans Mono",
})
config.font_size = 12
config.warn_about_missing_glyphs = false
config.enable_tab_bar = false
config.window_decorations = "RESIZE"
config.window_background_opacity = 0.95

config.skip_close_confirmation_for_processes_named = {}

-- breathing room + deeper history
config.window_padding = { left = 12, right = 12, top = 10, bottom = 6 }
config.scrollback_lines = 20000
config.cursor_blink_rate = 0
config.audible_bell = "Disabled"

-- macOS-specific settings
if wezterm.target_triple == "x86_64-apple-darwin" or wezterm.target_triple == "aarch64-apple-darwin" then
  set_font({
    "JetBrainsMono Nerd Font Mono",
    "JetBrains Mono",
    "Menlo",
    "Monaco",
  })
  config.macos_window_background_blur = 10
  config.font_size = 16
end

if wezterm.target_triple:find("linux") then
  set_font({
    "Ubuntu Mono",
    "DejaVu Sans Mono",
  })
  config.enable_wayland = false
  config.front_end = "OpenGL"
end

 -- ==== open WSL:Ubuntu by default (recommended) ====
  if wezterm.target_triple:find("windows") then
    set_font({
      "Cascadia Mono",
      "Consolas",
      "JetBrainsMono Nerd Font Mono",
      "JetBrains Mono",
    })
    config.wsl_domains = wezterm.default_wsl_domains()
    config.default_domain = "WSL:Ubuntu"
  end

-- ==== keybinds ====
config.keys = {
  {
    key = "K",
    mods = "CTRL|SHIFT",
    action = wezterm.action.ClearScrollback("ScrollbackAndViewport"),
  },
  -- Override Cmd+W to close without prompting
  {
    key = "w",
    mods = "CMD",
    action = wezterm.action.CloseCurrentPane({ confirm = false }),
  },
  -- Override Cmd+Q to close without prompting
  {
    key = "q",
    mods = "CMD",
    action = wezterm.action.CloseCurrentPane({ confirm = false }),
  },
  -- Also override Ctrl+Shift+W for Windows
  {
    key = "w",
    mods = "CTRL|SHIFT",
    action = wezterm.action.CloseCurrentPane({ confirm = false }),
  },
}

return config
