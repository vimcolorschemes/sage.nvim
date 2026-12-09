local config = require('sage.config')
local palette = require('sage.palette')
local util = require('sage.util')

local M = {}

local function terminal_colors(c)
  local t = c.terminal
  vim.g.terminal_color_background = t.background
  vim.g.terminal_color_foreground = t.foreground
  for i = 0, 15 do
    vim.g['terminal_color_' .. i] = t['color' .. i]
  end
end

function M.groups()
  local c = palette.get(vim.o.background)
  local opts = config.options

  return util.merge_groups(
    require('sage.groups.editor').get(c, opts),
    require('sage.groups.syntax').get(c, opts),
    require('sage.groups.treesitter').get(c, opts),
    require('sage.groups.lsp').get(c, opts),
    require('sage.groups.plugins').get(c, opts),
    opts.overrides
  )
end

function M.load()
  local c = palette.get(vim.o.background)

  vim.o.background = c.background
  terminal_colors(c)
  util.apply_all(M.groups())
end

return M
