return {
  {
    "smart-splits-nvim/smart-splits.nvim",
    lazy = false, -- @pane-is-vim
    opts = {
      mux = { backend = "smart-splits-backend-tmux" },
      move = { at_edge = "stop" },
    },
    dependencies = {
      { "smart-splits-nvim/backend-tmux", main = "smart-splits-backend-tmux" },
    },
  },
  {
    "folke/which-key.nvim",
    opts = {
      spec = {
        { "<leader>W", group = "swap", icon = { icon = "\u{f04e1}", color = "cyan" } },
      },
    },
  },
}
