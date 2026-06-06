nnoremap <C-b> :NERDTreeToggle<CR>
nnoremap <C-y> "+y
vnoremap <C-y> "+y
nnoremap <Esc> :nohlsearch<CR>
noremap <Up> <NOP>
noremap <Down> <NOP>
noremap <Left> <NOP>
noremap <Right> <NOP>
noremap! <Up> <NOP>
noremap! <Down> <NOP>
noremap! <Left> <NOP>
noremap! <Right> <NOP>
nnoremap <C-D> <C-D>zz
nnoremap <C-U> <C-U>zz
set encoding=utf-8
set fileencodings=utf-8
set nocompatible
filetype plugin indent on
set number
set numberwidth=1
highlight LineNr ctermfg=NONE guifg=NONE
highlight CursorLineNr ctermfg=NONE guifg=NONE
highlight NonText ctermfg=NONE guifg=NONE
syntax on
set scrolloff=5
set background=dark
set expandtab
set tabstop=4
set shiftwidth=4
set softtabstop=4
set smarttab
set smartindent
set langmap=ФИСВУАПРШОЛДЬТЩЗЙКЫЕГМЦЧНЯ;ABCDEFGHIJKLMNOPQRSTUVWXYZ,фисвуапршолдьтщзйкыегмцчня;abcdefghijklmnopqrstuvwxyz
set modelines=0
set backspace=indent,eol,start
set nowrap
set ruler
set mouse=a
au BufWrite /private/tmp/crontab.* set nowritebackup nobackup
au BufWrite /private/etc/pw.* set nowritebackup nobackup
set hlsearch
set incsearch
set ic
set smartcase
set laststatus=0
:map <F7> :!nasm -f elf % && ld -m elf_i386 %<.o -o %<.exe && rm %<.o && ./%<.exe<CR> && rm %<.exe
