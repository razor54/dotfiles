local wezterm = require("wezterm")

-- Rosé Pine Moon Custom Theme (fully custom — no built-in dependency)
local rosePineCustom = {
  foreground = "#e0def4",
  background = "#000000",
  cursor_bg = "#e0def4",
  cursor_border = "#e0def4",
  cursor_fg = "#232136",
  selection_bg = "#44415a",
  selection_fg = "#e0def4",
  scrollbar_thumb = "#393552",
  split = "#000000",
  ansi = { "#232136", "#eb6f92", "#3e8fb0", "#f6c177", "#c4a7e7", "#ea9a97", "#9ccfd8", "#e0def4" },
  brights = { "#6e6a86", "#eb6f92", "#3e8fb0", "#f6c177", "#c4a7e7", "#ea9a97", "#9ccfd8", "#e0def4" },
  tab_bar = {
    background = "#000000",
    active_tab = { bg_color = "#000000", fg_color = "#f6c177", intensity = "Bold" },
    inactive_tab = { bg_color = "#000000", fg_color = "#6e6a86" },
    inactive_tab_hover = { bg_color = "#2a273f", fg_color = "#908caa" },
    new_tab = { bg_color = "#000000", fg_color = "#6e6a86" },
    new_tab_hover = { bg_color = "#2a273f", fg_color = "#e0def4" },
  },
}

local config = {
  -- Normalize pasted line endings to LF (fixes blank lines when pasting
  -- CRLF content from browsers like AWS Console credentials)
  canonicalize_pasted_newlines = "LineFeed",
  enable_tab_bar = true,
  hide_tab_bar_if_only_one_tab = true,
  use_fancy_tab_bar = false,
  tab_bar_at_bottom = false,
  enable_scroll_bar = false,
  window_padding = {
    left = 0,
    right = 0,
    top = "0.2cell",
    bottom = 0,
  },
  window_frame = {
    border_left_width = 0,
    border_right_width = 0,
    border_bottom_height = 0,
    border_top_height = 0,
    border_left_color = "#C093B7",
    border_right_color = "#C093B7",
    border_bottom_color = "#C093B7",
    border_top_color = "#C093B7",
  },
  initial_rows = 26,
  initial_cols = 110,
  inactive_pane_hsb = {},
  send_composed_key_when_left_alt_is_pressed = false,
  send_composed_key_when_right_alt_is_pressed = false,
  cursor_blink_rate = 0,
  font = wezterm.font_with_fallback({
    "JetBrainsMono Nerd Font",
  }, { weight = "Medium", italic = false }),
  foreground_text_hsb = {
    hue = 1.0,
    saturation = 1.0,
    brightness = 1.0,
  },
  audible_bell = "Disabled",
  pane_focus_follows_mouse = true,
  scrollback_lines = 100000,
  font_size = 13.0,
  line_height = 1.111,
  --window_decorations = "INTEGRATED_BUTTONS|RESIZE",
  window_decorations = "RESIZE",
  freetype_load_flags = "NO_HINTING|NO_AUTOHINT",
  front_end = "WebGpu",
  webgpu_power_preference = "HighPerformance",
  bold_brightens_ansi_colors = true,
  keys = {
    -- Clean paste: strip blank lines and trailing newline from clipboard
    -- Fixes AWS Identity Center exports (and any browser-copied multiline text)
    {
      key = "v",
      mods = "CMD",
      action = wezterm.action_callback(function(_, pane)
        local success, stdout, _ = wezterm.run_child_process({ "pbpaste" })
        if success and stdout then
          local text = stdout:gsub("\r\n", "\n"):gsub("\r", "\n")
          text = text:gsub("\n[ \t]*\n", "\n") -- collapse blank lines
          text = text:gsub("\n$", "")           -- strip trailing newline
          pane:send_paste(text)
        end
      end),
    },
    {
      key = "d",
      mods = "CMD",
      action = wezterm.action.SplitHorizontal({ domain = "CurrentPaneDomain" }),
    },
    {
      key = "d",
      mods = "CMD|SHIFT",
      action = wezterm.action.SplitVertical({ domain = "CurrentPaneDomain" }),
    },
    {
      key = "e",
      mods = "CMD",
      action = wezterm.action.SplitPane({
        direction = "Down",
        size = { Percent = 15 },
      }),
    },
    {
      key = "LeftArrow",
      mods = "OPT",
      action = wezterm.action({ SendString = "\x1bb" }),
    },
    {
      key = "RightArrow",
      mods = "OPT",
      action = wezterm.action({ SendString = "\x1bf" }),
    },
    {
      key = "LeftArrow",
      mods = "CMD|OPT",
      action = wezterm.action.ActivateTabRelative(-1),
    },
    {
      key = "RightArrow",
      mods = "CMD|OPT",
      action = wezterm.action.ActivateTabRelative(1),
    },
    {
      key = "LeftArrow",
      mods = "CMD",
      action = wezterm.action({ ActivatePaneDirection = "Prev" }),
    },
    {
      key = "RightArrow",
      mods = "CMD",
      action = wezterm.action({ ActivatePaneDirection = "Next" }),
    },
    {
      key = "s",
      mods = "CMD",
      action = wezterm.action({ SendString = "\x1b:w\n" }),
    },
  },
  mouse_bindings = {
    {
      event = { Down = { streak = 1, button = "Left" } },
      mods = "CMD|ALT",
      action = wezterm.action.SelectTextAtMouseCursor("Block"),
      alt_screen = "Any",
    },
    {
      event = { Down = { streak = 4, button = "Left" } },
      action = wezterm.action.SelectTextAtMouseCursor("SemanticZone"),
      mods = "NONE",
    },
  },
  color_schemes = {
    ["Rosé Pine Custom"] = rosePineCustom,
  },
  color_scheme = "Rosé Pine Custom",
  harfbuzz_features = { "zero", "ss04", "cv16", "cv14" },
}

return config
