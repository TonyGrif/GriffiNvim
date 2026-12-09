--[[
-- Language Servers
--
-- Servers are installed through Nix and configured in lsp/<name>.lua.
-- See `:checkhealth vim.lsp` for runtime health
--]]

vim.diagnostic.config({ virtual_text = true })

vim.lsp.enable({
  "lua_ls",
  "nixd",
  "ruff",
  "ty",
})
