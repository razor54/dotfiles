-- Browser preview with live scroll sync. Renders mermaid diagrams.

-- Render the ```mermaid block under the cursor to SVG and open it in the browser
-- at full size (zoomable). Requires mmdc (npm i -g @mermaid-js/mermaid-cli).
local function open_mermaid_under_cursor()
  local lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)
  local row = vim.api.nvim_win_get_cursor(0)[1]

  local start
  for i = row, 1, -1 do
    if lines[i]:match("^%s*```mermaid") then
      start = i
      break
    elseif i < row and lines[i]:match("^%s*```") then
      break
    end
  end
  if not start then
    vim.notify("Cursor is not inside a mermaid block", vim.log.levels.WARN)
    return
  end

  local content = {}
  for i = start + 1, #lines do
    if lines[i]:match("^%s*```%s*$") then
      break
    end
    table.insert(content, lines[i])
  end

  local base = vim.fn.tempname()
  vim.fn.writefile(content, base .. ".mmd")
  vim.system(
    { "mmdc", "-i", base .. ".mmd", "-o", base .. ".svg", "-b", "white" },
    {},
    vim.schedule_wrap(function(result)
      if result.code ~= 0 then
        vim.notify("mmdc failed:\n" .. (result.stderr or ""), vim.log.levels.ERROR)
        return
      end
      vim.ui.open(base .. ".svg")
    end)
  )
end

return {
  "iamcco/markdown-preview.nvim",
  cmd = { "MarkdownPreview", "MarkdownPreviewStop", "MarkdownPreviewToggle" },
  ft = { "markdown" },
  build = "cd app && npx --yes yarn install",
  init = function()
    vim.g.mkdp_filetypes = { "markdown" }
    vim.g.mkdp_auto_close = 1

    -- Render diagrams at natural size instead of shrinking them to the page width
    local natural = { useMaxWidth = false }
    vim.g.mkdp_preview_options = {
      mkit = {},
      katex = {},
      uml = {},
      maid = {
        flowchart = natural,
        sequence = natural,
        class = natural,
        state = natural,
        er = natural,
        gantt = natural,
        journey = natural,
        pie = natural,
        mindmap = natural,
        timeline = natural,
        c4 = natural,
        architecture = natural,
      },
      disable_sync_scroll = 0,
      sync_scroll_type = "middle",
      hide_yaml_meta = 1,
      sequence_diagrams = {},
      flowchart_diagrams = {},
      content_editable = false,
      disable_filename = 0,
      toc = {},
    }
  end,
  keys = {
    { "<leader>mp", "<cmd>MarkdownPreviewToggle<cr>", ft = "markdown", desc = "Toggle markdown preview" },
    { "<leader>mo", open_mermaid_under_cursor, ft = "markdown", desc = "Open mermaid diagram in browser" },
  },
}
