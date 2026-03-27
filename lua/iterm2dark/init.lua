-- iTerm2 Dark Background Colorscheme for Neovim
-- A faithful recreation of iTerm2's built-in "Dark Background" colorscheme
-- Supports Treesitter, LSP semantic tokens, and popular plugins

local M = {}

M.config = {
  transparent = false,
  vivid = false,           -- true = slightly more saturated syntax colors
  italic_comments = true,
  bold_keywords = false,
  terminal_colors = true,
  hide_inactive_statusline = false,
  dim_inactive = false,
  lualine_bold = false,
}

---@param opts? table
function M.setup(opts)
  M.config = vim.tbl_deep_extend("force", M.config, opts or {})
end

function M.load()
  -- Clear existing highlights
  if vim.g.colors_name then
    vim.cmd("hi clear")
  end

  if vim.fn.exists("syntax_on") then
    vim.cmd("syntax reset")
  end

  vim.o.termguicolors = true
  vim.o.background = "dark"
  vim.g.colors_name = "iterm2-dark-background"

  -- Load palette (pass vivid option for slightly more saturated colors)
  local palette = require("iterm2dark.palette").get_palette("dark", {
    vivid = M.config.vivid,
  })

  -- Load highlight groups
  require("iterm2dark.groups").setup(palette, M.config)

  -- Load plugin highlights
  require("iterm2dark.plugins").setup(palette, M.config)

  -- Set terminal colors
  if M.config.terminal_colors then
    M.set_terminal_colors(palette)
  end

  -- Dim inactive windows
  if M.config.dim_inactive then
    vim.api.nvim_create_autocmd("WinEnter", {
      callback = function()
        vim.wo.winhighlight = ""
      end,
    })
    vim.api.nvim_create_autocmd("WinLeave", {
      callback = function()
        vim.wo.winhighlight = "Normal:NormalNC"
      end,
    })
  end
end

function M.set_terminal_colors(p)
  -- Terminal colors (for :terminal) - iTerm2 ANSI palette
  vim.g.terminal_color_0 = p.bg_dark
  vim.g.terminal_color_1 = p.red
  vim.g.terminal_color_2 = p.green
  vim.g.terminal_color_3 = p.yellow
  vim.g.terminal_color_4 = p.blue
  vim.g.terminal_color_5 = p.purple
  vim.g.terminal_color_6 = p.cyan
  vim.g.terminal_color_7 = p.fg

  vim.g.terminal_color_8 = p.comment
  vim.g.terminal_color_9 = p.orange
  vim.g.terminal_color_10 = p.mint
  vim.g.terminal_color_11 = "#FFFC66"  -- Bright yellow from iTerm2
  vim.g.terminal_color_12 = p.lavender
  vim.g.terminal_color_13 = p.pink
  vim.g.terminal_color_14 = "#61FCFF"  -- Bright cyan from iTerm2
  vim.g.terminal_color_15 = "#FFFFFF"
end

-- Lualine theme
function M.lualine_theme()
  local p = require("iterm2dark.palette").get_palette("dark", {
    vivid = M.config.vivid,
  })
  local bold = M.config.lualine_bold

  return {
    normal = {
      a = { fg = p.bg, bg = p.pink, bold = bold },
      b = { fg = p.fg, bg = p.bg_highlight },
      c = { fg = p.fg_dark, bg = p.bg_statusline },
    },
    insert = {
      a = { fg = p.bg, bg = p.green, bold = bold },
      b = { fg = p.fg, bg = p.bg_highlight },
      c = { fg = p.fg_dark, bg = p.bg_statusline },
    },
    visual = {
      a = { fg = p.bg, bg = p.purple, bold = bold },
      b = { fg = p.fg, bg = p.bg_highlight },
      c = { fg = p.fg_dark, bg = p.bg_statusline },
    },
    replace = {
      a = { fg = p.bg, bg = p.red, bold = bold },
      b = { fg = p.fg, bg = p.bg_highlight },
      c = { fg = p.fg_dark, bg = p.bg_statusline },
    },
    command = {
      a = { fg = p.bg, bg = p.orange, bold = bold },
      b = { fg = p.fg, bg = p.bg_highlight },
      c = { fg = p.fg_dark, bg = p.bg_statusline },
    },
    terminal = {
      a = { fg = p.bg, bg = p.cyan, bold = bold },
      b = { fg = p.fg, bg = p.bg_highlight },
      c = { fg = p.fg_dark, bg = p.bg_statusline },
    },
    inactive = {
      a = { fg = p.comment, bg = p.bg_statusline },
      b = { fg = p.comment, bg = p.bg_statusline },
      c = { fg = p.comment, bg = p.bg_statusline },
    },
  }
end

-- Expose palette for external use
function M.palette()
  return require("iterm2dark.palette").get_palette("dark", {
    vivid = M.config.vivid,
  })
end

return M
