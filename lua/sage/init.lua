local config = require('sage.config')

local M = {}

function M.setup(opts)
  config.setup(opts)
end

function M.load()
  if vim.g.colors_name then
    vim.cmd.hi('clear')
  end

  vim.g.colors_name = 'sage'

  require('sage.theme').load()
end

return M
