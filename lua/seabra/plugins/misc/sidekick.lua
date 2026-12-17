return {
  "folke/sidekick.nvim",
  opts = {
    -- next edit suggestions need the copilot language server; only the cli is used
    nes = { enabled = false },
    cli = {
      mux = {
        backend = "tmux",
        enabled = true,
      },
    },
  },
}
