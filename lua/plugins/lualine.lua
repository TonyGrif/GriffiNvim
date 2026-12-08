--[[
-- Status line, based on lualine's "evil_lualine" example
--
-- See `:help lualine.nvim`
--]]

-- Highlight group that colors the mode, keyed by `vim.fn.mode()`
local mode_groups = {
  n = "Type",
  i = "String",
  v = "Function",
  V = "Function",
  ["\22"] = "Function",
  c = "Statement",
  s = "Constant",
  S = "Constant",
  ["\19"] = "Constant",
  R = "DiagnosticError",
  r = "Special",
  ["!"] = "DiagnosticError",
  t = "DiagnosticError",
}

-- Read a highlight group's "fg" or "bg" as a hex color
local function get_color(group, attr)
  local value = vim.api.nvim_get_hl(0, { name = group, link = false })[attr]
  return value and ("#%06x"):format(value)
end

-- Use a highlight group's text color for a component. Returning a function
-- makes lualine look the color up again when the colorscheme changes.
local function fg(group, style)
  return function()
    return { fg = get_color(group, "fg"), gui = style }
  end
end

local function theme()
  local base = {
    fg = get_color("Normal", "fg"),
    bg = get_color("CursorLine", "bg") or get_color("Normal", "bg"),
  }
  -- Everything is in sections c and x, which both use the "c" colors
  return { normal = { c = base }, inactive = { c = base } }
end

-- Conditions for showing a component
local function has_filename()
  return vim.fn.expand("%:t") ~= ""
end

local function is_wide()
  return vim.fn.winwidth(0) > 80
end

-- Custom components
local function mode_color()
  return { fg = get_color(mode_groups[vim.fn.mode()] or "Normal", "fg"), gui = "bold" }
end

-- Put the file type's icon before the mode name or a logo if it has none
local function add_file_icon(mode_name)
  local icon = require("nvim-web-devicons").get_icon_by_filetype(vim.bo.filetype)
  return (icon or "\u{f30c}") .. " " .. mode_name
end

local function center()
  return "%="
end

local function lsp_names()
  local names = vim.tbl_map(function(client)
    return client.name
  end, vim.lsp.get_clients({ bufnr = 0 }))
  return #names > 0 and table.concat(names, ", ") or "No Active LSP"
end

-- `%=` centers within the leftover gap, not the window. Padding the left and
-- right sides to 50 columns each makes the two match, if the window has room.
local function can_center()
  local label_width = vim.fn.strdisplaywidth(lsp_names()) + 10 -- icon, "LSP:" and spacing
  return vim.fn.winwidth(0) >= 100 + label_width
end

local function left_start()
  return "%-50("
end

local function right_start()
  return "%50("
end

local function side_end()
  return "%)"
end

return {
  "nvim-lualine/lualine.nvim",
  dependencies = {
    "nvim-tree/nvim-web-devicons",
  },
  event = "VeryLazy", -- load just after startup
  opts = {
    options = {
      component_separators = "",
      section_separators = "",
      theme = theme,
    },
    sections = {
      lualine_a = {},
      lualine_b = {},
      lualine_c = {
        { left_start, padding = 0, cond = can_center },
        { "mode", fmt = add_file_icon, color = mode_color },
        { "filesize", cond = has_filename },
        { "filename", cond = has_filename, color = fg("Statement", "bold") },
        { "location" },
        { "progress", color = { gui = "bold" } },
        {
          "diagnostics",
          sources = { "nvim_diagnostic" },
          symbols = { error = "\u{f057} ", warn = "\u{f071} ", info = "\u{f06a} " },
        },
        { side_end, padding = 0, cond = can_center },
        { center, padding = 0 },
        { lsp_names, icon = "\u{f085} LSP:", color = { gui = "bold" } },
      },
      lualine_x = {
        { right_start, padding = 0, cond = can_center },
        { "o:encoding", fmt = string.upper, cond = is_wide, color = fg("String", "bold") },
        { "fileformat", fmt = string.upper, icons_enabled = false, color = fg("String", "bold") },
        { "branch", icon = "\u{f47f}", color = fg("Type", "bold") },
        {
          "diff",
          symbols = { added = "\u{f0fe} ", modified = "\u{f0764} ", removed = "\u{f146} " },
          cond = is_wide,
        },
        { side_end, padding = 0, cond = can_center },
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
