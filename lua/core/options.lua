--[[
-- Editor Options
--
-- See `:help vim.o` and `:help option-list`
--]]

vim.o.relativenumber = true

vim.o.mouse = 'a'
vim.o.showmode = false

-- Hide the command line until it is used. The status line shows what it used to:
-- pending keys ('showcmdloc'), macro recording and search counts (see plugins/lualine.lua)
vim.o.cmdheight = 0
vim.o.showcmdloc = 'statusline'
vim.opt.shortmess:append('S') -- the status line shows the search count instead

-- Experimental redesign of messages and the command line (`:help ui2`): messages
-- appear in a window that fades out after a few seconds, and `g<` shows past ones
require('vim._core.ui2').enable({ msg = { targets = 'msg' } })

-- Keep the tab bar hidden: when it comes and goes (as with Neogit's tab), it garbles Claude's split
vim.o.showtabline = 0

-- Sync clipboard between OS and Neovim (scheduled to avoid increasing startup time)
vim.schedule(function() vim.o.clipboard = 'unnamedplus' end)

vim.o.expandtab = true
vim.o.tabstop = 4
vim.o.shiftwidth = 0

vim.o.breakindent = true
vim.o.undofile = true

vim.o.ignorecase = true
vim.o.smartcase = true

vim.o.signcolumn = 'yes'
vim.o.updatetime = 500
vim.o.timeoutlen = 600

vim.o.splitright = true
vim.o.splitbelow = true

vim.o.list = true
vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }

vim.o.inccommand = 'split'
vim.o.cursorline = true
vim.o.scrolloff = 10
vim.o.confirm = true

-- Open files unfolded; treesitter supplies the fold ranges (see plugins/treesitter.lua)
vim.o.foldlevelstart = 99

-- Treat every .tex file as LaTeX (not plaintex) so the latex treesitter parser applies
vim.g.tex_flavor = "latex"
