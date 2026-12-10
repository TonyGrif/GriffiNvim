--[[
-- File explorer that edits the filesystem like a normal buffer
--
-- Loaded at startup (not lazily) so it replaces netrw for `nvim <dir>`.
--
-- See `:help oil`
--]]

return {
  "stevearc/oil.nvim",
  dependencies = {
    "nvim-tree/nvim-web-devicons",
  },
  lazy = false,
  keys = {
    { "<leader>e", "<Cmd>Oil<CR>", desc = "Open file explorer" },
  },
  opts = {
    default_file_explorer = true,
    keymaps = {
      ["<BS>"] = { "actions.parent", mode = "n" },
      ["."] = { "actions.open_cwd", mode = "n" },
    },
  },
}
