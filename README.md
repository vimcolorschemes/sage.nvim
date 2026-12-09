# `sage.nvim`

`sage.nvim` is a neovim colorscheme built on soft sage greens, with dark and light variants. Syntax stays in the green family, with one sky blue for function calls.

![sage base palette swatch](assets/sage-swatch.svg)

![sage.nvim dark and light theme preview](assets/sage-preview.png)

## Features

- dark and light variants driven by `:set background=`
- forest mono syntax: bold sage keywords, moss strings, teal types and properties, khaki numbers, sky blue calls, sage grey italic comments
- a light variant with softened text so the greens stand apart from it
- neovim support for treesitter, diagnostics, LSP references, semantic tokens, and common plugins
- a matching lualine theme with a mode pill that changes colour per mode
- extras for terminal emulators and tmux

## Installation

use your preferred plugin manager.

With `lazy.nvim`:

```lua
{
  "vimcolorschemes/sage.nvim",
  lazy = false,
  priority = 1000,
  opts = {},
}
```

## Usage

With the default settings:

```lua
vim.cmd.colorscheme("sage")
```

Switch between variants with Neovim's built-in background setting:

```vim
set background=dark
colorscheme sage

set background=light
colorscheme sage
```

With lualine:

```lua
require("lualine").setup({ options = { theme = "sage" } })
```

## Setup

Only call `setup()` if you want to change the defaults:

```lua
local sage = require("sage")

sage.setup({
  transparent = false,
  styles = {
    comments = { italic = true },
    keywords = { bold = true },
    functions = {},
    strings = {},
    variables = {},
  },
  plugins = {
    snacks = true,
    blink = true,
    telescope = true,
    gitsigns = true,
    which_key = true,
    cmp = true,
    neo_tree = true,
    oil = true,
    notify = true,
    mini = true,
    treesitter_context = true,
  },
  overrides = {},
})

vim.cmd.colorscheme("sage")
```

## Extras

The repo ships matching extras for:

- ghostty: [dark](extras/ghostty/sage-dark) / [light](extras/ghostty/sage-light)
- kitty: [dark](extras/kitty/sage-dark.conf) / [light](extras/kitty/sage-light.conf)
- wezterm: [dark](extras/wezterm/sage-dark.lua) / [light](extras/wezterm/sage-light.lua)
- alacritty: [dark](extras/alacritty/sage-dark.toml) / [light](extras/alacritty/sage-light.toml)
- tmux: [dark](extras/tmux/sage-dark.conf) / [light](extras/tmux/sage-light.conf)
- iTerm2: [dark](extras/iterm2/sage-dark.itermcolors) / [light](extras/iterm2/sage-light.itermcolors)
