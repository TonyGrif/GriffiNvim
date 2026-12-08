--[[
-- Claude Code in a split, connected to the editor
--
-- See https://github.com/coder/claudecode.nvim
--]]

-- `:ClaudeCodeSend` needs `track_selection`, so pass the selected lines to `:ClaudeCodeAdd` instead
local function send_selection()
  local first, last = vim.fn.line("v"), vim.fn.line(".")
  if first > last then
    first, last = last, first
  end
  vim.api.nvim_feedkeys(vim.keycode("<Esc>"), "nx", false) -- leave visual mode
  vim.cmd(("ClaudeCodeAdd %% %d %d"):format(first, last))
end

return {
  "coder/claudecode.nvim",
  cmd = { "ClaudeCode", "ClaudeCodeAdd" },
  keys = {
    { "<leader>cc", "<Cmd>ClaudeCode<CR>", desc = "Toggle Claude" },
    { "<leader>cC", "<Cmd>ClaudeCode --continue<CR>", desc = "Continue last Claude session" },
    { "<leader>cr", "<Cmd>ClaudeCode --resume<CR>", desc = "Choose a Claude session to resume" },
    { "<leader>cb", "<Cmd>ClaudeCodeAdd %<CR>", desc = "Add current file to Claude" },
    { "<leader>cs", send_selection, mode = "x", desc = "Send visual mode selection to Claude" },
    { "<leader>ca", "<Cmd>ClaudeCodeDiffAccept<CR>", desc = "Accept Claude's changes" },
    { "<leader>cd", "<Cmd>ClaudeCodeDiffDeny<CR>", desc = "Reject Claude's changes" },
  },
  init = function()
    vim.api.nvim_create_autocmd("FileType", {
      group = vim.api.nvim_create_augroup("griffinvim-claudecode", { clear = true }),
      desc = "Make it easy to move in and out of the Claude split",
      pattern = "claudecode",
      callback = function(event)
        vim.keymap.set("t", "<C-h>", "<C-\\><C-n><C-w>h", { buffer = event.buf, desc = "Move focus to the left window" })

        -- Start typing as soon as the split is focused
        vim.api.nvim_create_autocmd("WinEnter", {
          buffer = event.buf,
          callback = vim.schedule_wrap(function()
            if vim.api.nvim_get_current_buf() == event.buf then
              vim.cmd.startinsert()
            end
          end),
        })
      end,
    })
  end,
  opts = {
    track_selection = false, -- only share files and selections when asked to
    terminal = { provider = "native" }, -- Neovim's own terminal, so no extra plugin is needed
  },
}
