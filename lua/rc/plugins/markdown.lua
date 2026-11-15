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
  -- The plugin bundles mermaid 10.2.3, which cannot render markdown-string
  -- node labels (clickable links fail with "Unsupported markdown: link").
  -- config() re-swaps the bundled file to a pinned mermaid 11 whenever the
  -- plugin (re)installs or updates revert it, so the fix survives :Lazy
  -- update without manual steps. The plugin only calls
  -- mermaid.initialize/parse/init, all present in 11.
  config = function()
    local version = "11.17.2"
    local path = table.concat({
      vim.fn.stdpath("data"),
      "lazy",
      "markdown-preview.nvim",
      "app",
      "_static",
      "mermaid.min.js",
    }, "/")
    local file = io.open(path, "r")
    if file then
      local content = file:read("*a")
      file:close()
      if content:find('"' .. version .. '"', 1, true) then
        return
      end
    end
    vim.notify("markdown-preview: fetching mermaid " .. version)
    vim.system({
      "curl",
      "-sL",
      "-o",
      path,
      ("https://cdn.jsdelivr.net/npm/mermaid@%s/dist/mermaid.min.js"):format(version),
    }, {}, function(res)
      local msg = res.code == 0
          and ("markdown-preview: mermaid %s installed; hard-reload the preview tab"):format(version)
        or ("markdown-preview: mermaid fetch failed (%s)"):format(res.stderr or ("exit " .. res.code))
      vim.schedule(function()
        vim.notify(msg, res.code == 0 and vim.log.levels.INFO or vim.log.levels.WARN)
      end)
    end)
  end,
  },
}
