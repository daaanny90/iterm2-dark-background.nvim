-- iTerm2 Dark Background Color Palette (muted variant)
-- Inspired by iTerm2's "Dark Background" - toned down for comfortable viewing

local M = {}

-- Base palette - soft, muted colors (base colors identical in both modes)
local base = {
  bg = "#0D0D0D",
  bg_dark = "#080808",
  bg_float = "#141414",
  bg_highlight = "#1A1A1A",
  bg_popup = "#181818",
  bg_search = "#2D3D2D",
  bg_sidebar = "#101010",
  bg_statusline = "#141414",
  bg_visual = "#252528",
  fg = "#B8B8B8",
  fg_dark = "#909090",
  fg_gutter = "#5A5A5A",
  fg_sidebar = "#787878",
  border = "#383838",
  comment = "#6A6A6A",
  cursor = "#B8B8B8",
  selection = "#2A3540",
  diff_add = "#0F1F0F",
  diff_change = "#252520",
  diff_delete = "#251F1F",
  diff_text = "#1A1A18",
  none = "NONE",
}

-- Muted syntax colors (default)
local muted = {
  red = "#B56A5A",
  orange = "#C78B7A",
  yellow = "#A8A070",
  green = "#6B9B6B",
  mint = "#7AB89A",
  cyan = "#6BA8A8",
  blue = "#6B8AB8",
  purple = "#A87AB8",
  pink = "#B87A98",
  lavender = "#8A8AB8",
  error = "#B56A5A",
  warning = "#A8A070",
  info = "#6BA8A8",
  hint = "#7AB89A",
  git_add = "#6B9B6B",
  git_change = "#A8A070",
  git_delete = "#B56A5A",
}

-- Vivid syntax colors (slightly more saturated, ~15% boost)
local vivid = {
  red = "#C97565",
  orange = "#D49582",
  yellow = "#B89A78",
  green = "#5BAB5B",
  mint = "#6ECFA8",
  cyan = "#5BB8B8",
  blue = "#5D98D0",
  purple = "#B888D0",
  pink = "#C88AA8",
  lavender = "#9696D0",
  error = "#C97565",
  warning = "#B89A78",
  info = "#5BB8B8",
  hint = "#6ECFA8",
  git_add = "#5BAB5B",
  git_change = "#B89A78",
  git_delete = "#C97565",
}

-- Get palette (this theme is dark only)
-- opts.vivid = true for slightly more saturated syntax colors
function M.get_palette(style, opts)
  opts = opts or {}
  local syntax = opts.vivid and vivid or muted
  return vim.tbl_extend("force", base, syntax)
end

return M
