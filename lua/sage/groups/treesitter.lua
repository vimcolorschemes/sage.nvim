local M = {}

function M.get(c)
  return {
    ['@comment'] = { link = 'Comment' },
    ['@comment.documentation'] = { link = 'Comment' },
    ['@comment.error'] = { fg = c.red, bold = true },
    ['@comment.note'] = { fg = c.blue, bold = true },
    ['@comment.todo'] = { link = 'Todo' },
    ['@comment.warning'] = { fg = c.yellow, bold = true },

    ['@constant'] = { link = 'Constant' },
    ['@constant.builtin'] = { fg = c.yellow },
    ['@constructor'] = { fg = c.teal },
    ['@module'] = { fg = c.teal },
    ['@label'] = { link = 'Label' },

    ['@string'] = { link = 'String' },
    ['@string.escape'] = { fg = c.teal },
    ['@string.regexp'] = { fg = c.teal },
    ['@string.special'] = { fg = c.teal },
    ['@character'] = { link = 'Character' },
    ['@character.special'] = { fg = c.teal },
    ['@number'] = { link = 'Number' },
    ['@boolean'] = { link = 'Boolean' },
    ['@number.float'] = { link = 'Float' },

    ['@function'] = { link = 'Function' },
    ['@function.builtin'] = { link = 'Function' },
    ['@function.call'] = { link = 'Function' },
    ['@function.method'] = { link = 'Function' },
    ['@function.method.call'] = { link = 'Function' },
    ['@function.macro'] = { fg = c.violet },

    ['@variable'] = { link = 'Identifier' },
    ['@variable.builtin'] = { fg = c.violet },
    ['@variable.parameter'] = { link = 'Identifier' },
    ['@variable.member'] = { fg = c.teal },
    ['@property'] = { fg = c.teal },

    ['@type'] = { link = 'Type' },
    ['@type.builtin'] = { link = 'Type' },
    ['@type.definition'] = { link = 'Type' },
    ['@attribute'] = { fg = c.yellow },

    ['@keyword'] = { link = 'Statement' },
    ['@keyword.conditional'] = { link = 'Statement' },
    ['@keyword.directive'] = { link = 'PreProc' },
    ['@keyword.exception'] = { link = 'Statement' },
    ['@keyword.function'] = { link = 'Statement' },
    ['@keyword.import'] = { link = 'Statement' },
    ['@keyword.operator'] = { link = 'Statement' },
    ['@keyword.repeat'] = { link = 'Statement' },
    ['@keyword.return'] = { link = 'Statement' },
    ['@keyword.storage'] = { link = 'Statement' },

    ['@operator'] = { link = 'Operator' },
    ['@punctuation.bracket'] = { fg = c.fg },
    ['@punctuation.delimiter'] = { fg = c.fg },
    ['@punctuation.special'] = { fg = c.teal },

    ['@markup.heading'] = { fg = c.fg, bold = true },
    ['@markup.heading.1.delimiter.vimdoc'] = { fg = c.subtle },
    ['@markup.heading.2.delimiter.vimdoc'] = { fg = c.subtle },
    ['@markup.strong'] = { bold = true },
    ['@markup.italic'] = { italic = true },
    ['@markup.underline'] = { underline = true },
    ['@markup.strikethrough'] = { strikethrough = true },
    ['@markup.quote'] = { fg = c.muted },
    ['@markup.math'] = { fg = c.violet },
    ['@markup.raw'] = { fg = c.green },
    ['@markup.raw.block'] = { fg = c.fg },
    ['@markup.link'] = { fg = c.blue },
    ['@markup.link.label'] = { fg = c.blue },
    ['@markup.link.url'] = { fg = c.blue, underline = true },
    ['@markup.list'] = { fg = c.violet },

    ['@tag'] = { fg = c.blue },
    ['@tag.attribute'] = { fg = c.teal },
    ['@tag.delimiter'] = { fg = c.subtle },

    ['@diff.plus'] = { link = 'Added' },
    ['@diff.minus'] = { link = 'Removed' },
    ['@diff.delta'] = { link = 'Changed' },
  }
end

return M
