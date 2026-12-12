return {
  -- Bash LSP (no LazyVim extra); Mason installs bash-language-server from `servers`.
  -- Dart's LSP is started by flutter-tools (lang.lua) — never configure dartls here.
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        bashls = { filetypes = { "sh", "bash", "zsh" } },
      },
    },
  },

  -- shfmt is in LazyVim core; shellcheck is the one tool no extra brings.
  { "mason.nvim", opts = { ensure_installed = { "shellcheck" } } },
}
