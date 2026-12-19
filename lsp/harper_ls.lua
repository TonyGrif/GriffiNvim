--[[
-- Grammar and spell checker
--
-- Runs alongside marksman or markdown_oxide; it only adds diagnostics.
-- See https://writewithharper.com/docs/integrations/neovim
--]]

return {
  cmd = { "harper-ls", "--stdio" },
  filetypes = { "markdown", "typst" },
  root_markers = { ".harper-dictionary.txt", ".git" },
  settings = {
    ["harper-ls"] = {
      linters = {
        SpellCheck = true,
      },
    },
  },
}
