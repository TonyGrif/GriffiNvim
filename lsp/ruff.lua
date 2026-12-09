--[[
-- Python linter and formatter from Astral
--
-- See https://docs.astral.sh/ruff/editors/settings/
--]]

return {
  cmd = { "ruff", "server" },
  filetypes = { "python" },
  root_markers = { "pyproject.toml", "ruff.toml", ".ruff.toml", ".git" },
  on_attach = function(client)
    -- Leave hover to ty, which knows about types
    client.server_capabilities.hoverProvider = false
  end,
}
