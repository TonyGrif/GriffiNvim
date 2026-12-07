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
