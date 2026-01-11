let mapleader = ","
set shell=/bin/bash
set nocompatible              " be iMproved, required
filetype off                  " required
set tags=./tags,tags;         " tags for CTRL-] CTRL-T
set path=.,src/**             " for cmd gf: search files in current dir and src/
set suffixesadd=.py

" set the runtime path to include Vundle and initialize
set rtp+=~/.vim/bundle/Vundle.vim
call vundle#begin()
" alternatively, pass a path where Vundle should install plugins
"call vundle#begin('~/some/path/here')

" let Vundle manage Vundle, required
Plugin 'VundleVim/Vundle.vim'

Plugin 'sheerun/vim-polyglot'

Plugin 'vim-airline/vim-airline'
Plugin 'vim-airline/vim-airline-themes'

Plugin 'preservim/nerdcommenter'
Plugin 'tpope/vim-surround'
Plugin 'tpope/vim-repeat'

Plugin 'junegunn/fzf'
Plugin 'junegunn/fzf.vim'

"   Plugin 'LaTeX-Box-Team/LaTeX-Box'
Plugin 'davidhalter/jedi-vim'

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

filetype on
filetype plugin on
filetype indent on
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

" Настройки табов (для питона)
set expandtab                  " Заменяем табуляции на пробелы
set tabstop=4                  " Количество пробелов для табуляции
set shiftwidth=4               " Количество пробелов при автодобавлении отступов
set softtabstop=4              " Количество пробелов при автотабуляции

set smarttab                   " Умное поведение табуляции
set smartindent                " Умное выравнивание для кода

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

    " NerdCommenter
    let g:NERDSpaceDelims = 1

    " fzf
    " Поиск выделенного текста через fzf
    nnoremap <leader>fw :Ag <C-r><C-w><CR>
    " open new tab for new file from fzf find
    let g:fzf_action = { 
      \ 'enter': 'tabedit',
      \ 'ctrl-s': 'split',
      \ 'ctrl-v': 'vsplit'
      \ }
