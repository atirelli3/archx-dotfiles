-- Markdown: render-markdown (text) + snacks.image (images) + render-latex (equations) + vellum (rendered split).
vim.env.PUPPETEER_CACHE_DIR = vim.fn.stdpath("data") .. "/puppeteer"
local vellum_chrome = vim.fn.stdpath("config") .. "/bin/vellum-chrome"
if vim.uv.fs_stat(vellum_chrome) then vim.env.PUPPETEER_EXECUTABLE_PATH = vellum_chrome end

return {
  -- ── render-markdown.nvim ──────────────────────────────────────────────────
  {
    "MeanderingProgrammer/render-markdown.nvim",
    opts = {
      code = { border = "thin" },
      heading = {
        position = "inline",
        icons = { "◉ ", "○ ", "✸ ", "✿ ", "✤ ", "✜ " },
      },
      link = {
        image = "", -- snacks.image draws the image; no duplicate icon beside it
        custom = {
          github = { pattern = "github%.com", icon = "󰊤 ", kind = "url" },
        },
      },
      pipe_table = { preset = "round" },
      latex = { enabled = false }, -- conflicts with render-latex.nvim (`:RenderLatex doctor`)
    },
  },

  -- ── snacks.image — inline images via Kitty Graphics (needs tmux `allow-passthrough on`; uses imagemagick) ──
  { "folke/snacks.nvim", opts = { image = { enabled = true } } },

  -- ── render-latex.nvim — $…$ / $$…$$ as images (Rust worker vendored in the ISO) ──
  {
    "techwizrd/render-latex.nvim",
    ft = "markdown",
    opts = {},
    init = function()
      vim.opt.concealcursor = "nc"
    end,
  },

  -- ── vellum.nvim — rendered Markdown in a split via Kitty Graphics (:Vellum; headless Chrome fetched on install) ──
  {
    "blackhat-7/vellum.nvim",
    ft = "markdown",
    keys = { { "<leader>mp", "<cmd>Vellum<cr>", ft = "markdown", desc = "Markdown preview (split)" } },
    opts = {},
  },

  -- ── markdown-preview.nvim — off ──
  { "iamcco/markdown-preview.nvim", enabled = false },
}
