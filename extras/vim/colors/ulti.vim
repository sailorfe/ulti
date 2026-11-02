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

hi Normal       guifg=#ccd2df guibg=#161827 ctermfg=188 ctermbg=234
hi NonText      guifg=#59627c ctermfg=60
hi EndOfBuffer  guifg=#59627c ctermfg=60
hi SpecialKey   guifg=#84c9e0 ctermfg=116
hi ColorColumn  guibg=#1b1d35 ctermbg=235
hi Cursor       guifg=#161827 guibg=#e5e8f0 ctermfg=234 ctermbg=255
hi CursorLine   guibg=#202745 ctermbg=236 cterm=NONE gui=NONE
hi CursorColumn guibg=#202745 ctermbg=236
hi CursorLineNr guifg=#e5e8f0 guibg=#202745 ctermfg=255 ctermbg=236
hi LineNr       guifg=#59627c ctermfg=60
hi MatchParen   guifg=#e5e8f0 guibg=#202745 gui=bold ctermfg=255 ctermbg=236 cterm=bold
hi SignColumn   guifg=#a3a8b7 ctermbg=248 guibg=#202745 ctermbg=236
hi FoldColumn   guifg=#2c3676 guibg=#1c1f35 ctermfg=238 ctermbg=235
hi Folded       guifg=#a3a8b7 ctermfg=248 guibg=#202745 ctermbg=236
hi Conceal      guifg=#59627c ctermbg=60 guibg=#1b1d35 ctermbg=235
hi Visual       guibg=#84c9e0 guifg=#161827 ctermbg=116 ctermfg=234
hi Search       guifg=#161827 guibg=#8861e5 ctermfg=234 ctermbg=98
hi IncSearch    guifg=#161827 guibg=#f286bc ctermfg=234 ctermbg=211
hi QuickFixLine guibg=#202745 ctermbg=236
hi WildMenu     guifg=#161827 guibg=#ccd2df ctermfg=234 ctermbg=188
hi StatusLine       term=bold cterm=bold guifg=#e5e8f0 guibg=#1b1d35 ctermfg=255 ctermbg=235
hi StatusLineNC     term=bold cterm=bold guifg=#59627c guibg=#161827 ctermfg=60 ctermbg=234
hi StatusLineTerm   term=bold cterm=bold ctermfg=234 guibg=#c5c95e ctermbg=185
hi StatusLineTermNC term=bold cterm=bold ctermfg=234 guibg=#d3d684 ctermbg=186
hi VertSplit        guifg=#1b1d35 guibg=#161827 ctermfg=235 ctermbg=234
hi TabLine          guifg=#59627c guibg=#1b1d35 ctermfg=60 ctermbg=235
hi TabLineSel       guifg=#e5e8f0 guibg=#202745 ctermfg=255 ctermbg=236
hi ToolbarLine      guibg=#2c3676 ctermbg=238
hi ToolbarButton    guibg=#a3a8b7 ctermbg=248
hi Pmenu        guifg=#ccd2df guibg=#1b1d35 ctermfg=188 ctermbg=235
hi PmenuSel     guifg=#161827 guibg=#f286bc ctermfg=234 ctermbg=211
hi PmenuSbar    guibg=#202745 ctermbg=236
hi PmenuThumb   guibg=#2c3676 ctermbg=238
hi ErrorMsg     guifg=#d4615d ctermfg=167 guibg=#161827 ctermfg=234
hi WarningMsg   guifg=#8861e5 ctermfg=98
hi ModeMsg      guifg=#f286bc ctermfg=211
hi MoreMsg      guifg=#84c9e0 ctermfg=116
hi Question     guifg=#f286bc ctermfg=211
hi Directory    guifg=#f286bc ctermfg=211

" == syntax =======================

hi Comment      guifg=#a3a8b7 gui=italic ctermfg=248 cterm=italic
hi Constant     guifg=#8861e5 ctermfg=98
hi String       guifg=#c5c95e ctermfg=185
hi Identifier   guifg=#84c9e0 ctermfg=116
hi Function     guifg=#f286bc ctermfg=211
hi Statement    guifg=#5692e5 gui=bold ctermfg=68 cterm=bold
hi PreProc      guifg=#5692e5 ctermfg=68
hi Type         guifg=#8861e5 ctermfg=98
hi Special      guifg=#f286bc ctermfg=211
hi Underlined   guifg=#f286bc gui=underline ctermfg=211 cterm=underline
hi Title        guifg=#84c9e0 gui=bold cterm=bold term=bold ctermfg=116
hi Todo         guifg=#161827 guibg=#8861e5 ctermfg=234 ctermbg=98
hi Error        guifg=#e5e8f0 guibg=#d4615d ctermfg=255 ctermbg=167

" == diff =========================

hi DiffAdd      guibg=#c5c95e ctermbg=185 guifg=#161827 ctermfg=234
hi DiffChange   guibg=#8861e5 ctermbg=98 guifg=#161827 ctermfg=234
hi DiffDelete   guibg=#d4615d ctermbg=167 guifg=#161827 ctermfg=234
hi DiffText     guibg=#f286bc ctermbg=211 guifg=#161827 ctermfg=234

" == spell ========================

hi SpellBad     guifg=#d4615d ctermfg=167 gui=underline
hi SpellCap     guifg=#8861e5 ctermfg=98 gui=underline
hi SpellLocal   guifg=#c5c95e ctermfg=185 gui=underline
hi SpellRare    guifg=#f286bc ctermfg=211 gui=underline

" == term =========================

let g:terminal_ansi_colors = [
      \ '#1c1f35', '#d4615d', '#c5c95e', '#8861e5',
      \ '#f286bc', '#5692e5', '#84c9e0', '#ccd2df',
      \ '#2d344c', '#de8986', '#d3d684', '#a98cec',
      \ '#f7b5d6', '#82aeec', '#addbea', '#e5e8f0'
      \ ]

let g:terminal_color_0  = '#1c1f35'
let g:terminal_color_1  = '#d4615d'
let g:terminal_color_2  = '#c5c95e'
let g:terminal_color_3  = '#8861e5'
let g:terminal_color_4  = '#f286bc'
let g:terminal_color_5  = '#5692e5'
let g:terminal_color_6  = '#84c9e0'
let g:terminal_color_7  = '#ccd2df'
let g:terminal_color_8  = '#2d344c'
let g:terminal_color_9  = '#de8986'
let g:terminal_color_10 = '#d3d684'
let g:terminal_color_11 = '#a98cec'
let g:terminal_color_12 = '#f7b5d6'
let g:terminal_color_13 = '#82aeec'
let g:terminal_color_14 = '#addbea'
let g:terminal_color_15 = '#e5e8f0'
