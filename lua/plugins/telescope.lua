--[[
-- Fuzzy finder for files, text, buffers, and help
--
-- See `:help telescope.nvim`
--]]

return {
  "nvim-telescope/telescope.nvim",
  version = "*",
  dependencies = {
    "nvim-lua/plenary.nvim",
    { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
    "nvim-tree/nvim-web-devicons",
  },
  cmd = "Telescope",
  keys = {
    { "<leader>ff", "<Cmd>Telescope find_files<CR>", desc = "Find files" },
    { "<leader>fg", "<Cmd>Telescope live_grep<CR>", desc = "Find text (grep)" },
    { "<leader>fb", "<Cmd>Telescope buffers<CR>", desc = "Find open buffers" },
    { "<leader>fh", "<Cmd>Telescope help_tags<CR>", desc = "Find help" },
    { "<leader>fd", "<Cmd>Telescope diagnostics bufnr=0<CR>", desc = "Find diagnostics (buffer)" },
    { "<leader>fD", "<Cmd>Telescope diagnostics<CR>", desc = "Find diagnostics (workspace)" },
    { "<leader>fe", "<Cmd>Telescope diagnostics severity=error<CR>", desc = "Find errors (workspace)" },
  },
  opts = {},
}
