--[[
     _____      _  __  __ _ _   _       _
    |  __ \    (_)/ _|/ _(_) \ | |     (_)
    | |  \/_ __ _| |_| |_ _|  \| |_   ___ _ __ ___
    | | __| '__| |  _|  _| | . ` \ \ / / | '_ ` _ \
    | |_\ \ |  | | | | | | | |\  |\ V /| | | | | | |
     \____/_|  |_|_| |_| |_\_| \_/ \_/ |_|_| |_| |_|

    Yet another NeoVim configuration
--]]

vim.g.mapleader = " "
vim.g.maplocalleader = " "

require("core.options")
require("core.keymaps")
require("core.autocmds")
