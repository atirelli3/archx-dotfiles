-- SQL: squix (run/stash the query under the cursor); the binary comes pre-installed
-- (setup_cli_tools), so the plugin's own installer never runs.
return {
  -- ── squix.nvim — write → run → stash → re-run ─────────────────────────────
  -- Connections: `:SquixInit` (none pre-seeded). Keys on `<leader>Q`: `<leader>s` is LazyVim's search prefix.
  {
    "eduardofuncao/squix.nvim",
    cmd = {
      "SquixRun", "SquixRunNamedQuery", "SquixAdd", "SquixRemove",
      "SquixInit", "SquixSwitch", "SquixStatus", "SquixTables", "SquixExample",
    },
    opts = {}, -- defaults are what we want: botright split, query header hidden
    keys = {
      { "<leader>Qr", "<cmd>SquixRun<cr>",           mode = { "n", "v" }, desc = "squix: run SQL (paragraph/selection)" },
      { "<leader>Qa", "<cmd>SquixAdd<cr>",           mode = { "n", "v" }, desc = "squix: stash SQL as named query" },
      { "<leader>Qq", "<cmd>SquixRunNamedQuery<cr>", desc = "squix: run a stashed query" },
      { "<leader>Qs", "<cmd>SquixSwitch<cr>",        desc = "squix: switch connection" },
    },
  },
}
