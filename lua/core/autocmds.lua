--[[
-- Autocommands
--
-- See `:help lua-guide-autocommands`
--]]

-- Clearing the group keeps autocommands from stacking up if this is re-sourced.
local group = vim.api.nvim_create_augroup("griffinvim", { clear = true })

vim.api.nvim_create_autocmd("TextYankPost", {
  group = group,
  desc = "Briefly highlight yanked text",
  callback = function()
    vim.hl.on_yank()
  end,
})
