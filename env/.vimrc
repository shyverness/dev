filetype plugin off
filetype on


let mapleader = " "

set clipboard=unnamedplus

let g:netrw_browse_split = 0
let g:netrw_banner = 0
let g:netrw_winsize = 25
let g:vimwiki_smartCR = 0
let g:vimwiki_key_mappings = { 'all_maps': 0 }
let g:vimwiki_key_mappings = { 'all_maps': 0 }


" Plugins that i unfortunately have to use...
""

augroup filetype_vimwiki
	autocmd!
	autocmd FileType vimwiki source ~/.vim/pack/plugins/start/vimwiki/ftplugin/vimwiki.vim
	autocmd FileType vimwiki nnoremap <buffer> <leader>l :VimwikiFollowLink<CR>
	autocmd FileType vimwiki nnoremap <buffer> <leader>sl :VimwikiSplitLink<CR>
	autocmd FileType vimwiki nnoremap <buffer> <leader>bl :VimwikiBacklinks<CR>
augroup END

augroup filetype_lean
	autocmd!
	autocmd FileType lean source ~/.vim/pack/plugins/start/vim-lean/ftplugin/lean.vim
	autocmd FileType lean let g:lean_auto_replace = 1
augroup END


set cmdheight=1
set comments=""
set conceallevel=0
set encoding=utf-8
set fileencoding=utf-8
set formatlistpat=^\\s*\\d\\+[.)]\\s\\+
set formatoptions=tcroqn
set guicursor=a:block-Cursor,i:ver30-iCursor,r-cr:hor20-Cursor
set mouse=a
set switchbuf=usetab
set wildignorecase

set ttimeout
set ttimeoutlen=0

syntax on

set termguicolors

" function! SetTimeBasedOptions()
" 	let minutes = str2nr(strftime('%H')) * 60 + str2nr(strftime('%M'))
"
" 	" 09:00–17:00 (end time excluded)
" 	if 9 * 60 <= minutes  && minutes < 17 * 60
" 		set background=light
" 		colorscheme zellner
" 	else
" 		set background=dark
" 		colorscheme gruber-darker
" 		highlight Normal ctermbg=NONE guibg=NONE
" 		highlight NonText ctermbg=NONE guibg=NONE
" 	endif
" endfunction
" call SetTimeBasedOptions()

" set background=dark
" colorscheme gruber-darker
" highlight Normal ctermbg=NONE guibg=NONE
" highlight NonText ctermbg=NONE guibg=NONE

set background=light
colorscheme zellner

set tabstop=8
set shiftwidth=8
set nosmartindent
set noexpandtab
set autoindent

augroup filetype_indent
  autocmd!
  autocmd FileType text    set noautoindent
  autocmd FileType mail    set noautoindent
  autocmd FileType vimwiki set noautoindent
augroup END

augroup filetype_code
	autocmd!
	autocmd FileType odin   set tw=0
	autocmd FileType odin   set cc=0
	autocmd FileType c      set tw=0
	autocmd FileType c      set cc=0
	autocmd FileType html   set tw=0
	autocmd FileType html   set cc=0
	autocmd FileType python set tw=0
	autocmd FileType python set tw=0
augroup END

let g:fzf_vim = {}
" This is the default option:
"   - Preview window on the right with 50% width
"   - CTRL-/ will toggle preview window.
" - Note that this array is passed as arguments to fzf#vim#with_preview function.
" - To learn more about preview window options, see `--preview-window` section of `man fzf`.
let g:fzf_vim.preview_window = ['right,50%', 'ctrl-/']
let g:fzf_layout = { 'down': '60%' }

set nowrap
let &showbreak = '\-'

set noswapfile
set nobackup

set hlsearch
set incsearch

set scrolloff=2
set isfname+=@-@
set signcolumn=no
set foldmethod=marker
set foldmarker={,}
set foldlevelstart=99
set cursorline
set colorcolumn=72,80,120,180
set textwidth=72

set list
"let &listchars='tab:> ,trail:*,space:·,nbsp:⍽'
let &listchars='tab:> ,trail: ,lead:·,space: ,nbsp:⍽,eol: '

highlight default Nbsp guibg=#666666 guifg=#ffffff

set ignorecase
set smartcase
set nospell
set spelllang=en,fr,cjk

augroup TrimTrailingWhitespace
	autocmd!
	autocmd BufWritePre * %s/\s\+$//e
augroup END

nnoremap <Enter> <Nop>
nnoremap <ESC> <Cmd>noh<CR>
nnoremap <leader>sa ggVG
nnoremap ! :!
vnoremap ! :!
nnoremap <leader>w <Cmd>write<CR>
" nnoremap ; 0
" vnoremap ; 0
" xnoremap ! 0
nnoremap ; :
vnoremap ; :
xnoremap ; :
nnoremap : ;
vnoremap : ;
xnoremap : ;
nnoremap j gj
vnoremap j gj
xnoremap j gj
nnoremap k gk
vnoremap k gk
xnoremap k gk
nnoremap R gR
vnoremap R gR
xnoremap R gR
nnoremap <leader>cz :center<CR>
vnoremap <leader>cz :center<CR>
xnoremap <leader>cz :center<CR>

nnoremap <leader>sk :make<CR>
nnoremap ç :Ex<CR>
nnoremap <leader>y :call OpenPDF()<CR>

inoremap ;t <C-r>=strftime('%Y.%m.%d')<CR>
inoremap ;h <C-r>=strftime('%H:%M')<CR>

function! OpenPDF()
  let l:pdf = expand('%:p:r') . '.pdf'
  call job_start(['zathura', l:pdf], {'stoponexit': ''})
endfunction


