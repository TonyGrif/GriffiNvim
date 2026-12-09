--[[
-- Autocompletion from language servers, buffer words, file paths, and snippets
--
-- The release tag pulls a prebuilt Rust fuzzy matcher.
-- See `:help blink-cmp`
--]]

return {
  "saghen/blink.cmp",
  version = "1.*",
  lazy = false,
  opts = {
    -- <C-y> accept, <C-n>/<C-p> select, <C-space> open menu or docs, <C-e> close
    keymap = { preset = "default" },
    completion = {
      documentation = { auto_show = true, auto_show_delay_ms = 300 },
    },
    signature = { enabled = true },
    sources = {
      default = { "lsp", "path", "snippets", "buffer" },
    },
    fuzzy = { implementation = "prefer_rust_with_warning" },
  },
  config = function(_, opts)
    local blink = require("blink.cmp")
    blink.setup(opts)

    -- Advertise blink's completion capabilities to every server enabled in core.lsp
    vim.lsp.config("*", { capabilities = blink.get_lsp_capabilities() })
  end,
}
