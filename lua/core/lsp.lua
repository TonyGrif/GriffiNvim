--[[
-- Language Servers
--
-- Servers are installed through Nix and configured in lsp/<name>.lua.
-- See `:checkhealth vim.lsp` for runtime health
--]]

vim.diagnostic.config({ virtual_text = true })

vim.lsp.enable({
  "harper_ls",
  "lua_ls",
  "markdown_oxide",
  "marksman",
  "nixd",
  "ruff",
  "ty",
})
