--[[
-- Colorscheme
--
-- See https://github.com/rebelot/kanagawa.nvim
--]]

return {
  "rebelot/kanagawa.nvim",
  lazy = false, -- load at startup
  priority = 1000, -- before other plugins, so they pick up its colors
  config = function()
    vim.cmd.colorscheme("kanagawa")
  end,
}
