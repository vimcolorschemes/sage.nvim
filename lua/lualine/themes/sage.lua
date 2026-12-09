local c = require('sage.palette').get(vim.o.background)

local bar = { fg = c.fg, bg = c.bg_statusline }
local idle = { fg = c.muted, bg = c.bg_chrome }

local function mode(color)
  return {
    a = { fg = color == c.accent and c.on_accent or c.bg, bg = color, gui = 'bold' },
    b = bar,
    c = bar,
  }
end

return {
  normal = mode(c.accent),
  insert = mode(c.func),
  visual = mode(c.string),
  replace = mode(c.red),
  command = mode(c.number),
  inactive = { a = idle, b = idle, c = idle },
}
