--[[
-- Autocommands
--
-- See `:help lua-guide-autocommands`
--]]

local group = vim.api.nvim_create_augroup("griffinvim", { clear = true })

vim.api.nvim_create_autocmd("TextYankPost", {
  group = group,
  desc = "Briefly highlight yanked text",
  callback = function()
    vim.hl.on_yank()
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  group = group,
  desc = "Indent with 2 spaces",
  pattern = { "lua" },
  callback = function()
    vim.bo.expandtab = true
    vim.bo.tabstop = 2
    vim.bo.shiftwidth = 0
  end,
})

vim.api.nvim_create_autocmd({ "LspAttach", "BufEnter" }, {
  group = group,
  desc = "Pin the nearest main.typ in tinymist",
  pattern = "*.typ",
  callback = function(event)
    local client = vim.lsp.get_clients({ name = "tinymist", bufnr = event.buf })[1]
    if not client then return end
    local main = vim.fs.find("main.typ", {
      path = vim.fs.dirname(vim.api.nvim_buf_get_name(event.buf)),
      upward = true,
      stop = client.root_dir and vim.fs.dirname(client.root_dir),
    })[1]
    client:exec_cmd({
      title = "Pin main file",
      command = "tinymist.pinMain",
      arguments = { main or vim.v.null },
    })
  end,
})
