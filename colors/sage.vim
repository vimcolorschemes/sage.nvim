hi clear

if exists('syntax_on')
  syntax reset
endif

let g:colors_name = 'sage'

lua require('sage').load()
