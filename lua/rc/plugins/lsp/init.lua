return {
  -- { "RishabhRD/nvim-lsputils", dependencies = "RishabhRD/popfix" },
  {
    "aznhe21/actions-preview.nvim",
    -- config = function()
    --   vim.keymap.set({ "v", "n" }, "gf", require("actions-preview").code_actions)
    -- end,
  },
  {
    "neovim/nvim-lspconfig",
    config = function()
      require("lsp")
    end,
  },
}
