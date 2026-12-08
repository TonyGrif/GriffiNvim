--[[
-- Git change markers beside the line numbers, plus actions on changed hunks
--
-- See `:help gitsigns.nvim`
--]]

return {
  "lewis6991/gitsigns.nvim",
  event = { "BufReadPre", "BufNewFile" },
  opts = {
    on_attach = function(bufnr)
      local gitsigns = require("gitsigns")

      local function map(mode, lhs, rhs, desc)
        vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
      end

      local function jump(key, direction)
        return function()
          if vim.wo.diff then
            vim.cmd.normal({ vim.v.count1 .. key, bang = true })
          else
            gitsigns.nav_hunk(direction)
          end
        end
      end

      map("n", "]c", jump("]c", "next"), "Next git hunk")
      map("n", "[c", jump("[c", "prev"), "Previous git hunk")

      map("n", "<leader>hp", gitsigns.preview_hunk, "Preview hunk")
      map("n", "<leader>hs", gitsigns.stage_hunk, "Stage or unstage hunk")
      map("n", "<leader>hr", gitsigns.reset_hunk, "Reset hunk")
      map("n", "<leader>hb", gitsigns.blame_line, "Blame line")
    end,
  },
}
