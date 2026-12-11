--[[
-- Grammar and spell checker for LaTeX and Typst, backed by LanguageTool
--
-- Runs alongside texlab and tinymist; it only adds diagnostics and code actions.
-- Markdown is left to harper_ls.
-- See https://ltex-plus.github.io/ltex-plus/settings.html
--]]

return {
  cmd = { "ltex-ls-plus" },
  filetypes = { "tex", "plaintex", "bib", "typst" },
  root_markers = { ".git" },
  settings = {
    ltex = {
      language = "en-US",
    },
  },
}
