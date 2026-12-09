local util = require('sage.util')

local M = {}

local base = {
  sage_dark = '#151c18',
  sage_deep = '#334d3e',
  sage_mist = '#a7b8b0',
  sage_light = '#edf2ed',
}

-- Syntax is forest mono: greens for structure, one sky blue for calls. Light
-- mode lifts each hue to the lightest shade that still reads at about 4.6:1
-- and eases plain text off black, so the hues stand apart from it.
local variants = {
  dark = {
    background = 'dark',
    bg = '#151c18',
    bg_alt = '#222925',
    bg_float = '#292f2c',
    bg_visual = '#3e4843',
    bg_statusline = '#292f2c',
    bg_chrome = '#101512',
    border = '#3a403d',
    fg = '#f3f3f3',
    muted = '#969997',
    subtle = '#6e7270',
    accent = '#a7b8b0',
    on_accent = '#09100c',
    cursor = '#a7b8b0',
    red = '#e36b6b',
    green = '#7cc788',
    yellow = '#f7d25a',
    orange = '#ffb63b',
    blue = '#72a9ef',
    violet = '#b68ef0',
    teal = '#71c0b3',
    keyword = '#a7b8b0',
    func = '#9cc3dc',
    string = '#9cc4a0',
    type = '#7fb3a6',
    number = '#d8d3a0',
    comment = '#86998f',
    terminal = {
      background = '#151c18',
      foreground = '#f3f3f3',
      cursor = '#a7b8b0',
      selection = '#3e4843',
      color0 = '#3a403d',
      color1 = '#e36b6b',
      color2 = '#7cc788',
      color3 = '#f7d25a',
      color4 = '#72a9ef',
      color5 = '#b68ef0',
      color6 = '#71c0b3',
      color7 = '#d3d4d3',
      color8 = '#6e7270',
      color9 = '#f5b3b3',
      color10 = '#b5e0ba',
      color11 = '#fce89c',
      color12 = '#b2d2f6',
      color13 = '#dcc4fa',
      color14 = '#afded3',
      color15 = '#f3f3f3',
    },
  },
  light = {
    background = 'light',
    bg = '#edf2ed',
    bg_alt = '#e6ece6',
    bg_float = '#f4f7f4',
    bg_visual = '#d3dcd3',
    bg_statusline = '#d9e0d9',
    bg_chrome = '#e3e9e3',
    border = '#cfd8cf',
    fg = '#2a3630',
    muted = '#707472',
    subtle = '#9d9f9e',
    accent = '#334d3e',
    on_accent = '#ffffff',
    cursor = '#334d3e',
    red = '#8e2323',
    green = '#4a9561',
    yellow = '#8c6f1d',
    orange = '#d48517',
    blue = '#2c4a89',
    violet = '#8a5cc9',
    teal = '#2c5f5a',
    keyword = '#49755b',
    func = '#2f70a4',
    string = '#42784b',
    type = '#3c747d',
    number = '#7a6f2a',
    comment = '#66786d',
    terminal = {
      background = '#edf2ed',
      foreground = '#2a3630',
      cursor = '#334d3e',
      selection = '#d3dcd3',
      color0 = '#292f2c',
      color1 = '#c84242',
      color2 = '#4a9561',
      color3 = '#8c6f1d',
      color4 = '#4a7ecd',
      color5 = '#8a5cc9',
      color6 = '#48908a',
      color7 = '#9fa2a0',
      color8 = '#6e7270',
      color9 = '#8e2323',
      color10 = '#2c6340',
      color11 = '#d48517',
      color12 = '#2c4a89',
      color13 = '#5a3a87',
      color14 = '#2c5f5a',
      color15 = '#868a88',
    },
  },
}

function M.get(variant)
  local c = vim.deepcopy(variants[variant or vim.o.background] or variants.dark)

  c.diff_add = util.blend(c.green, c.bg, 0.15)
  c.diff_change = util.blend(c.blue, c.bg, 0.1)
  c.diff_delete = util.blend(c.red, c.bg, 0.15)
  c.diff_text = util.blend(c.blue, c.bg, 0.25)
  c.search = util.blend(c.orange, c.bg, 0.3)
  c.search_current = c.orange
  c.on_search = '#09100c'
  c.error_bg = util.blend(c.red, c.bg, 0.12)
  c.warn_bg = util.blend(c.yellow, c.bg, 0.12)
  c.info_bg = util.blend(c.blue, c.bg, 0.12)
  c.hint_bg = util.blend(c.teal, c.bg, 0.12)
  c.base = vim.deepcopy(base)
  c.none = 'NONE'

  return c
end

return M
