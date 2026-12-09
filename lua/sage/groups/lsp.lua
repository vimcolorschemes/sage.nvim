local M = {}

function M.get(c)
  return {
    DiagnosticError = { fg = c.red },
    DiagnosticWarn = { fg = c.yellow },
    DiagnosticInfo = { fg = c.blue },
    DiagnosticHint = { fg = c.teal },
    DiagnosticOk = { fg = c.green },

    DiagnosticVirtualTextError = { fg = c.red, bg = c.error_bg },
    DiagnosticVirtualTextWarn = { fg = c.yellow, bg = c.warn_bg },
    DiagnosticVirtualTextInfo = { fg = c.blue, bg = c.info_bg },
    DiagnosticVirtualTextHint = { fg = c.teal, bg = c.hint_bg },
    DiagnosticVirtualTextOk = { fg = c.green, bg = c.hint_bg },

    DiagnosticUnderlineError = { sp = c.red, undercurl = true },
    DiagnosticUnderlineWarn = { sp = c.yellow, undercurl = true },
    DiagnosticUnderlineInfo = { sp = c.blue, undercurl = true },
    DiagnosticUnderlineHint = { sp = c.teal, undercurl = true },
    DiagnosticUnderlineOk = { sp = c.green, undercurl = true },
    DiagnosticDeprecated = { sp = c.muted, strikethrough = true },
    DiagnosticUnnecessary = { fg = c.subtle },

    LspReferenceText = { bg = c.bg_visual },
    LspReferenceRead = { bg = c.bg_visual },
    LspReferenceWrite = { bg = c.bg_visual, bold = true },
    LspReferenceTarget = { fg = c.orange, bold = true },
    LspInlayHint = { fg = c.subtle },
    LspCodeLens = { fg = c.subtle },
    LspCodeLensSeparator = { fg = c.subtle },
    LspSignatureActiveParameter = { bg = c.search, bold = true },

    ['@lsp.type.class'] = { link = '@type' },
    ['@lsp.type.decorator'] = { link = '@attribute' },
    ['@lsp.type.enum'] = { link = '@type' },
    ['@lsp.type.enumMember'] = { link = '@constant.builtin' },
    ['@lsp.type.function'] = { link = '@function' },
    ['@lsp.type.interface'] = { link = '@type' },
    ['@lsp.type.keyword'] = { link = '@keyword' },
    ['@lsp.type.macro'] = { link = '@function.macro' },
    ['@lsp.type.method'] = { link = '@function.method' },
    ['@lsp.type.namespace'] = { link = '@module' },
    ['@lsp.type.parameter'] = { link = '@variable.parameter' },
    ['@lsp.type.property'] = { link = '@property' },
    ['@lsp.type.string'] = { link = '@string' },
    ['@lsp.type.type'] = { link = '@type' },
    ['@lsp.type.typeParameter'] = { link = '@type' },
    ['@lsp.type.variable'] = { link = '@variable' },
    ['@lsp.mod.deprecated'] = { strikethrough = true },
  }
end

return M
