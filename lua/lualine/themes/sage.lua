local c = require('sage.palette').get(vim.o.background)

local bar = { fg = c.fg, bg = c.bg_statusline }
local idle = { fg = c.muted, bg = c.bg_chrome }

local function mode(color)
  return {
    a = { fg = c.bg, bg = color, gui = 'bold' },
    b = bar,
    c = bar,
  }
end

return {
  normal = mode(c.green),
  insert = mode(c.blue),
  visual = mode(c.violet),
  replace = mode(c.red),
  command = mode(c.yellow),
  inactive = { a = idle, b = idle, c = idle },
}
