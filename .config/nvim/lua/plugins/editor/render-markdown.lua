-- In-buffer markdown rendering. Stays rendered in normal mode (incl. cursor line,
-- so wide tables keep their layout when scrolling right); raw text in insert mode.
return {
  "MeanderingProgrammer/render-markdown.nvim",
  ft = { "markdown" },
  dependencies = { "nvim-treesitter/nvim-treesitter", "echasnovski/mini.icons" },
  opts = {
    render_modes = { "n", "c", "t" },
    anti_conceal = { enabled = false },
    code = { border = "thin" },
  },
  keys = {
    { "<leader>mr", "<cmd>RenderMarkdown toggle<cr>", ft = "markdown", desc = "Toggle markdown render" },
  },
}
