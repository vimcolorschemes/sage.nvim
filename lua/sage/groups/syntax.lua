local M = {}

function M.get(c, opts)
  local s = opts.styles

  return {
    Comment = vim.tbl_extend('force', { fg = c.muted }, s.comments or {}),
    Constant = { fg = c.fg },
    String = vim.tbl_extend('force', { fg = c.green }, s.strings or {}),
    Character = { fg = c.green },
    Number = { fg = c.yellow },
    Boolean = { fg = c.yellow },
    Float = { fg = c.yellow },
    Identifier = vim.tbl_extend('force', { fg = c.fg }, s.variables or {}),
    Function = vim.tbl_extend('force', { fg = c.blue }, s.functions or {}),
    Statement = vim.tbl_extend('force', { fg = c.violet }, s.keywords or {}),
    Conditional = { link = 'Statement' },
    Repeat = { link = 'Statement' },
    Label = { link = 'Statement' },
    Operator = { fg = c.fg },
    Keyword = { link = 'Statement' },
    Exception = { link = 'Statement' },
    PreProc = { fg = c.violet },
    Include = { link = 'Statement' },
    Define = { fg = c.violet },
    Macro = { fg = c.violet },
    PreCondit = { fg = c.violet },
    Type = { fg = c.teal },
    StorageClass = { link = 'Statement' },
    Structure = { fg = c.teal },
    Typedef = { fg = c.teal },
    Special = { fg = c.teal },
    SpecialChar = { fg = c.teal },
    Tag = { fg = c.blue },
    Delimiter = { fg = c.fg },
    Debug = { fg = c.red },
    Underlined = { underline = true },
    Ignore = { fg = c.subtle },
    Error = { fg = c.red },
    Todo = { fg = c.on_accent, bg = c.accent, bold = true },
    Added = { fg = c.green },
    Changed = { fg = c.blue },
    Removed = { fg = c.red },
    DiffAdd = { bg = c.diff_add },
    DiffChange = { bg = c.diff_change },
    DiffDelete = { fg = c.red, bg = c.diff_delete },
    DiffText = { bg = c.diff_text },
  }
end

return M
