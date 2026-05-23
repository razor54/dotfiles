return {
  "rose-pine/neovim",
  name = "rose-pine",
  priority = 1000,
  lazy = false,
  config = function()
    require("rose-pine").setup({
      variant = "moon", -- main, moon, dawn
      dark_variant = "moon",
      dim_inactive_windows = false,
      extend_background_behind_border = true,
      disable_background = false,
      disable_float_background = false,
      disable_italics = false,
      highlight_groups = {
        -- OLED black overrides
        Normal = { bg = "#000000" },
        NormalNC = { bg = "#000000" },
        NormalFloat = { bg = "#000000" },
      },
      styles = {
        bold = true,
        italic = true,
        transparency = false,
      },
    })

    vim.cmd.colorscheme("rose-pine")
  end,
}
