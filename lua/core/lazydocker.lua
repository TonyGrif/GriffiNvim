--[[
-- Lazydocker in a floating terminal
--
-- See `:help nvim_open_win()` and `:help jobstart()`
--]]

local M = {}

local state = { buf = nil, win = nil }

local function win_config()
  local width = math.floor(vim.o.columns * 0.9)
  local height = math.floor(vim.o.lines * 0.85)
  return {
    relative = "editor",
    width = width,
    height = height,
    col = math.floor((vim.o.columns - width) / 2),
    row = math.floor((vim.o.lines - height) / 2) - 1,
    style = "minimal",
    border = "rounded",
    title = " lazydocker ",
    title_pos = "center",
  }
end

function M.open()
  if vim.fn.executable("lazydocker") == 0 then
    vim.notify("lazydocker not found in PATH", vim.log.levels.ERROR)
    return
  end

  -- Already open: just jump back into it
  if state.win and vim.api.nvim_win_is_valid(state.win) then
    vim.api.nvim_set_current_win(state.win)
    vim.cmd.startinsert()
    return
  end

  state.buf = vim.api.nvim_create_buf(false, true)
  state.win = vim.api.nvim_open_win(state.buf, true, win_config())

  vim.fn.jobstart({ "lazydocker" }, {
    term = true,
    on_exit = function()
      -- Close the float when you quit lazydocker with `q`
      if state.win and vim.api.nvim_win_is_valid(state.win) then
        vim.api.nvim_win_close(state.win, true)
      end
      if state.buf and vim.api.nvim_buf_is_valid(state.buf) then
        vim.api.nvim_buf_delete(state.buf, { force = true })
      end
      state.buf, state.win = nil, nil
    end,
  })

  -- Keep the float sized correctly if the editor is resized
  vim.api.nvim_create_autocmd("VimResized", {
    buffer = state.buf,
    callback = function()
      if state.win and vim.api.nvim_win_is_valid(state.win) then
        vim.api.nvim_win_set_config(state.win, win_config())
      end
    end,
  })

  vim.cmd.startinsert()
end

vim.api.nvim_create_user_command("LazyDocker", M.open, { desc = "Open lazydocker in a float" })
vim.keymap.set("n", "<leader>D", M.open, { desc = "Open lazydocker" })

return M
