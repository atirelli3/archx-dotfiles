-- atlas.nvim: GitHub PRs/issues via `gh` (`gh auth login` once); `:Atlas` is itself the command picker.
-- Upstream is pre-1.0 and breaks its API: re-read the README after a `Lazy update`.
return {
  {
    "emrearmagan/atlas.nvim",
    cmd = { "Atlas", "AtlasDiff" },
    keys = {
      { "<leader>a", "<cmd>Atlas<cr>", desc = "Atlas: pick a command (PRs/issues)" },
    },
    ---@type AtlasConfig
    opts = { providers = { github = {} } },
  },
}
