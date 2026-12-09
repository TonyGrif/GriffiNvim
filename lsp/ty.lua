--[[
-- Python type checker and language server from Astral
--
-- See https://docs.astral.sh/ty/reference/editor-settings/
--]]

return {
  cmd = { "ty", "server" },
  filetypes = { "python" },
  root_markers = { "ty.toml", "pyproject.toml", "setup.py", "setup.cfg", "requirements.txt", ".git" },
}
