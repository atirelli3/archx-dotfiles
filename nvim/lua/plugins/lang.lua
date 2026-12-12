return {
  -- Flutter / Dart tooling (owns the dartls client)
  {
    "akinsho/flutter-tools.nvim",
    ft = { "dart" },
    opts = {
      widget_guides = { enabled = true },
      dev_log = { enabled = false },
    },
  },

  -- Treesitter: dart is the one parser LazyVim core + the lang extras don't pull in
  { "nvim-treesitter/nvim-treesitter", opts = { ensure_installed = { "dart" } } },
}
