" ulti.vim -- generated from ulti-theme.el, do not edit by hand.
" Classic Vimscript (no vim9script)

set background=dark
hi clear
if exists('syntax_on')
  syntax reset
endif
let g:colors_name = 'ulti'

if exists('+termguicolors')
  set termguicolors
endif

" == ui ===========================

hi Normal       guifg=#ccd3e0 guibg=#161827 ctermfg=188 ctermbg=234
hi NonText      guifg=#5a637c ctermfg=60
hi EndOfBuffer  guifg=#5a637c ctermfg=60
hi SpecialKey   guifg=#85c9e0 ctermfg=116
hi ColorColumn  guibg=#1c1d36 ctermbg=235
hi Cursor       guifg=#161827 guibg=#e5e9f0 ctermfg=234 ctermbg=255
hi CursorLine   guibg=#212845 ctermbg=236 cterm=NONE gui=NONE
hi CursorColumn guibg=#212845 ctermbg=236
hi CursorLineNr guifg=#e5e9f0 guibg=#212845 ctermfg=255 ctermbg=236
hi LineNr       guifg=#5a637c ctermfg=60
hi MatchParen   guifg=#e5e9f0 guibg=#212845 gui=bold ctermfg=255 ctermbg=236 cterm=bold
hi SignColumn   guifg=#a4a9b7 ctermbg=145 guibg=#212845 ctermbg=236
hi FoldColumn   guifg=#2d3776 guibg=#1d2035 ctermfg=238 ctermbg=235
hi Folded       guifg=#a4a9b7 ctermfg=145 guibg=#212845 ctermbg=236
hi Conceal      guifg=#5a637c ctermbg=60 guibg=#1c1d36 ctermbg=235
hi Visual       guibg=#85c9e0 guifg=#161827 ctermbg=116 ctermfg=234
hi Search       guifg=#161827 guibg=#8961e5 ctermfg=234 ctermbg=98
hi IncSearch    guifg=#161827 guibg=#f287bd ctermfg=234 ctermbg=211
hi QuickFixLine guibg=#212845 ctermbg=236
hi WildMenu     guifg=#161827 guibg=#ccd3e0 ctermfg=234 ctermbg=188
hi StatusLine       term=bold cterm=bold guifg=#e5e9f0 guibg=#1c1d36 ctermfg=255 ctermbg=235
hi StatusLineNC     term=bold cterm=bold guifg=#5a637c guibg=#161827 ctermfg=60 ctermbg=234
hi StatusLineTerm   term=bold cterm=bold ctermfg=234 guibg=#c6c95e ctermbg=185
hi StatusLineTermNC term=bold cterm=bold ctermfg=234 guibg=#d3d685 ctermbg=186
hi VertSplit        guifg=#1c1d36 guibg=#161827 ctermfg=235 ctermbg=234
hi TabLine          guifg=#5a637c guibg=#1c1d36 ctermfg=60 ctermbg=235
hi TabLineSel       guifg=#e5e9f0 guibg=#212845 ctermfg=255 ctermbg=236
hi ToolbarLine      guibg=#2d3776 ctermbg=238
hi ToolbarButton    guibg=#a4a9b7 ctermbg=145
hi Pmenu        guifg=#ccd3e0 guibg=#1c1d36 ctermfg=188 ctermbg=235
hi PmenuSel     guifg=#161827 guibg=#f287bd ctermfg=234 ctermbg=211
hi PmenuSbar    guibg=#212845 ctermbg=236
hi PmenuThumb   guibg=#2d3776 ctermbg=238
hi ErrorMsg     guifg=#d4625e ctermfg=167 guibg=#161827 ctermfg=234
hi WarningMsg   guifg=#8961e5 ctermfg=98
hi ModeMsg      guifg=#f287bd ctermfg=211
hi MoreMsg      guifg=#85c9e0 ctermfg=116
hi Question     guifg=#f287bd ctermfg=211
hi Directory    guifg=#f287bd ctermfg=211

" == syntax =======================

hi Comment      guifg=#a4a9b7 gui=italic ctermfg=145 cterm=italic
hi Constant     guifg=#8961e5 ctermfg=98
hi String       guifg=#c6c95e ctermfg=185
hi Identifier   guifg=#85c9e0 ctermfg=116
hi Function     guifg=#f287bd ctermfg=211
hi Statement    guifg=#5692e6 gui=bold ctermfg=68 cterm=bold
hi PreProc      guifg=#5692e6 ctermfg=68
hi Type         guifg=#8961e5 ctermfg=98
hi Special      guifg=#f287bd ctermfg=211
hi Underlined   guifg=#f287bd gui=underline ctermfg=211 cterm=underline
hi Title        guifg=#85c9e0 gui=bold cterm=bold term=bold ctermfg=116
hi Todo         guifg=#161827 guibg=#8961e5 ctermfg=234 ctermbg=98
hi Error        guifg=#e5e9f0 guibg=#d4625e ctermfg=255 ctermbg=167

" == diff =========================

hi DiffAdd      guibg=#c6c95e ctermbg=185 guifg=#161827 ctermfg=234
hi DiffChange   guibg=#8961e5 ctermbg=98 guifg=#161827 ctermfg=234
hi DiffDelete   guibg=#d4625e ctermbg=167 guifg=#161827 ctermfg=234
hi DiffText     guibg=#f287bd ctermbg=211 guifg=#161827 ctermfg=234

" == spell ========================

hi SpellBad     guifg=#d4625e ctermfg=167 gui=underline
hi SpellCap     guifg=#8961e5 ctermfg=98 gui=underline
hi SpellLocal   guifg=#c6c95e ctermfg=185 gui=underline
hi SpellRare    guifg=#f287bd ctermfg=211 gui=underline

" == term =========================

let g:terminal_ansi_colors = [
      \ '#1d2035', '#d4625e', '#c6c95e', '#8961e5',
      \ '#f287bd', '#5692e6', '#85c9e0', '#ccd3e0',
      \ '#2e344c', '#df8986', '#d3d685', '#aa8dec',
      \ '#f7b5d6', '#83afec', '#addbeb', '#e5e9f0'
      \ ]

let g:terminal_color_0  = '#1d2035'
let g:terminal_color_1  = '#d4625e'
let g:terminal_color_2  = '#c6c95e'
let g:terminal_color_3  = '#8961e5'
let g:terminal_color_4  = '#f287bd'
let g:terminal_color_5  = '#5692e6'
let g:terminal_color_6  = '#85c9e0'
let g:terminal_color_7  = '#ccd3e0'
let g:terminal_color_8  = '#2e344c'
let g:terminal_color_9  = '#df8986'
let g:terminal_color_10 = '#d3d685'
let g:terminal_color_11 = '#aa8dec'
let g:terminal_color_12 = '#f7b5d6'
let g:terminal_color_13 = '#83afec'
let g:terminal_color_14 = '#addbeb'
let g:terminal_color_15 = '#e5e9f0'
