local M = {}

function M.get(c, opts)
  local s = opts.styles

  return {
    Comment = vim.tbl_extend('force', { fg = c.comment }, s.comments or {}),
    Constant = { fg = c.fg },
    String = vim.tbl_extend('force', { fg = c.string }, s.strings or {}),
    Character = { fg = c.string },
    Number = { fg = c.number },
    Boolean = { fg = c.number },
    Float = { fg = c.number },
    Identifier = vim.tbl_extend('force', { fg = c.fg }, s.variables or {}),
    Function = vim.tbl_extend('force', { fg = c.func }, s.functions or {}),
    Statement = vim.tbl_extend('force', { fg = c.keyword }, s.keywords or {}),
    Conditional = { link = 'Statement' },
    Repeat = { link = 'Statement' },
    Label = { link = 'Statement' },
    Operator = { fg = c.fg },
    Keyword = { link = 'Statement' },
    Exception = { link = 'Statement' },
    PreProc = { fg = c.keyword },
    Include = { link = 'Statement' },
    Define = { fg = c.keyword },
    Macro = { fg = c.keyword },
    PreCondit = { fg = c.keyword },
    Type = { fg = c.type },
    StorageClass = { link = 'Statement' },
    Structure = { fg = c.type },
    Typedef = { fg = c.type },
    Special = { fg = c.type },
    SpecialChar = { fg = c.type },
    Tag = { fg = c.func },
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
