--[[
-- Key Mappings
--
-- See `:help vim.keymap.set()`.
--]]

local map = vim.keymap.set

-- Insert mode
map("i", "jk", "<ESC>", { desc = "Easy escape" })

-- Normal mode
map("n", "<Esc>", "<Cmd>nohlsearch<CR>", { desc = "Clear search highlight" })
map("n", "<leader>e", "<Cmd>Explore<CR>", { desc = "Open file explorer" })

map('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
map('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
map('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
map('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })
