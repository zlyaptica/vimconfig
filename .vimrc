let mapleader = ","
set shell=/bin/bash
set nocompatible              " be iMproved, required
filetype off                  " required
set tags=./tags,tags;         " tags for CTRL-] CTRL-T

" set the runtime path to include Vundle and initialize
set rtp+=~/.vim/bundle/Vundle.vim
call vundle#begin()
" alternatively, pass a path where Vundle should install plugins
"call vundle#begin('~/some/path/here')

" let Vundle manage Vundle, required
Plugin 'VundleVim/Vundle.vim'

Plugin 'preservim/nerdtree'
Plugin 'yegappan/lsp'
" Plugin 'dense-analysis/ale'
" Plugin 'ludovicchabant/vim-gutentags'

Plugin 'sheerun/vim-polyglot'

Plugin 'vim-airline/vim-airline'
Plugin 'vim-airline/vim-airline-themes'

Plugin 'preservim/nerdcommenter'
Plugin 'tpope/vim-surround'
Plugin 'tpope/vim-repeat'

Plugin 'junegunn/fzf'
Plugin 'junegunn/fzf.vim'

Plugin 'xuhdev/vim-latex-live-preview'
Plugin 'lervag/vimtex'

"   Plugin 'LaTeX-Box-Team/LaTeX-Box'
" Python
Plugin 'davidhalter/jedi-vim'

" Typescript
" Plugin 'kristijanhusak/vim-js-file-import'
" Plugin 'Quramy/tsuquyomi'

Plugin 'joshdick/onedark.vim'
Plugin 'flazz/vim-colorschemes'
Plugin 'xolox/vim-misc'
Plugin 'xolox/vim-colorscheme-switcher'

Plugin 'shime/vim-livedown'

" All of your Plugins must be added before the following line
call vundle#end()            " required
filetype plugin indent on    " required
" To ignore plugin indent changes, instead use:
"filetype plugin on
"
" Brief help
" :PluginList       - lists configured plugins
" :PluginInstall    - installs plugins; append `!` to update or just :PluginUpdate
" :PluginSearch foo - searches for foo; append `!` to refresh local cache
" :PluginClean      - confirms removal of unused plugins; append `!` to auto-approve removal
"
" see :h vundle for more details or wiki for FAQ
" Put your non-Plugin stuff after this line
set clipboard=unnamedplus

set encoding=utf-8 " устанавливаем кодировку utf-8
set fileencodings=utf-8 " поддержка кодировки для файлов

" автокомплиты
" set omnifunc=ale#completion#OmniFunc
" set completeopt=menuone,noselect
" set signcolumn=yes
" autocmd FileType python setlocal omnifunc=jedi#completions
" autocmd FileType javascript,typescript setlocal omnifunc=ale#completion#OmniFunc
" autocmd FileType tex setlocal omnifunc=vimtex#complete#omnifunc
" set omnifunc=syntaxcomplete#Complete  " fallback

" форматирование кода перед сохранением
" autocmd BufWritePre *.ts,*.tsx,*.js !prettier --write % 

" filetype on
" filetype plugin on
" filetype indent on
syntax on

colorscheme onedark
set background=dark

"  colorscheme afterglow

set number relativenumber

" настройка сворачивания
set foldenable
set foldlevelstart=99
set foldmethod=indent
set wm=0

" подсветка синтаксиса
set hls
set incsearch                  " Поиск по мере ввода
set ic                         " Игнорировать регистр при поиске
set smartcase                  " Игнорировать регистр, если нет заглавных букв
nnoremap * *N " по звездочки подсвечивате текущее слово безп прыжка

" Clear the search highlight in normal mode
nnoremap <C-F9> :nohlsearch<CR><Esc> 

" Настройки табов
" set expandtab                  " Заменяем табуляции на пробелы
" set tabstop=4                  " Количество пробелов для табуляции
" set shiftwidth=4               " Количество пробелов при автодобавлении отступов
" set softtabstop=4              " Количество пробелов при автотабуляции

set smarttab                   " Умное поведение табуляции
set smartindent                " Умное выравнивание для кода
set expandtab                  " Пробелы вместо табов

autocmd FileType python  setlocal tabstop=4 shiftwidth=4 softtabstop=4
autocmd FileType javascript setlocal tabstop=2 shiftwidth=2 softtabstop=2
autocmd FileType typescript setlocal tabstop=2 shiftwidth=2 softtabstop=2

" Navigate with <Ctrl>hjkl in INSERT mode
inoremap <C-h> <C-o>h
inoremap <C-j> <C-o>j
inoremap <C-k> <C-o>k
inoremap <C-l> <C-o>l

" Switch splits
nnoremap <C-h> <C-W>h
nnoremap <C-j> <C-W>j
nnoremap <C-k> <C-W>k
nnoremap <C-l> <C-W>l

" Create a new window relative to the current one
nnoremap <Leader><left> :<C-u>leftabove vnew<CR>
nnoremap <Leader><right> :<C-u>rightabove vnew<CR>
nnoremap <Leader><up> :<C-u>leftabove new<CR>
nnoremap <Leader><down> :<C-u>rightabove new<CR>

" ,ts
" Fix trailing white space
" nnoremap <leader>ts :<C-u>%s/\s\+$//e<CR>

    " ,bl
        " Show buffers
        " nnoremap <Leader>bl :<C-u>ls<cr>:b

    " ,bp
        " Go to prev buffer
nnoremap <Leader>bp :<C-u>bp<cr>

" ,bn
" Go to next buffer
nnoremap <Leader>bn :<C-u>bn<cr>

" Switch tabs with <Tab>
nnoremap <Tab> gt
nnoremap <S-Tab> gT " go to previous tab

nnoremap <Leader>tc :tabclose<CR> " close current tab

inoremap {<CR> {<CR>}<Esc>O
inoremap (<CR> (<CR>)<Esc>O
inoremap [<CR> [<CR>]<Esc>O

" Disable arrow keys in Normal mode
nnoremap <up> <nop>
nnoremap <down> <nop>
nnoremap <left> <nop>
nnoremap <right> <nop>

" Disable arrow keys in Insert mode
inoremap <up> <nop>
inoremap <down> <nop>
inoremap <left> <nop>
inoremap <right> <nop>

" enable shortcuts in ru lang
set langmap=ФИСВУАПРШОЛДЬТЩЗЙКЫЕГМЦЧНЯ;ABCDEFGHIJKLMNOPQRSTUVWXYZ,фисвуапршолдьтщзйкыегмцчня;abcdefghijklmnopqrstuvwxyz

" PLUGINS
    
    " jedi 
    let g:jedi#completions_enabled = 1
    let g:jedi#popup_on_dot = 1
    
    " ale
    " nnoremap K <cmd>ALEHover<CR>
    " nnoremap <leader>gd <cmd>ALEGoToDefinition<CR>
    " nnoremap <leader>gr <cmd>ALEFindReferences<CR>
    " nnoremap <leader>ca <cmd>ALECodeAction<CR>

    " let g:ale_completion_enabled = 1

    " let g:ale_fix_on_save = 1
    " let g:ale_fixers = {
    " \   'javascript': ['prettier'],
    " \   'typescript': ['prettier'],
    " \   'typescriptreact': ['prettier'],
    " \}

    " NerdCommenter
    let g:NERDSpaceDelims = 1

    " nerdtree
    nnoremap <leader>n :NERDTreeFocus<CR>
    nnoremap <C-n> :NERDTree<CR>
    nnoremap <C-b> :NERDTreeToggle<CR>
    nnoremap <C-f> :NERDTreeFind<CR>

    let NERDTreeMinimalUI = 1
    let NERDTreeDirArrows = 1
    let NERDTreeShowHidden = 1

    " Exit Vim if NERDTree is the only window remaining in the only tab.
    autocmd BufEnter * if tabpagenr('$') == 1 && winnr('$') == 1 && exists('b:NERDTree') && b:NERDTree.isTabTree() | call feedkeys(":quit\<CR>:\<BS>") | endif

    " Close the tab if NERDTree is the only window remaining in it.
    autocmd BufEnter * if winnr('$') == 1 && exists('b:NERDTree') && b:NERDTree.isTabTree() | call feedkeys(":quit\<CR>:\<BS>") | endif

    " If another buffer tries to replace NERDTree, put it in the other window, and bring back NERDTree.
    autocmd BufEnter * if winnr() == winnr('h') && bufname('#') =~ 'NERD_tree_\d\+' && bufname('%') !~ 'NERD_tree_\d\+' && winnr('$') > 1 |
        \ let buf=bufnr() | buffer# | execute "normal! \<C-W>w" | execute 'buffer'.buf | endif

    " Start NERDTree when Vim is started without file arguments.
    autocmd StdinReadPre * let s:std_in=1
    autocmd VimEnter * if argc() == 0 && !exists('s:std_in') | NERDTree | endif

    " lsp
    let g:lsp_auto_enable = 1
    " Python language server
    call LspAddServer([#{name: 'pyright',
         \   filetype: 'python',
         \   path: '/usr/bin/pyright',
         \   args: ['--stdio'],
         \   workspaceConfig: #{
         \     python: #{
         \       pythonPath: '/usr/bin/python3'
         \   }}
     \ }])

    " fzf
    " Поиск выделенного текста через fzf
    nnoremap <leader>fw :Ag <C-r><C-w><CR>
    " open new tab for new file from fzf find
    let g:fzf_action = { 
      \ 'enter': 'tabedit',
      \ 'ctrl-s': 'split',
      \ 'ctrl-v': 'vsplit'
      \ }

    " vimtex
    let g:vimtex_view_method = 'general'
    let g:vimtex_view_general_viewer = 'evince'
    let g:vimtex_view_general_options = '@pdf'
    " let g:vimtex_view_general_options = '--unique file:@pdf\#src:@line@tex'
    
