local M = {}

function M.get(c, opts)
  local p = opts.plugins
  local groups = {}

  if p.snacks then
    groups.SnacksPickerMatch = { fg = c.accent, bold = true }
    groups.SnacksPickerDir = { fg = c.muted }
    groups.SnacksPickerBorder = { link = 'FloatBorder' }
    groups.SnacksIndent = { fg = c.border }
    groups.SnacksIndentScope = { fg = c.subtle }
  end

  if p.blink then
    groups.BlinkCmpMenu = { link = 'Pmenu' }
    groups.BlinkCmpMenuBorder = { link = 'FloatBorder' }
    groups.BlinkCmpMenuSelection = { link = 'PmenuSel' }
    groups.BlinkCmpLabelMatch = { fg = c.accent, bold = true }
    groups.BlinkCmpLabelDeprecated = { fg = c.subtle, strikethrough = true }
    groups.BlinkCmpKind = { fg = c.teal }
    groups.BlinkCmpSource = { fg = c.muted }
  end

  if p.telescope then
    groups.TelescopeNormal = { link = 'NormalFloat' }
    groups.TelescopeBorder = { link = 'FloatBorder' }
    groups.TelescopeTitle = { fg = c.fg, bold = true }
    groups.TelescopePromptTitle = { fg = c.on_accent, bg = c.accent, bold = true }
    groups.TelescopeSelection = { bg = c.bg_visual }
    groups.TelescopeMatching = { fg = c.accent, bold = true }
  end

  if p.gitsigns then
    groups.GitSignsAdd = { fg = c.green }
    groups.GitSignsChange = { fg = c.blue }
    groups.GitSignsDelete = { fg = c.red }
    groups.GitSignsCurrentLineBlame = { fg = c.subtle }
  end

  if p.which_key then
    groups.WhichKey = { fg = c.violet }
    groups.WhichKeyDesc = { fg = c.fg }
    groups.WhichKeyGroup = { fg = c.blue }
    groups.WhichKeySeparator = { fg = c.subtle }
    groups.WhichKeyValue = { fg = c.muted }
  end

  if p.cmp then
    groups.CmpItemAbbr = { fg = c.fg }
    groups.CmpItemAbbrDeprecated = { fg = c.subtle, strikethrough = true }
    groups.CmpItemAbbrMatch = { fg = c.accent, bold = true }
    groups.CmpItemAbbrMatchFuzzy = { fg = c.accent }
    groups.CmpItemKind = { fg = c.teal }
    groups.CmpItemMenu = { fg = c.muted }
  end

  if p.neo_tree then
    groups.NeoTreeNormal = { fg = c.fg, bg = c.bg_chrome }
    groups.NeoTreeNormalNC = { fg = c.fg, bg = c.bg_chrome }
    groups.NeoTreeDirectoryName = { fg = c.blue }
    groups.NeoTreeDirectoryIcon = { fg = c.blue }
    groups.NeoTreeFileNameOpened = { fg = c.accent, bold = true }
    groups.NeoTreeGitAdded = { fg = c.green }
    groups.NeoTreeGitModified = { fg = c.blue }
    groups.NeoTreeGitDeleted = { fg = c.red }
    groups.NeoTreeRootName = { fg = c.fg, bold = true }
  end

  if p.oil then
    groups.OilDir = { fg = c.blue }
    groups.OilDirIcon = { fg = c.blue }
    groups.OilChange = { fg = c.yellow }
    groups.OilCopy = { fg = c.green }
    groups.OilMove = { fg = c.violet }
    groups.OilPurge = { fg = c.red }
    groups.OilTrash = { fg = c.red }
  end

  if p.notify then
    groups.NotifyERRORBorder = { fg = c.red }
    groups.NotifyWARNBorder = { fg = c.yellow }
    groups.NotifyINFOBorder = { fg = c.blue }
    groups.NotifyDEBUGBorder = { fg = c.subtle }
    groups.NotifyTRACEBorder = { fg = c.violet }
    groups.NotifyERRORTitle = { fg = c.red }
    groups.NotifyWARNTitle = { fg = c.yellow }
    groups.NotifyINFOTitle = { fg = c.blue }
    groups.NotifyDEBUGTitle = { fg = c.subtle }
    groups.NotifyTRACETitle = { fg = c.violet }
  end

  if p.mini then
    groups.MiniStatuslineModeNormal = { fg = c.on_accent, bg = c.accent, bold = true }
    groups.MiniStatuslineModeInsert = { fg = c.bg, bg = c.func, bold = true }
    groups.MiniStatuslineModeVisual = { fg = c.bg, bg = c.string, bold = true }
    groups.MiniStatuslineModeReplace = { fg = c.bg, bg = c.red, bold = true }
    groups.MiniStatuslineModeCommand = { fg = c.bg, bg = c.number, bold = true }
    groups.MiniIndentscopeSymbol = { fg = c.subtle }
    groups.MiniJump = { link = 'IncSearch' }
    groups.MiniStarterHeader = { fg = c.accent }
    groups.MiniStarterItem = { fg = c.fg }
    groups.MiniStarterQuery = { fg = c.orange }
  end

  if p.treesitter_context then
    groups.TreesitterContext = { bg = c.bg_alt }
    groups.TreesitterContextLineNumber = { fg = c.subtle, bg = c.bg_alt }
    groups.TreesitterContextBottom = { sp = c.border, underline = true }
  end

  groups.LazyButton = { fg = c.fg, bg = c.bg_alt }
  groups.LazyButtonActive = { fg = c.on_accent, bg = c.accent, bold = true }
  groups.LazyComment = { fg = c.muted }
  groups.LazyDimmed = { fg = c.subtle }
  groups.LazyH1 = { fg = c.on_accent, bg = c.accent, bold = true }
  groups.LazySpecial = { fg = c.teal }

  return groups
end

return M
