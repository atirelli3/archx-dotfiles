return {
  -- Diffview: full-window diff/merge UI (complements Snacks.picker.git_diff)
  {
    "sindrets/diffview.nvim",
    cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewFileHistory", "DiffviewToggleFiles", "DiffviewRefresh" },
    keys = {
      { "<leader>gv", "<cmd>DiffviewOpen<cr>",         desc = "Diffview Open" },
      { "<leader>gV", "<cmd>DiffviewClose<cr>",        desc = "Diffview Close" },
      { "<leader>gH", "<cmd>DiffviewFileHistory<cr>",   desc = "Diffview: File History (repo)" },
    },
  },

  -- lazydocker in a Snacks.terminal float (no first-class plugin).
  {
    "folke/snacks.nvim",
    keys = {
      {
        "<leader>D",
        function()
          if vim.fn.executable("lazydocker") ~= 1 then
            return vim.notify("lazydocker not installed", vim.log.levels.WARN)
          end
          Snacks.terminal("lazydocker", {
            win = { border = "rounded", width = 0.95, height = 0.92 },
          })
        end,
        desc = "Lazydocker",
      },
    },
  },
}
