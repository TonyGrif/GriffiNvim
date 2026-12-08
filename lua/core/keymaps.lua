--[[
-- Key Mappings
--
-- See `:help vim.keymap.set()`.
--]]

local map = vim.keymap.set

map("i", "jk", "<ESC>", { desc = "Easy escape" })

map("n", "<Esc>", "<Cmd>nohlsearch<CR>", { desc = "Clear search highlight" })
map("n", "<leader>e", "<Cmd>Explore<CR>", { desc = "Open file explorer" })

-- Diagnostic Mappings
map("n", "]d", function()
  vim.diagnostic.jump({ count = vim.v.count1 })
end, { desc = "Next diagnostic" })
map("n", "[d", function()
  vim.diagnostic.jump({ count = -vim.v.count1 })
end, { desc = "Previous diagnostic" })

-- LSP Mappings (only set in buffers with a language server attached)
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("griffinvim-lsp-keymaps", { clear = true }),
  desc = "Set LSP keymaps",
  callback = function(event)
    local function lsp_map(mode, lhs, rhs, desc)
      map(mode, lhs, rhs, { buffer = event.buf, desc = desc })
    end

    lsp_map("n", "K", vim.lsp.buf.hover, "Show documentation")
    lsp_map("n", "gd", vim.lsp.buf.definition, "Go to definition")
    lsp_map("n", "grn", vim.lsp.buf.rename, "Rename symbol")
    lsp_map("n", "grr", vim.lsp.buf.references, "List references")
    lsp_map({ "n", "x" }, "gra", vim.lsp.buf.code_action, "Code actions")
  end,
})

-- Window Navigation
map('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
map('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
map('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
map('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })

-- Window Resizing
map("n", "<C-Up>", "<Cmd>resize +2<CR>", { desc = "Make window taller" })
map("n", "<C-Down>", "<Cmd>resize -2<CR>", { desc = "Make window shorter" })
map("n", "<C-Right>", "<Cmd>vertical resize +5<CR>", { desc = "Make window wider" })
map("n", "<C-Left>", "<Cmd>vertical resize -5<CR>", { desc = "Make window narrower" })
