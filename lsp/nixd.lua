--[[
-- Nix language server
--
-- See https://github.com/nix-community/nixd/blob/main/nixd/docs/configuration.md
--]]

-- Each machine uses its own configuration, looked up by hostname
local flake = ('(builtins.getFlake "%s")'):format(vim.fs.normalize("~/nixos"))
local host = vim.uv.os_gethostname()

return {
  cmd = { "nixd" },
  filetypes = { "nix" },
  root_markers = { "flake.nix", ".git" },
  settings = {
    nixd = {
      formatting = { command = { "alejandra" } }, -- same formatter as the flake
      options = {
        nixos = { expr = ('%s.nixosConfigurations."%s".options'):format(flake, host) },
        home_manager = { expr = ('%s.homeConfigurations."tony@%s".options'):format(flake, host) },
      },
    },
  },
}
