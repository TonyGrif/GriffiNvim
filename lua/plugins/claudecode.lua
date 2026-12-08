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

-- Reload files that Claude edits directly, by checking for changes every second until it exits
local function watch_files(claude_buf)
  local timer = assert(vim.uv.new_timer())
  timer:start(
    1000,
    1000,
    vim.schedule_wrap(function()
      -- Don't interrupt while a command is being typed
      if vim.fn.mode() == "c" or vim.fn.getcmdwintype() ~= "" then
        return
      end
      for _, win in ipairs(vim.api.nvim_list_wins()) do
        local buf = vim.api.nvim_win_get_buf(win)
        -- Skip unsaved files: the conflict prompt would take keys meant for Claude
        if vim.bo[buf].buftype == "" and not vim.bo[buf].modified then
          vim.cmd.checktime(buf)
        end
      end
    end)
  )

  vim.api.nvim_create_autocmd({ "TermClose", "BufWipeout" }, {
    buffer = claude_buf,
    callback = function()
      if not timer:is_closing() then
        timer:close()
      end
    end,
  })
end

return {
  "coder/claudecode.nvim",
  cmd = { "ClaudeCode", "ClaudeCodeAdd" },
  keys = {
    { "<leader>cc", "<Cmd>ClaudeCode<CR>", desc = "Toggle Claude" },
    { "<leader>cC", "<Cmd>ClaudeCode --continue<CR>", desc = "Continue last Claude session" },
    { "<leader>cr", "<Cmd>ClaudeCode --resume<CR>", desc = "Choose a Claude session to resume" },
    { "<leader>cq", "<Cmd>ClaudeCodeClose<CR>", desc = "Quit Claude" },
    { "<leader>cb", "<Cmd>ClaudeCodeAdd %<CR>", desc = "Add current file to Claude" },
    { "<leader>cs", send_selection, mode = "x", desc = "Send visual mode selection to Claude" },
    { "<leader>ca", "<Cmd>ClaudeCodeDiffAccept<CR>", desc = "Accept Claude's changes" },
    { "<leader>cd", "<Cmd>ClaudeCodeDiffDeny<CR>", desc = "Reject Claude's changes" },
  },
  init = function()
    vim.api.nvim_create_autocmd("FileType", {
      group = vim.api.nvim_create_augroup("griffinvim-claudecode", { clear = true }),
      desc = "Set keymaps and file reloading for the Claude split",
      pattern = "claudecode",
      callback = function(event)
        vim.keymap.set("t", "<C-h>", "<C-\\><C-n><C-w>h", { buffer = event.buf, desc = "Move focus to the left window" })
        vim.keymap.set("t", "<C-q>", "<Cmd>ClaudeCode<CR>", { buffer = event.buf, desc = "Hide Claude" })
        -- The split is on the right, so these are swapped to move its border the way the arrow points
        vim.keymap.set({ "n", "t" }, "<C-Left>", "<Cmd>vertical resize +5<CR>", { buffer = event.buf, desc = "Make window wider" })
        vim.keymap.set({ "n", "t" }, "<C-Right>", "<Cmd>vertical resize -5<CR>", { buffer = event.buf, desc = "Make window narrower" })

        watch_files(event.buf)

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
    env = { CLAUDE_CODE_NO_FLICKER = "1" }, -- use fullscreen mode, so Claude handles scrolling and `<C-o>` opens a pager
    track_selection = false, -- only share files and selections when asked to
    terminal = {
      provider = "native", -- Neovim's own terminal, so no extra plugin is needed
      split_width_percentage = 0.4,
    },
  },
}
