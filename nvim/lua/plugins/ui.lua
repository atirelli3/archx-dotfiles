-- Colorscheme: the Noctalia-rendered base16 palette (lua/noctalia.lua), tokyonight-storm until the first render.

return {
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = function()
        local ok, m = pcall(require, "noctalia")
        if ok then m.setup() else vim.cmd.colorscheme("tokyonight-storm") end
      end,
    },
  },

  {
    "folke/tokyonight.nvim",
    opts = {
      -- No editor background: ghostty's own bg (opacity + blur) shows
      -- through. Floats stay dark (default) so popups remain readable over text;
      -- the Noctalia path gets the same treatment in the archx nvim template
      -- (dotfiles/config/noctalia/templates/nvim-base16.lua).
      transparent = true,
      styles = { sidebars = "transparent" },
    },
  },

  { "RRethy/base16-nvim", lazy = true },

  -- Snacks dashboard off: the start screen is mochi.nvim (dashboard.lua).
  { "folke/snacks.nvim", opts = { dashboard = { enabled = false } } },
}
