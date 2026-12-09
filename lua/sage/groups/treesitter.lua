local M = {}

function M.get(c)
  return {
    ['@comment'] = { link = 'Comment' },
    ['@comment.documentation'] = { link = 'Comment' },
    ['@comment.error'] = { fg = c.red, bold = true },
    ['@comment.note'] = { fg = c.func, bold = true },
    ['@comment.todo'] = { link = 'Todo' },
    ['@comment.warning'] = { fg = c.yellow, bold = true },

    ['@constant'] = { link = 'Constant' },
    ['@constant.builtin'] = { fg = c.number },
    ['@constructor'] = { fg = c.type },
    ['@module'] = { fg = c.type },
    ['@label'] = { link = 'Label' },

    ['@string'] = { link = 'String' },
    ['@string.escape'] = { fg = c.type },
    ['@string.regexp'] = { fg = c.type },
    ['@string.special'] = { fg = c.type },
    ['@character'] = { link = 'Character' },
    ['@character.special'] = { fg = c.type },
    ['@number'] = { link = 'Number' },
    ['@boolean'] = { link = 'Boolean' },
    ['@number.float'] = { link = 'Float' },

    ['@function'] = { link = 'Function' },
    ['@function.builtin'] = { link = 'Function' },
    ['@function.call'] = { link = 'Function' },
    ['@function.method'] = { link = 'Function' },
    ['@function.method.call'] = { link = 'Function' },
    ['@function.macro'] = { fg = c.func },

    ['@variable'] = { link = 'Identifier' },
    ['@variable.builtin'] = { fg = c.keyword },
    ['@variable.parameter'] = { link = 'Identifier' },
    ['@variable.member'] = { fg = c.type },
    ['@property'] = { fg = c.type },

    ['@type'] = { link = 'Type' },
    ['@type.builtin'] = { link = 'Type' },
    ['@type.definition'] = { link = 'Type' },
    ['@attribute'] = { fg = c.number },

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
    ['@punctuation.special'] = { fg = c.type },

    ['@markup.heading'] = { fg = c.fg, bold = true },
    ['@markup.heading.1.delimiter.vimdoc'] = { fg = c.subtle },
    ['@markup.heading.2.delimiter.vimdoc'] = { fg = c.subtle },
    ['@markup.strong'] = { bold = true },
    ['@markup.italic'] = { italic = true },
    ['@markup.underline'] = { underline = true },
    ['@markup.strikethrough'] = { strikethrough = true },
    ['@markup.quote'] = { fg = c.comment },
    ['@markup.math'] = { fg = c.number },
    ['@markup.raw'] = { fg = c.string },
    ['@markup.raw.block'] = { fg = c.fg },
    ['@markup.link'] = { fg = c.func },
    ['@markup.link.label'] = { fg = c.func },
    ['@markup.link.url'] = { fg = c.func, underline = true },
    ['@markup.list'] = { fg = c.keyword },

    ['@tag'] = { fg = c.func },
    ['@tag.attribute'] = { fg = c.type },
    ['@tag.delimiter'] = { fg = c.subtle },

    ['@diff.plus'] = { link = 'Added' },
    ['@diff.minus'] = { link = 'Removed' },
    ['@diff.delta'] = { link = 'Changed' },
  }
end

return M
