--[[
-- Autocommands
--
-- See `:help lua-guide-autocommands`
--]]

local group = vim.api.nvim_create_augroup("griffinvim", { clear = true })

vim.api.nvim_create_autocmd("TextYankPost", {
  group = group,
  desc = "Briefly highlight yanked text",
  callback = function()
    vim.hl.on_yank()
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  group = group,
  desc = "Indent with 2 spaces",
  pattern = { "lua" },
  callback = function()
    vim.bo.expandtab = true
    vim.bo.tabstop = 2
    vim.bo.shiftwidth = 0
  end,
})
