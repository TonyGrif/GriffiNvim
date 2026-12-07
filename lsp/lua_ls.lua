--[[
-- Lua language server, set up for editing Neovim configuration
--
-- See https://luals.github.io/wiki/settings/
--]]

return {
  cmd = { "lua-language-server" },
  filetypes = { "lua" },
  root_markers = { ".luarc.json", ".luarc.jsonc", ".git" },
  settings = {
    Lua = {
      runtime = {
        version = "LuaJIT", -- Lua that Neovim runs
        path = { "lua/?.lua", "lua/?/init.lua" },
      },
      workspace = {
        library = { vim.env.VIMRUNTIME },
        checkThirdParty = false,
      },
    },
  },
}
