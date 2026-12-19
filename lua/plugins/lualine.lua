--[[
-- Status line: a rounded "pill" for the mode, then quiet, muted components
-- (path, branch, diff) on the left and diagnostics and LSP on the right.
--
-- See `:help lualine.nvim`
--]]

-- Read a highlight group's "fg" or "bg" as a hex color
local function get_color(group, attr)
  local value = vim.api.nvim_get_hl(0, { name = group, link = false })[attr]
  return value and ("#%06x"):format(value)
end

-- Highlight group whose text color fills the mode pill, keyed by lualine mode
local mode_groups = {
  normal = "Function",
  insert = "String",
  visual = "Statement",
  replace = "Constant",
  command = "Type",
  terminal = "Special",
}

-- Built from the colorscheme's highlight groups. lualine calls this again
-- when the colorscheme changes, so the colors follow it.
local function theme()
  local bg = get_color("Normal", "bg")
  local muted = { fg = get_color("Comment", "fg"), bg = bg }
  -- The pill's left cap is drawn against StatusLine, so match it to the editor
  vim.api.nvim_set_hl(0, "StatusLine", muted)
  vim.api.nvim_set_hl(0, "StatusLineNC", muted)
  local result = { inactive = { a = muted, b = muted, c = muted } }
  for mode, group in pairs(mode_groups) do
    result[mode] = {
      a = { fg = bg, bg = get_color(group, "fg"), gui = "bold" },
      b = muted,
      c = muted,
    }
  end
  return result
end

-- Use a highlight group's text color for a component
local function fg(group)
  return function()
    return { fg = get_color(group, "fg") }
  end
end

local function is_wide()
  return vim.fn.winwidth(0) > 80
end

-- Put the file type's icon before the mode name, or a logo if it has none
local function add_file_icon(mode_name)
  local icon = require("nvim-web-devicons").get_icon_by_filetype(vim.bo.filetype)
  return (icon or "\u{f30c}") .. " " .. mode_name
end

-- "recording @q" while a macro is being recorded
local function recording()
  local register = vim.fn.reg_recording()
  return register ~= "" and ("\u{f044a} recording @" .. register) or ""
end

local function lsp_names()
  local names = vim.tbl_map(function(client)
    return client.name
  end, vim.lsp.get_clients({ bufnr = 0 }))
  return table.concat(names, ", ")
end

return {
  "nvim-lualine/lualine.nvim",
  dependencies = {
    "nvim-tree/nvim-web-devicons",
  },
  event = "VeryLazy", -- load just after startup
  init = function()
    -- Show or clear the recording indicator straight away. Scheduled because
    -- `reg_recording()` still names the register during RecordingLeave.
    vim.api.nvim_create_autocmd({ "RecordingEnter", "RecordingLeave" }, {
      callback = vim.schedule_wrap(function()
        if package.loaded.lualine then
          require("lualine").refresh({ place = { "statusline" } })
        end
      end),
    })
  end,
  opts = {
    options = {
      theme = theme,
      globalstatus = true, -- one status line across all splits
      component_separators = "",
      section_separators = "",
    },
    sections = {
      lualine_a = {
        {
          "mode",
          fmt = add_file_icon,
          -- A table makes these drawn as rounded caps in the pill's color
          separator = { left = "\u{e0b6}", right = "\u{e0b4}" },
        },
      },
      lualine_b = {},
      lualine_c = {
        { "filename", path = 1, icon = "\u{f07b}", padding = { left = 2, right = 1 } },
        { "branch", icon = "\u{f408}" },
        {
          "diff",
          symbols = { added = "\u{f457} ", modified = "\u{f459} ", removed = "\u{f458} " },
          diff_color = { added = "Added", modified = "Changed", removed = "Removed" },
          cond = is_wide,
        },
      },
      lualine_x = {
        -- What the hidden command line used to show (see core/options.lua)
        { "%S", color = fg("Normal") }, -- keys typed so far, e.g. "2d"
        { recording, color = fg("DiagnosticError") },
        { "searchcount", color = fg("Search") },
        {
          "diagnostics",
          sources = { "nvim_diagnostic" },
          symbols = { error = "\u{f057} ", warn = "\u{f071} ", info = "\u{f05a} ", hint = "\u{f058} " },
        },
        { lsp_names, icon = "\u{f013}", cond = is_wide },
        { "location", color = fg("Normal") },
      },
      lualine_y = {},
      lualine_z = {},
    },
    inactive_sections = {
      lualine_a = {},
      lualine_b = {},
      lualine_c = { "filename" },
      lualine_x = {},
      lualine_y = {},
      lualine_z = {},
    },
  },
}
