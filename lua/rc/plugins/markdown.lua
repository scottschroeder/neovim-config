return {
  -- In-buffer markdown rendering: tables, headings, callouts, checkboxes.
  -- Raw text is shown in insert mode and on the cursor line, so editing
  -- always happens on the plain source (render_modes default: n, c, t).
  {
    "MeanderingProgrammer/render-markdown.nvim",
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    ft = { "markdown" },
    opts = {},
    keys = {
      {
        "<leader>mt",
        function()
          require("render-markdown").set()
        end,
        desc = "Toggle in-buffer markdown rendering",
      },
    },
  },
  -- Browser preview: mermaid diagrams, images, and tables render natively in
  -- the browser; inline terminal image protocols do not work under tmux.
  {
    "iamcco/markdown-preview.nvim",
    cmd = { "MarkdownPreview", "MarkdownPreviewStop", "MarkdownPreviewToggle" },
    ft = { "markdown" },
    build = "cd app && ./install.sh",
    keys = {
      {
        "<leader>mp",
        -- The plugin's :MarkdownPreview* commands are buffer-local and only
        -- defined after its BufEnter/FileType autocmd fires, so call the
        -- autoload function directly instead.
        function()
          if vim.bo.filetype ~= "markdown" then
            return vim.notify("markdown preview: not a markdown buffer", vim.log.levels.WARN)
          end
          vim.fn["mkdp#util#toggle_preview"]()
        end,
        desc = "Toggle markdown browser preview",
      },
    },
  },
}
