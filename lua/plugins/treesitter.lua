--[[
-- Treesitter highlighting, indentation, and folds
--
-- nvim-treesitter, its parsers, and queries are installed by Nix
-- via home-manager. Add languages to `withPlugins`
-- in the NixOS config rather than using :TSInstall.
--
-- It is registered here as a local plugin because lazy.nvim disables
-- 'loadplugins', so the plugin/ scripts would never run.
--
-- See `:help nvim-treesitter` and `:help treesitter`
--]]

local dir = vim.fn.stdpath("data") .. "/site/pack/hm/start/nvim-treesitter"

return {
  dir = dir,
  name = "nvim-treesitter",
  cond = vim.uv.fs_stat(dir) ~= nil,
  lazy = false,
  config = function()
    vim.api.nvim_create_autocmd("FileType", {
      group = vim.api.nvim_create_augroup("griffinvim-treesitter", { clear = true }),
      desc = "Enable treesitter highlighting, indent and folds when a parser exists",
      callback = function(args)
        -- start() errors if there is no parser for this filetype, so skip quietly
        if not pcall(vim.treesitter.start, args.buf) then
          return
        end
        vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        vim.wo.foldmethod = "expr"
        vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"
      end,
    })
  end,
}
