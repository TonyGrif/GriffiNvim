--[[
-- Git interface for staging, committing, branching, and more
--
-- See `:help neogit`
--]]

return {
  "NeogitOrg/neogit",
  dependencies = {
    "nvim-telescope/telescope.nvim",
    {
      "esmuellert/codediff.nvim",
      cmd = "CodeDiff",
      opts = {
        keymaps = {
          view = { show_help = "?" },
        },
      },
    },
  },
  cmd = "Neogit",
  keys = {
    { "<leader>gg", "<Cmd>Neogit<CR>", desc = "Open Neogit" },
    { "<leader>gG", "<Cmd>Neogit kind=floating<CR>", desc = "Open Neogit (floating)" },
  },
  opts = {},
}
