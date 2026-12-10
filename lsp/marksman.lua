--[[
-- Markdown language server for READMEs, docs, and loose notes
--
-- Stays out of Obsidian vaults (directories with .obsidian/), which
-- markdown_oxide handles.
-- See https://github.com/artempyanykh/marksman
--]]

return {
  cmd = { "marksman", "server" },
  filetypes = { "markdown", "markdown.mdx" },
  root_dir = function(bufnr, on_dir)
    if vim.fs.root(bufnr, ".obsidian") then
      return
    end
    local path = vim.api.nvim_buf_get_name(bufnr)
    on_dir(vim.fs.root(bufnr, { ".marksman.toml", ".git" }) or vim.fs.dirname(path))
  end,
}
