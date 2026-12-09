--[[
-- Start screen with shortcuts, shown when Neovim opens without a file
--
-- See `:help alpha`
--]]

local header = [[
 _____      _  __  __ _ _   _       _
|  __ \    (_)/ _|/ _(_) \ | |     (_)
| |  \/_ __ _| |_| |_ _|  \| |_   ___ _ __ ___
| | __| '__| |  _|  _| | . ` \ \ / / | '_ ` _ \
| |_\ \ |  | | | | | | | |\  |\ V /| | | | | | |
 \____/_|  |_|_| |_| |_\_| \_/ \_/ |_|_| |_| |_|
]]

-- One is picked at random each time the start screen opens
local quotes = {
  {
    "Anywhere can be paradise as long as you have the will to live. After all, you are alive, so you will always have the chance to be happy.",
    "As long as the Sun, the Moon, and the Earth exist, everything will be all right."
  },
}

local function random_quote()
  local text, author = unpack(quotes[vim.uv.hrtime() % #quotes + 1])
  local lines = vim.split(text, "\n")
  table.insert(lines, author)

  -- Alpha centers the block by its longest line, so pad shorter lines to center each one
  local longest = 0
  for _, line in ipairs(lines) do
    longest = math.max(longest, vim.fn.strdisplaywidth(line))
  end
  for i, line in ipairs(lines) do
    lines[i] = (" "):rep(math.floor((longest - vim.fn.strdisplaywidth(line)) / 2)) .. line
  end
  return lines
end

return {
  "goolord/alpha-nvim",
  dependencies = {
    "nvim-tree/nvim-web-devicons",
  },
  event = "VimEnter",
  config = function()
    local dashboard = require("alpha.themes.dashboard")
    local button = dashboard.button

    dashboard.section.header.val = vim.split(header, "\n", { trimempty = true })
    dashboard.section.buttons.val = {
      button("n", "\u{f15b}  New file", "<Cmd>enew<CR>"),
      button("f", "\u{f002}  Find file", "<Cmd>Telescope find_files<CR>"),
      button("r", "\u{f1da}  Recent files", "<Cmd>Telescope oldfiles<CR>"),
      button("/", "\u{f121}  Find text", "<Cmd>Telescope live_grep<CR>"),
      button("e", "\u{f07b}  File explorer", "<Cmd>Explore<CR>"),
      button("g", "\u{f1d3}  Neogit", "<Cmd>Neogit<CR>"),
      button("c", "\u{f0e6}  Claude", "<Cmd>ClaudeCode<CR>"),
      button("C", "\u{f0e6}  Resume a Claude session", "<Cmd>ClaudeCode --resume<CR>"),
      button("s", "\u{f013}  Settings", "<Cmd>Telescope find_files cwd=" .. vim.fn.stdpath("config") .. "<CR>"),
      button("l", "\u{f1b2}  Lazy", "<Cmd>Lazy<CR>"),
      button("q", "\u{f011}  Quit", "<Cmd>qa<CR>"),
    }

    local version = vim.version()
    dashboard.section.footer.val = ("v%d.%d.%d"):format(version.major, version.minor, version.patch)

    local quote = {
      type = "text",
      val = random_quote(),
      opts = { position = "center", hl = "Comment" },
    }

    dashboard.config.layout = {
      { type = "padding", val = 2 },
      dashboard.section.header,
      { type = "padding", val = 1 },
      quote,
      { type = "padding", val = 2 },
      dashboard.section.buttons,
      dashboard.section.footer,
    }

    require("alpha").setup(dashboard.config)

    -- Add plugin count and startup time to the footer once lazy.nvim has measured them
    vim.api.nvim_create_autocmd("User", {
      pattern = "LazyVimStarted",
      once = true,
      callback = function()
        local stats = require("lazy").stats()
        dashboard.section.footer.val = ("v%d.%d.%d  \u{f1b2} %d/%d plugins in %.0fms"):format(
          version.major,
          version.minor,
          version.patch,
          stats.loaded,
          stats.count,
          stats.startuptime
        )
        pcall(vim.cmd.AlphaRedraw)
      end,
    })
  end,
}
