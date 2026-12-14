" -- General Settings -------------------------------------------------

macmenu &File.Print key=<nop>

" remove the scrollbars
set guioptions-=r
set guioptions-=L

set laststatus=1
set linespace=0

set cc=

" Copy plain yanks to macOS while keeping deletes and plain p local.
augroup macvim_yank_clipboard
  autocmd!
  autocmd TextYankPost * if v:event.operator ==# 'y' && empty(v:event.regname) |
        \ call setreg('*', v:event.regcontents, v:event.regtype) |
        \ endif
augroup END


" -- Appearance -------------------------------------------------------

" Dark/Light mode
nmap ,bl :set background=light<cr>
nmap ,bd :set background=dark<cr>

" set guifont=JetBrains_Mono_NL:h16
set guifont=iA_Writer_Mono_S:h16

if system("defaults read -g AppleInterfaceStyle 2>/dev/null") =~# "Dark"
  set background=dark
else
  set background=light
endif

colorscheme catppuccin


" -- Mappings ---------------------------------------------------------

nmap ,ve :e ~/.gvimrc<cr>
nmap ,vv :so ~/.gvimrc<cr>

nmap yow :set wrap!<cr>
nmap yon :set number!<cr>

nmap ]b :bn<cr>
nmap [b :bp<cr>


" ---------------------------------------------------------------------
