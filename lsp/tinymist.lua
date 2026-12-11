--[[
-- Typst language server: completion, hover, formatting, and PDF export
--
-- Exports a PDF on save and formats with typstyle.
-- See https://myriad-dreamin.github.io/tinymist/config/neovim.html
--]]

return {
  cmd = { "tinymist" },
  filetypes = { "typst" },
  root_markers = { "typst.toml", ".git" },
  settings = {
    formatterMode = "typstyle",
    exportPdf = "onSave",
    semanticTokens = "disable",
  },
}
