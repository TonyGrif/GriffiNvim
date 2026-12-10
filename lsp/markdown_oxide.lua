--[[
-- Markdown language server for Obsidian vaults
--
-- Only attaches inside a vault (a directory with .obsidian/); marksman
-- covers every other Markdown file.
-- See https://oxide.md/
--]]

return {
  cmd = { "markdown-oxide" },
  filetypes = { "markdown" },
  root_dir = function(bufnr, on_dir)
    local vault = vim.fs.root(bufnr, ".obsidian")
    if vault then
      on_dir(vault)
    end
  end,
  capabilities = {
    workspace = {
      -- Picks up notes created or renamed outside Neovim
      didChangeWatchedFiles = { dynamicRegistration = true },
    },
  },
}
